# 05 — Test data and environments

> **Purpose:** how the framework gets safe, unique, repeatable data, which environments it may touch, and how it protects shared systems.

## 1. Environments

| Env | UI | APIs | Use | Allowed? |
|-----|----|------|-----|:--------:|
| DEV / DEV2 | Unqork dev spaces | Dev APIs | Spikes, new-feature work | Optional (config) |
| **QA** | `retsupport-qax.unqork.io` `[Doc]` | `internal-api-qa.ascensus.com/*` `[Doc]` | **Primary**: all suites | ✔ |
| UAT / Stage `[NEED_INPUT]` | – | – | Pre-release (if exists) | Only if added to allow-list |
| **PRO** | – | – | – | ❌ **Never** (hard-blocked) |

### `EnvironmentGuard`

Runs before anything else in `[OneTimeSetUp]` of the base class:

1. Resolve every configured host (UI, API, Kong, mailbox).
2. Compare with `Allowlist` (exact host match, no wildcards).
3. Throw `EnvironmentGuardException` with the offending host and config source if any mismatch.
4. Write the resolved environment into the run header (visible in reports).

Why: the cheapest way to guarantee "QA only" is to make a PRO run *impossible*, not merely discouraged.

## 2. Preflight (readiness) checks

| # | Check | Failure meaning |
|---|-------|-----------------|
| 1 | UI base URL responds (200, expected title) | Unqork/QA down |
| 2 | Each Swagger endpoint responds | API/VPN down |
| 3 | Onboarding `GET /health` (or equivalent) healthy | Service down |
| 4 | Feature flags readable; values written to the run header | Misconfigured env (classification aid) |
| 5 | Required offering keys exist/enabled for the run | Config drift |
| 6 | Test accounts sign in (dashboard roles) | Account expired/locked |
| 7 | OTP provider operational (fixed-code flag on, or mailbox reachable) | Sponsor flow impossible |
| 8 | Reference data valid (a known CRD resolves, a routing number resolves) | Data refresh wiped reference data |
| 9 | Clock skew between agent and API < 2 min | Date-sensitive failures |
| 10 | Disk space for artifacts | CI hygiene |

A failed preflight **stops the run** and marks every test *Not run — Environment*; this avoids 200 red tests for one outage.

## 3. Data strategy

### 3.1 Principles

| Principle | Rule |
|-----------|------|
| **Own your data** | Each test/fixture creates its own onboarding through the UI (that *is* the system under test) |
| **Unique by construction** | EIN, email, business name include a run tag so the duplicate-EIN hard stop never trips unintentionally |
| **Deterministic** | Random values seeded from `runId` so a failure is reproducible with the same seed |
| **Synthetic only** | No real PII; fake SSNs only in non-routable patterns; no real bank accounts |
| **Reset, don't clean up** | Don't delete during tests (no delete APIs; deletions hide evidence). Tag data and request periodic clean-up by Team White/DBA |
| **Reference data is data too** | Valid CRDs, routing numbers, funds live in `test-data/reference/` and are verified by preflight |

### 3.2 Naming/tagging

| Item | Pattern | Example |
|------|---------|---------|
| Run ID | `yyyyMMdd-HHmm-<4 hex>` | `20261109-1432-a7c1` |
| Business name | `QA-AUTO <offering short> <runId>` | `QA-AUTO AscDailyFB 20261109-1432-a7c1` |
| Contact email | `<role>.<runId>@<test domain>` | `advisor.20261109-1432-a7c1@example.com` |
| EIN | `9x-xxxxxxx` from a reserved test prefix + counter+hash `[NEED_INPUT: confirm a safe prefix]` | `98-4417352` |
| Person names | Bogus with seed, prefixed `QA` | `QA Jordan Reyes` |

If an email must really arrive (email tests), use one shared QA mailbox with plus-addressing per run — **only if Exchange allows it** `[Guess]`; otherwise a dedicated mailbox per role.

### 3.3 Builders (what a tester writes)

```csharp
var scenario = OnboardingScenarioBuilder
    .For(PartnerCatalog.Get("AscensusDailyFBIk"))
    .NewPlan()
    .WithFunds(3, defaultFund: "first")
    .WithParticipants(2)
    .WithPaymentElection(PaymentElection.InvoiceMe)
    .Build();                       // unique EIN/emails, seeded from the run ID
```

Defaults produce the *happy path*; each `With…` makes a deliberate variation. Edge-case data that is awkward to build lives as named JSON under `test-data/scenarios/`.

### 3.4 Partner profile (capabilities instead of branches)

```csharp
public sealed record PartnerProfile(
    string OfferingKey,                 // "AscensusDailyFBIk"
    string DisplayName,                 // "Ascensus Daily — Fee Based"
    int Group,                          // 1, 2, 22
    PlanType PlanType,
    string LandingUrlSuffix,            // query string/hash needed to open the landing page
    bool HasAdvisorCrd, bool HasDealerCrd, bool HasRepId, bool UsesAgentNumber,
    bool HasAdvisorFeeElection,
    EntryMode Entry,                    // Url, MerrillDemo, ShareBuilderSimulator, SalesPortal
    IReadOnlyList<string> FieldMapFiles);
```

All partner differences in tests read from the profile (`if (partner.HasDealerCrd)`), so a new partner is data, not new code paths.

## 4. Secrets and accounts

| Item | Where it lives | Rule |
|------|----------------|------|
| Dashboard user/password per role | TeamCity secure parameters; local `dotnet user-secrets` | **Never** in git, docs or logs; personal/service accounts, not shared team passwords |
| Fixed OTP code (if used) | Same | Treated as a secret even in QA |
| Kong/SecureAuth client credentials | Same | Only if the Kong path is used |
| Mailbox credentials/app registration | Same | Least privilege (read one mailbox) |

Existing KB pages contain shared QA credentials; they were intentionally **not** copied. Request personal accounts (Q8).

## 5. Feature flag and mock handling

| Situation | Handling |
|-----------|----------|
| Flag affects expected result | Test reads the flag value from preflight; assertion branches or test is `Assert.Ignore("Flag X off")` (reported as *Skipped—Config*, never silently passes) |
| Failure-path test needs `MockEndpointBehaviour=2` | Separate run profile `qa-failure-paths`, scheduled out of hours, so normal runs are unaffected |
| Flag changes mid-run | Preflight stores a snapshot; a second read at the end detects drift and marks the run *suspect* |

## 6. Data volume and hygiene

- Expected volume: ~100–200 onboardings per nightly run at full scale. Agree a retention window with Team White (Q7).
- Provide a *"what did the automation create?"* export: all `onboardingId`s with run ID, written to `artifacts/<run>/created-onboardings.json`, so a clean-up script (maintained by Team White, or modelled on the existing performance-data clean-up page) can target them safely.
- A nightly job must never create more than N onboardings (guard, default 250) to avoid flooding QA.

## 7. Time and locale

| Topic | Rule |
|-------|------|
| Time zone | Browser context set explicitly (default `America/New_York`); one dedicated test uses a different zone to catch UTC-shift bugs |
| Dates in tests | Use fixed relative rules (`TodayPlus(15)` business days) with the clock from the agent; check skew in preflight |
| Locale | `en-US` |
| Business days | Plan-effective-date rules may exclude weekends/holidays → helper `NextValidEffectiveDate()` shared with the expected-value logic `[Guess: confirm rule]` |
