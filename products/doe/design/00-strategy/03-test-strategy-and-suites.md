# 03 — Test strategy and suites

> **Purpose:** define the suites (smoke, content, functional, regression, integration, dashboard, accessibility), how tests are tagged and selected, how risk drives priority, and what stays manual.

## 1. Shape of the strategy

```mermaid
flowchart TB
  subgraph Pyramid["What runs, how often"]
    direction TB
    X["Exploratory + UAT<br/>manual, per release"]
    R["Regression E2E<br/>partner x scenario, submitted vs saved<br/>nightly"]
    F["Functional + Content + Dashboard<br/>screen level, per deployment"]
    S["Smoke + Preflight<br/>every deployment, 10 min"]
    X --> R --> F --> S
  end
```

Because DOE is largely no-code Unqork configuration plus API orchestration, **most defects are configuration or data-mapping defects**, not algorithmic ones. That pushes weight toward (a) many *thin* UI journeys per partner and (b) strong *data-correctness verification after submit* — rather than a deep unit-style pyramid.

## 2. Suites

| Suite | Category tag | Purpose | Typical content | Target # tests | Target time | Trigger | Gate? |
|-------|--------------|---------|-----------------|----------------|-------------|---------|-------|
| **Preflight** | `Preflight` | Is QA fit to test? | Swagger up, flags readable, test accounts valid, Unqork reachable, clock skew, version stamps | 10–15 | < 1 min | Start of every run | **Yes** — failure aborts run and classifies as *Environment* |
| **Smoke** | `Smoke` | Each entry point loads and first step works | 1 test per offering landing + start form; Sales Portal loads; dashboard login; OTP page loads | 25–30 | ≤ 10 min | Post-deploy, nightly | **Yes** |
| **Content** | `Content` | On-screen text, fees, disclosures, branding | Expected-content JSON per offering + ARIA snapshots | 40–60 | ≤ 10 min | Nightly, on Ravens release | Soft (warn) at first, hard after baseline stable |
| **Functional** | `Functional` | Field validation, navigation, conditional logic per screen | Required/format/boundary, back/continue, conditional fields | 120–180 | ≤ 25 min | Nightly | Yes for P1 |
| **Regression E2E** | `Regression` | Full advisor→sponsor journey per partner + **submitted-vs-saved** | Partner × scenario matrix | 40–70 | ≤ 45 min (4-way parallel) | Nightly / pre-release | **Yes** |
| **Integration** | `Integration` | Workflow + downstream (docs, Chorus, Salesforce, email) | Poll workflow, verify docs list, emails | 20–30 | ≤ 20 min | Nightly / pre-release | Soft |
| **Dashboard** | `Dashboard` | Internal + partner dashboards | Filters, search, actions, export, authz | 25–35 | ≤ 15 min | Nightly | Yes for P1 |
| **Accessibility** | `A11y` | Automated WCAG checks on key screens | axe scan per screen | 12–20 | ≤ 5 min | Weekly | Soft |
| **API contract** | `ApiContract` | Swagger drift + read-endpoint shape | Generate client in CI; schema probes | 10–15 | ≤ 2 min | PR + nightly | Yes |

Numbers are **targets to size the work**, not commitments. Final counts come out of the manual case library ([03-manual-test-cases](../03-manual-test-cases/README.md)).

## 3. Test selection and tagging

Every test carries NUnit attributes — one *Category* for the suite, *Properties* for the slice:

```csharp
[Test]
[Category(TestCategories.Regression)]
[Property("Group", "1")]
[Property("Offering", "AscensusDailyFBIk")]
[Property("PlanType", "IndividualK")]
[Property("Priority", "P1")]
[TfsTestCase(0)]        // 0 until the TFS case exists; build fails CI lint if still 0 after Phase 4
public async Task SubmitAdvisorFlow_FeeBasedNewPlan_SavesAdvisorDataAsEntered() { … }
```

Selection examples (`dotnet test --filter`):

| Need | Filter |
|------|--------|
| Smoke only | `Category=Smoke` |
| Group 1 regression | `Category=Regression&Group=1` |
| One partner, everything | `Offering=StateFarmDailyIk` |
| P1 across the board | `Priority=P1` |
| Everything except quarantined | `Category!=Quarantine` |

## 4. Risk-based priority

Score each scenario 1–3 on **Impact** (money/compliance/customer), **Change frequency** (Ravens releases touch it often), **Defect history**. Sum → priority.

| Score | Priority | Rule |
|-------|----------|------|
| 8–9 | **P1** | Smoke + regression, hard gate |
| 6–7 | **P2** | Regression, soft gate |
| 4–5 | **P3** | Weekly |
| ≤ 3 | **P4** | Manual / on demand |

Pre-scored hot spots from the KB:

- Saved-data completeness per offering (past blob defects) → **P1**
- Fee text and legal/disclosure copy on landing + documents → **P1** (compliance)
- Plan effective date logic (wrong year bug, date-shift bug) → **P1**
- OTP lifecycle (valid, invalid, expired, blocked) → **P1**
- Duplicate-EIN hard-stop → **P1**
- Dashboard actions (cancel/extend/reactivate/resolve) → **P2**
- Rebrand text scan (no "CoPilot" after Ascensus Essentials rename) → **P2**
- Back/refresh behaviour in Unqork → **P2** (repeated defects in release notes)

## 5. The partner × scenario regression matrix (target)

`●` automated E2E with submitted-vs-saved · `○` automated smoke only · `M` manual · `—` n/a

| Scenario | Victory | Asc DailyLC | Asc DailyFB | Asc BalFwd | Ameriprise BalFwd | Pershing BalFwd | JPM BalFwd | State Farm | BAML IK | BAML Group | ShareBuilder IK | ShareBuilder Group |
|----------|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|
| Happy path — new plan | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● |
| Transfer / existing plan | ● | ● | ● | ● | ○ | ○ | ○ | ● | M | M | ● | ● |
| Advisor identifier variants (CRD / Rep / Agent) | ● | ● | ● | ● | ● | ● | ● | ● | — | — | — | — |
| Fund selection incl. default fund | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● |
| Payment election variants | ● | ● | ● | ○ | ○ | ○ | ○ | ● | ● | ● | ● | ● |
| Sponsor OTP + docs + sign (to "sent") | ● | ● | ● | ● | ○ | ○ | ○ | ● | ● | ● | ● | ● |
| Duplicate-EIN hard stop | ● | ○ | ○ | ○ | ○ | ○ | ○ | ○ | ● | ○ | ● | ○ |
| Content (fees, disclosures, branding) | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● | ● |
| Expiration / reminder emails | M | M | M | M | M | M | M | M | M | M | M | M |

Group 2.2 products add rows per Sales Portal partner (welcome-email content + prefill + advisor-sold flows); they are enumerated in [03-manual-test-cases/05](../03-manual-test-cases/05-group-2-2-sales-portal-and-partners.md).

## 6. Content (on-screen text) validation approach

On-screen copy is a first-class concern (fees, legal text, rebrands). Three complementary mechanisms:

| Mechanism | What it catches | Maintenance |
|-----------|-----------------|-------------|
| **Expected-content JSON** per offering/screen (`test-data/expected-content/<offering>.<screen>.json`) with keys like `headline`, `employerFees[]`, `faq[]` | Wrong fees, missing sentences, stale year | Edited by QA when copy changes; diff-friendly |
| **ARIA snapshot** (`ToMatchAriaSnapshotAsync`) of stable regions | Structural/text regressions without brittle CSS | Regenerate with a tool command; review diff |
| **Forbidden-text scan** (regex list: `CoPilot`, `Co-Pilot`, `Amundi` on Victory pages, `TODO`, `Lorem`, `undefined`, `{{`) | Rebrand leftovers, placeholders, template leaks | One list, global |

Rules: copy is compared **normalised** (trim, collapse whitespace, curly→straight quotes) and **partner-aliased** (a rebrand updates one alias file, not 40 tests). A copy change requires a PR touching the JSON — that PR is the audit trail for "who approved this text change".

## 7. What stays manual (and why)

| Area | Reason | Where documented |
|------|--------|------------------|
| Look-and-feel/visual polish, brand fidelity | Needs human judgement (visual diffs optional later) | Exploratory charters |
| Real DocuSign/Sertifi signing ceremony | Third-party UI, anti-automation | Manual case + `Spike` |
| Time-based emails (expiration, reminder, last chance) | Needs clock manipulation or waiting | Manual + Hangfire trigger when allowed |
| Third-party partner sites | Not ours | Manual smoke by partner contact |
| Exploratory testing after Ravens releases | Humans find the unexpected | Charter template in [03-manual-test-cases/README](../03-manual-test-cases/README.md) |

**Automation candidate test**: automate when *(runs more than ~5 times a quarter) AND (deterministic oracle exists) AND (UI is stable enough)*. Otherwise keep manual and revisit.

## 8. Release-impact selection (Phase 4 idea)

Ravens release notes list the Unqork **modules** being promoted. `[Doc: Team-Ravens-Agreements / release pages]` A small `module-map.json` (`moduleId → tags`) lets the pipeline choose *impacted* tests (e.g. module "Dealer Information" → `Offering=*&Screen=Dealer`) in addition to the nightly full run — matching the Ravens rule *"test affected offerings, shared modules, dependencies and the end-to-end flow."* Low effort once tags are consistent; high value for release cadence.

## 9. Defect handling

| Step | Rule |
|------|------|
| Classification (automatic hint) | Allure categories: **Product defect**, **Test defect**, **Environment**, **Data**, **Known issue** |
| Known issues | A `[KnownIssue("TFS-12345", until:"2026-12-31")]` attribute turns a failure into *Known issue* (not red) until the date; expired → red again |
| Bug creation | Manual at first, with the evidence bundle path pasted; Phase 4 may draft TFS bugs automatically for *Product defect* with repro steps |
| Flaky | Passed on retry ⇒ flagged *Flaky* on dashboard; > 2 flaky events in 10 runs ⇒ quarantine with owner |

## 10. Exit criteria for a release sign-off (proposed)

- Preflight green; Smoke 100 %; Regression P1 100 %; P2 ≥ 95 % with each failure triaged.
- No open *Product defect* with severity ≥ 2 in affected offerings.
- Content suite: zero forbidden-text hits; fee/disclosure checks green.
- Manual regression cases flagged "manual only" executed in the TFS plan and passed.
