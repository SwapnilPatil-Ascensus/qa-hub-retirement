# 02 — Framework architecture

> **Purpose:** describe the layers, responsibilities, dependency rules, design patterns and the life of a single test. The aim is *few concepts*: a QA engineer should only need to learn five.

## 1. The five concepts a tester must know

| # | Concept | One-line meaning | Example |
|---|---------|------------------|---------|
| 1 | **Scenario** | The data for one onboarding (who, what plan, which funds) | `OnboardingScenarioBuilder.For(partner).NewPlan().Build()` |
| 2 | **Flow** | A readable journey that drives the UI with a scenario | `AdvisorFlow.CompleteAsync(scenario)` |
| 3 | **Page / Component** | Where the locators live (Unqork controls wrapped once) | `FirmInformationPage`, `UnqorkTextInput` |
| 4 | **Verify** | Compare what was entered vs what was saved | `Verify.Saved(…).Matches(ledger, fieldMap)` |
| 5 | **Evidence** | Everything needed to triage, produced automatically | trace, screenshot, ledger, comparison report, logs |

If a feature of the framework does not map to one of these, question whether it belongs.

## 2. Layered architecture

```mermaid
flowchart TB
  subgraph Tests["DOE.QA.Tests - what to check"]
    T1["Smoke / Content / Functional / Regression / Dashboard / Api"]
  end
  subgraph Fw["DOE.QA.Framework - how to check"]
    direction TB
    FL["Flows<br/>AdvisorFlow, SponsorFlow, DashboardFlow"]
    PG["Pages + Components<br/>Playwright wrappers"]
    VF["Validation<br/>ComparisonEngine, FieldMaps, Rules"]
    AP["Api<br/>generated clients + Eventually"]
    DT["Data<br/>Scenarios, Builders, Catalog"]
    IN["Integrations<br/>OTP, Mail, DocuSign, Tfs, LogRocket"]
    RP["Reporting + Logging"]
    CF["Config + EnvironmentGuard"]
  end
  T1 --> FL
  T1 --> VF
  FL --> PG
  FL --> DT
  PG --> CF
  VF --> AP
  AP --> CF
  FL --> IN
  T1 --> RP
```

### Dependency rules (enforced by namespace + review, optionally by an architecture test)

1. `Tests` → may use everything in `Framework`.
2. `Flows` → use `Pages`, `Data`, `Integrations`; **never** call APIs for verification (verification belongs to the test via `Validation`).
3. `Pages` → know only Playwright and `Config`; **no assertions about business data** (they may assert *"page is displayed"* inside `WaitUntilDisplayedAsync`).
4. `Validation` → pure logic + `Api`; **no Playwright** references. This keeps it unit-testable without a browser.
5. `Api` → no UI knowledge.
6. `Config` → depends on nothing.

## 3. Responsibilities (what lives where)

| Namespace (folder) | Contains | Does NOT contain |
|--------------------|----------|------------------|
| `Config` | `TestSettings`, environment profiles, `EnvironmentGuard`, secrets loading | Business data |
| `Logging` | Serilog setup, `TestLog` helpers, correlation context | Test assertions |
| `Data` | `PartnerProfile`, `PartnerCatalog`, builders, `OnboardingScenario`, reference data readers | HTTP or UI code |
| `Ui` | `Components/` (`UnqorkTextInput`, `UnqorkSelect`, `UnqorkRadio`, `UnqorkButton`…), `Pages/`, `Flows/`, `SubmissionLedger` | Locators in tests; sleeps |
| `Api` | Generated clients (in `Generated/`), `OnboardingApi` facade, `Eventually` poller, call logging handler | UI code |
| `Validation` | `ComparisonEngine`, `FieldMap`, `Transforms`, `Rules`, `ContentVerifier`, `ComparisonReport` | Playwright |
| `Integrations` | `IOtpCodeProvider` + implementations, `IMailbox`, `IESignatureProbe`, `TfsResultPublisher`, `LogRocketLink` | Business assertions |
| `Reporting` | Allure helpers, evidence bundle writer, coverage-matrix generator | Test logic |

## 4. Design patterns used (and why they are the *light* version)

| Pattern | Used for | Light-weight rule |
|---------|----------|-------------------|
| **Page Object** | One class per Unqork screen | Methods named by *intent* (`EnterBusinessNameAsync`), not by control |
| **Component Object** | Reusable Unqork controls | One wrapper per control type; handles label lookup, shadow DOM, masked inputs; **auto-records to ledger** |
| **Flow (Journey)** | Multi-screen sequences | Reads like a manual test; < 40 lines per flow method |
| **Builder** | Scenario data | Fluent defaults + `With…` overrides; no random without a seed |
| **Strategy (via data)** | Partner differences | `PartnerProfile` capabilities (`HasDealerCrd`, `UsesAgentNumber`), **not** subclasses per partner |
| **Ports & Adapters** | OTP, mail, e-sign, downstream systems | Interfaces in `Integrations`; implementation chosen by config |
| **Ledger** | Remember what the UI submitted | Append-only; recorded in components, so tests can't forget |
| **Specification (rules)** | PAS expected documents, forbidden text | Data files + tiny evaluators |

## 5. Life of one regression test

```mermaid
sequenceDiagram
  participant N as NUnit
  participant B as DoeUiTest base
  participant T as Test
  participant F as AdvisorFlow
  participant P as Pages/Components
  participant L as Ledger
  participant V as Verify
  participant A as Onboarding API
  N->>B: SetUp
  B->>B: EnvironmentGuard, start trace, log context
  N->>T: run test
  T->>T: build scenario (unique EIN, email)
  T->>F: CompleteAsync(scenario)
  F->>P: fill screens
  P->>L: record field and value
  F-->>T: onboardingId
  T->>V: Saved(onboardingId).Matches(ledger, fieldMap)
  V->>A: poll GET until stable or timeout
  A-->>V: advisor blob, sponsor blob
  V->>V: compare with transforms and masking
  V-->>T: ComparisonReport (attached)
  N->>B: TearDown
  B->>B: stop trace, attach evidence on fail, publish result to TFS
```

## 6. Execution model

| Topic | Decision |
|-------|----------|
| Parallelism | Fixture-level (`ParallelScope.Self`); typical degree 4 locally, 4–6 in CI; each fixture = one partner × journey |
| Browser lifecycle | One browser per worker (Playwright NUnit default), **new context per test** (isolation) |
| State between tests | None. If a test needs "an onboarding that already has advisor data", it creates it via UI/API in a `[OneTimeSetUp]` of *its own fixture* only |
| Sequential journeys | Advisor→Sponsor can be one test with `Step()` blocks (Allure steps) to avoid fixture-order dependence |
| Timeouts | Default action 15 s, navigation 45 s, `Eventually` window 90 s (configurable per environment) |
| Retries | Off by default. CI may enable `Retry(1)` **only** for tests tagged `Network` after the flaky policy is agreed; a pass-on-retry is always reported as *Flaky* |
| Headless | CI headless; local headed with `--slowmo` optional |
| Auth | Public landing pages need none; dashboards use Playwright **storage state** cached per role per run `[Research]` |

## 7. Extension points ("to add X, do Y")

| To add… | Do this | Files touched |
|---------|---------|---------------|
| A new partner/offering | Add a `PartnerProfile` entry (capabilities, URL params, expected fees), a field-map override if needed, an expected-content JSON; add it to `PartnerCatalog.Group1/2/22` | `Data/PartnerCatalog.cs`, `test-data/field-maps/…`, `test-data/expected-content/…` |
| A new screen | Add a `Page` class + methods; reuse components; extend the flow | `Ui/Pages/…`, `Ui/Flows/…` |
| A new Unqork control type | Add one `Unqork*` component with the same interface (`FillAsync`, `SelectAsync`, `ReadAsync`) | `Ui/Components/…` |
| A new saved field | Add a line in the field map (`uiKey`, `apiPath`, `transform`) | `test-data/field-maps/…json` |
| A new transform (e.g., SSN mask) | Add to `Transforms` + a unit test | `Validation/Transforms.cs`, `DOE.QA.Framework.Tests` |
| A new API endpoint | Re-export Swagger → regenerate → add facade method | `contracts/`, `Api/…` |
| A new downstream system | Implement an `I…Adapter` interface; add a config switch | `Integrations/…` |
| A new report widget | Add generator in `Reporting` + a section in the coverage page | `Reporting/…` |

## 8. Error handling and evidence

| Failure type | Detected where | Evidence automatically attached | Category hint |
|--------------|----------------|---------------------------------|---------------|
| Locator/timeout | Playwright | trace.zip, screenshot, DOM snapshot, console, network log | Test defect or Product defect (triage) |
| Assertion on page text | Test/`ContentVerifier` | screenshot, expected vs actual diff | Product defect (content) |
| Submitted ≠ saved | `ComparisonEngine` | `ComparisonReport` (HTML + JSON), API response bodies (masked), ledger | Product defect (White) |
| Poll timeout | `Eventually` | last observed value, workflow status, elapsed time, correlation IDs | Environment or Product defect (workflow stuck) |
| Preflight failure | Preflight suite | which check failed, flag values | Environment |
| Guard violation (non-QA host) | `EnvironmentGuard` | host name, config source | Safety stop |

## 9. Configuration model

Layered, last wins: `appsettings.json` → `appsettings.{Env}.json` → user-secrets (local) → environment variables / TeamCity parameters.

```jsonc
{
  "Environment": "qa",
  "Ui":   { "BaseUrl": "https://retsupport-qax.unqork.io", "Headless": true, "Browser": "chromium", "Channel": "chrome" },
  "Api":  { "OnboardingBaseUrl": "https://internal-api-qa.ascensus.com/onboarding", "UseKong": false },
  "Timeouts": { "ActionSeconds": 15, "NavigationSeconds": 45, "EventuallySeconds": 90 },
  "Features": { "Otp": "FixedCode", "Mail": "None", "TfsPublish": false, "Allure": true, "LogRocket": false },
  "Allowlist": { "UiHosts": ["retsupport-qax.unqork.io"], "ApiHosts": ["internal-api-qa.ascensus.com"] }
}
```

`EnvironmentGuard` refuses to start if any configured host is not in the allow-list (PRO hosts are never in it). No credentials live in these files — see [05-security](../02-standards/05-security-and-data-handling.md).
