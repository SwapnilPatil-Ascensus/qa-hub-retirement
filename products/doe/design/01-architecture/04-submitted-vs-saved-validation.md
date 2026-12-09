# 04 — Submitted-vs-saved validation (the core engine)

> **Purpose:** design the mechanism that answers "*did the platform save exactly what the user entered?*" using Team White's documented endpoints — no database queries.
> **Status:** design. Endpoint routes are `[NEED_INPUT]` until Phase-0 spike **S-02** confirms them against live Swagger.

## 1. The flow

```mermaid
flowchart LR
  A["1. Scenario<br/>builder"] --> B["2. UI flow<br/>Unqork components<br/>record ledger"]
  B --> C["3. Confirmation page<br/>capture onboardingId"]
  C --> D["4. Eventually<br/>poll read endpoints"]
  D --> E["5. Fetch advisor blob<br/>sponsor blob, status"]
  E --> F["6. ComparisonEngine<br/>ledger vs saved<br/>via FieldMap"]
  F --> G["7. ComparisonReport<br/>attach to Allure"]
```

1. **Scenario** — unique data per run (EIN, emails, names tagged with run ID).
2. **UI flow** — each `Unqork*` component records `(screen, uiKey, enteredValue, displayedValue)` into the **`SubmissionLedger`**; tests cannot forget to record.
3. **Capture `onboardingId`** — from the first available of: the QA-only **Onboarding ID debug field** that exists in the page markup on every eapp page `[Seen: exploration 2026-11-05]`, the URL/redirect, the page's network response (`page.WaitForResponse` on the create call), or a lookup by unique EIN. Spike S-02 decides which is reliable.
4. **Eventually** — poll idempotent `GET`s until a *terminal-ready* condition (see §4).
5. **Fetch** — advisor blob, sponsor blob (if sponsor step done), status/workflow.
6. **Compare** — per **field map**, with transforms, masking and ignore rules.
7. **Report** — a human-readable diff plus JSON, attached to the test result.

## 2. Components

| Component | Responsibility | Notes |
|-----------|----------------|-------|
| `SubmissionLedger` | Append-only list of `LedgerEntry(Screen, UiKey, Entered, Displayed, Timestamp)` | Also serialised into the evidence bundle |
| `OnboardingApi` | Facade: `GetAdvisorBlobAsync(id)`, `GetSponsorBlobAsync(id)`, `GetStatusAsync(id)` | Hides generated-client details |
| `Eventually` | `PollAsync(read, isReady, timeout, interval)`; returns last value + attempts + elapsed | Failure message includes last observed value |
| `FieldMap` | Declarative mapping `uiKey → apiPath` + transform + rules | JSON, per offering group with overrides |
| `Transforms` | Normalise both sides before comparing | See catalog §5 |
| `ComparisonEngine` | Pure function `Compare(ledger, saved, fieldMap, rules) → ComparisonReport` | No I/O → unit-testable |
| `ComparisonReport` | `Matched`, `Mismatched`, `MissingInSaved`, `UnexpectedInSaved`, `IgnoredWithReason`, `MaskedMatched` | Renders to HTML/JSON |

## 3. Field map

A field map is the only place partner differences about *data* live.

```jsonc
{
  "meta": { "name": "group1.common", "source": "Data Dictionary Group 1", "lastReviewed": "2026-11-06" },
  "fields": [
    { "uiKey": "advisorFirstName",   "api": "$.advisorFirstName",   "transform": "Trim" },
    { "uiKey": "advisorPhoneNumber", "api": "$.advisorPhoneNumber", "transform": "DigitsOnly" },          // UI "(888) 888-8888" → saved "8888888888"
    { "uiKey": "businessEIN",        "api": "$.businessEIN",        "transform": "Trim" },                  // saved with dash "22-2222222"
    { "uiKey": "businessType",       "api": "$.businessType",       "transform": "Alias:businessType" },    // UI "C Corp" vs saved "Corporation"
    { "uiKey": "achAccountTypeContribution", "api": "$.achAccountTypeContribution", "transform": "CaseInsensitive" },
    { "uiKey": "planEffectiveDateNew","api": "$.planEffectiveDateNew","transform": "DateAs:MM/dd/yyyy" },
    { "uiKey": "participant1DOB",    "api": "$.participant1DOB",    "transform": "DateAs:yyyy-MM-dd" },
    { "uiKey": "participant1SSN",    "api": "$.participant1SSN",    "transform": "MaskLast4" },            // saved value is masked
    { "uiKey": "selectedFunds",      "api": "$.tickers",            "transform": "JsonStringArray:ticker" },// saved as JSON text in a string
    { "uiKey": "advisorCrd",         "api": "$.advisorCRDNumber",   "when": "profile.HasAdvisorCrd" }       // capability-conditional
  ],
  "ignore": [
    { "api": "$.createdOn", "reason": "system timestamp" },
    { "api": "$.onboardingId", "reason": "system id (captured separately)" }
  ],
  "requiredInSaved": [ "$.planName", "$.businessNameDisplay", "$.planEffectiveDateNew" ]
}
```

Property names above are examples taken from the BLOB-testing page `[Doc]`; **the real map is generated from the Data Dictionary** (Excel → CSV → `DictionaryImporter` tool → JSON) so we do not hand-type hundreds of mappings, and then reviewed by QA.

**Override files** layer on top: `victory.override.json` can add `dealerCrd`/`repId`; `statefarm.override.json` replaces advisor identifiers with `agentNumber`.

## 4. Polling contract (`Eventually`)

| Aspect | Rule |
|--------|------|
| What to poll | Idempotent `GET` only; **never** call write/OTP endpoints in a polling loop |
| Ready condition | *Status ≥ expected state* **and** required blob present (not just HTTP 200) |
| Terminal-failure detection | If status reaches a *failed* state (e.g. workflow failed), stop early and report that state — do not wait for the timeout |
| Interval | Start 500 ms, back-off ×1.5 to a 3 s cap, jitter ±10 % |
| Timeout | 90 s default per fetch (config); 5 min for workflow-completion checks |
| Failure message | `Timed out after 92s (31 attempts). Last status: "InProgress". Missing: $.sponsorBlob. correlationId=… ` |
| Evidence | Every attempt logged at `Debug`, summary at `Information` |

The behaviour mirrors Playwright's `expect.poll` semantics (retry until passes or times out, with last value in the error) `[Research]`, but is implemented once for API reads.

## 5. Transform catalog (initial)

| Transform | Use | Example |
|-----------|-----|---------|
| `Trim` | Leading/trailing spaces | `" Acme "` → `"Acme"` |
| `CollapseWhitespace` | Multiple spaces/newlines | |
| `CaseInsensitive` | Enumerations saved lower-case | `"Checking"` ↔ `"checking"` |
| `DigitsOnly` | Phone, routing, EIN w/o dash | `"(888) 888-8888"` → `"8888888888"` |
| `DateAs:<fmt>` | Parse UI date and saved date into the same instant (day-level, **no time zone shift**) | `"01/02/2025"` ↔ `"2025-01-02T00:00:00.000Z"` |
| `YesNo` | `Yes/No` ↔ `true/false` ↔ `"yes"/"no"` | |
| `Alias:<name>` | Lookup table for renamed values | `"C Corp"` → `"Corporation"` |
| `MaskLast4` | Compare only the unmasked tail, assert mask shape | `123-45-6789` vs `***-**-6789` |
| `JsonStringArray:<prop>` | Saved value is a JSON-encoded string | `"[{\"ticker\":\"CVFCX\"}]"` |
| `Money` | Decimal comparison with tolerance | `"1,000.00"` ↔ `1000` |
| `Ignore` | Explicitly skipped; **must carry a reason** | |

Rules: a field with no map entry and present in the ledger ⇒ **failure "unmapped field"** (forces maps to stay complete). A saved property not in the map and not in `ignore` ⇒ **warning "unexpected in saved"** (visible, non-failing at first; becomes failing once baseline is clean).

### Known data-shape traps (from real blob samples) `[Doc: Workflow-Execution---BLOB-Testing, Apr 2025]`

| Trap | Consequence for the engine |
|------|----------------------------|
| Four date formats in one blob (`MM/dd/yyyy`, `yyyy/MM/dd`, `yyyy-MM-dd`, ISO with `Z`) | Per-field `DateAs`; never compare date strings raw |
| JSON array saved as a string (`tickers`) | `JsonStringArray` transform |
| Enumeration case differences (`checking`) | `CaseInsensitive` default for enum fields |
| Odd placeholders (`"Add another person"` values for unused optional elements) | Rule: optional element unused ⇒ saved placeholder tolerated, listed under *IgnoredWithReason* |
| Sensitive fields masked | `MaskLast4` / masked-aware comparer, never ask for raw SSN |
| Sponsor blob absent for some offerings | Separate completeness test (below) |

> These samples are dated; the field maps and transforms are exactly what absorbs future drift — the engine is the stable part, the maps are the living part.

## 6. Blob completeness (per offering)

Independent of the UI data, a **completeness** test per offering asserts that required properties exist in the *right blob* with a non-empty value:

| Check | Why (real past failure) |
|-------|--------------------------|
| `planName` present in sponsor blob | Missing → EstablishPlan null-reference |
| `businessNameDisplay` in the blob that Setup.Plan reads | In the wrong blob → "Company Name cannot be blank" |
| `planEffectiveDateNew` non-empty | Empty → effective-date init null |
| Sponsor blob exists at all | Missing for Ascensus keys |
| Defaults not overwritten (age 21 / service 12 for IK) | Plan defaults |

`requiredInSaved` in each field map drives this. It is the highest-value, lowest-cost test in the suite: run it for **every offering key on every nightly run**, even when no UI is involved (create via API if supported, else reuse the most recent E2E result).

## 7. Beyond the blob (later phases)

| Layer | Check | Source |
|-------|-------|--------|
| Workflow | Reached expected terminal state; no failed steps | Workflow.Api |
| Plan setup | Setup.Plan steps 1–5 succeeded | Setup.Plan API/dashboard |
| Documents | Expected package for the offering/plan options is present | Onboarding API documents + `pas-expected-documents.json` rules |
| Downstream | Chorus work item, Salesforce records, Cliff docs | Adapters (`I…Probe`) |
| Emails | Right recipient, subject, key phrases | Mailbox adapter |

Each is an *adapter* with a single method returning a typed result; each can be switched off in config so partial environments still run.

## 8. Example failure report (illustrative values — what a tester sees)

```text
SUBMITTED vs SAVED — AscensusDailyFBIk — run 20261109-1432-a7 — onboardingId 8f3c…
Result: FAILED (2 mismatches, 1 missing, 0 unexpected, 11 ignored, 3 masked-matched)

MISMATCH  advisorBranchNumber   entered "0123"   saved "123"        transform: Trim      → leading zero lost
MISMATCH  planEffectiveDateNew  entered 02/01/2027 saved 2027-01-31T23:00:00Z  DateAs:MM/dd/yyyy → timezone shift
MISSING   businessNameDisplay   required in sponsor blob — not found
MASKED OK participant1SSN       entered ***-**-6789   saved ***-**-6789
IGNORED   createdOn             system timestamp
Evidence: trace.zip · screenshot-final.png · ledger.json · advisor-blob.masked.json · sponsor-blob.masked.json
Owner hint: Team White (saved-data defects)
```

## 9. Fallback if no read endpoint exists

| Order | Option | Trade-off |
|-------|--------|-----------|
| 1 | Ask Team White for a **QA-only read endpoint** (the platform already exposes reads for the dashboard) | Best — they own the contract |
| 2 | Use the **dashboard plan-modal data blob** call (internal dashboard shows the blob) | Needs an internal login; acceptable |
| 3 | Capture the **Unqork → API network calls** during the UI run (Playwright `page.On("response")`) and compare *request payloads* to the ledger | Verifies "what we send", not "what they saved" — partial, but useful |
| 4 | Optional read-only DB adapter (parameterised queries only, off by default) | Contradicts the "no DB" direction; last resort |

## 10. Unit-testing the engine

`DOE.QA.Framework.Tests` carries fast tests: each transform, masked comparisons, missing/unexpected detection, ignore-with-reason enforcement, and replay of **recorded real blobs** (sanitised) as regression fixtures. If the engine is wrong, nothing else can be trusted — this is the one component that earns strict unit-test coverage (> 90 %).
