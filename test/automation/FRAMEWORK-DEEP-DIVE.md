# Automation framework deep dive

Snapshot from clones at `C:\Development\workspace\retirement-tfs` (master, 2026-12-18).

## Stack summary

| Track | Tech | Runner | Browser | CI |
| --- | --- | --- | --- | --- |
| **DOE UI (canonical)** | C# .NET 10, **Microsoft.Playwright** 1.50, **NUnit** 4 | `dotnet test` | Chromium (PageTest / Group2TestBase) | **TeamCity** (`TeamCity.VSTest.TestAdapter`) |
| **DOE UI (legacy JS)** | **@playwright/test** 1.54, Node | `npx playwright test` | Chromium, headless false by default | Allure reporter |
| **Onboarding API** | C# .NET 10, **WebApplicationFactory** + **RestSharp** | `dotnet test` (console exe project) | — | TeamCity |
| **Workflow API** | Same pattern as API | NUnit | — | TeamCity |
| **Partner dashboard MFE** | C# Playwright + **LDAP** login helper | NUnit | Chrome channel | TeamCity |
| **Experience** | Mix of C# unit tests + JS toolkit tests | dotnet / node | — | — |

---

## 1. C# Playwright — Group 1 (`Onboarding.UI.AutomationTest`)

**Path:** `Onboarding\Onboarding.UI.AutomationTest\Test\Onboarding.UI.AutomationTest`

### Pattern

- Tests inherit **`PageTest`** (Playwright.NUnit) via `BaseTest`.
- **Page Object Model:** `Pages/DOE/*.cs` (advisor + sponsor flows, DocuSign, fees, etc.).
- **Config:** `Configuration/testsettings.json` — QA Unqork landing URLs per partner. Login credentials come from config in the repo (shared White automation account — **do not copy to SharePoint or QA Hub**).
- **Data:** `TestDataManager` + SQL (Dapper, `Microsoft.Data.SqlClient`, Sybase client) to validate DB side effects.
- **Logging:** Serilog to `Logs/`.
- **Parallelism:** `[Parallelizable(ParallelScope.Self)]` on `BaseTest`.

### Test inventory (DOE folder)

| File | ~TestCases | Focus |
| --- | ---: | --- |
| `Group1AdvisorFlowTests.cs` | 17 | Advisor startup/transfer per partner |
| Partner `*SponsorFlowTests.cs` (8 files) | 3–5 each | Sponsor startup + transfer (+ Pershing DocuSign timeout) |
| `CRDNumberTests.cs` | 3 | CRD lookup |
| `EINNumberTests.cs` | 2 | EIN validation |
| `RoutingNumberTests.cs` | 5 | Routing lookup |
| **Total DOE** | **~42** | All Group 1 Unqork |

### Also in project

- `Tests/TestHarness/*` — Unqork **test-harness-onboarding-api** (API smoke via UI harness), not DOE production screens.

### Gaps vs Ravens scope

- No **Group 2.2 Sales Portal** specs in this project.
- No **IST advisor Unqork** specs.
- Sponsor flows use **deep-linked Unqork URLs** (embedded display ids), not only public landing URLs — manual smoke can start from landings in SharePoint QA Home.

---

## 2. C# Playwright — Group 2 (`Onboarding.UI.DOE.Group2.EndToEnd`)

**Path:** `Onboarding.UI.AutomationTest\Test\Onboarding.UI.DOE.Group2.EndToEnd`

### Pattern

- `Group2TestBase` — manual Playwright launch (not PageTest), `PlaywrightOptions` from `appsettings`, headless off unless `PLAYWRIGHT_HEADLESS` or TeamCity.
- **Helpers:** `BamlPurchaseRequestBuilder`, `ShareBuilderPurchaseRequestBuilder`, `OnboardingPurchaseApiClient` (creates purchase before UI).
- **SQL:** `OnboardingQueries`, `OtpQueries`, `CommandStateQueries` for OTP and command state.
- **86+ files** — rich BAML page objects under `Pages/DOE/Baml*`.

### Test inventory

| File | Tests | Focus |
| --- | ---: | --- |
| `BamlDoeExperienceTests.cs` | 1 | BAML Unqork path |
| `BamlPortalLinkTests.cs` | 1 | Portal SSO link |
| `ShareBuilderDoeExperienceTests.cs` | 1 | ShareBuilder simulator |
| `ShareBuilderPortalLinkTests.cs` | 2 | Portal links |

**Thin but official** — Friday regression sheet points here for G2.

---

## 3. JS Playwright — `Onboarding.AutomationTest`

**Path:** `Onboarding.AutomationTest\OnboardingAutomation`

- **72** `*.spec.js` files under `tests/`.
- Folders: `IKPlans/BAML|ShareBuilder`, `GroupPlans/`, `HardStop/`, `DocuSign/`, **`CoPilot/`** (Group 2.2–style flows), load tests, login utilities.
- **Allure** reporting; `workers: 1`; headless false in config.
- **Not** the path on the Friday Excel for Ravens (C# repo is) — treat as **extra corpus** for scenario ideas, hard stops, and CoPilot/G2.2.

---

## 4. Onboarding API automation

**Path:** `Onboarding.Api\Test\Onboarding.Api.AutomationTest`

- **Executable** test project (`OutputType` Exe), NUnit, hits **real QA API** via shared host factory.
- **JSON test data** under `TestData/` (purchases, Salesforce, BAML group, hard stops).
- Features map to White regression row “Group1, Group2, Group2.2” **API** — not Unqork UI.
- **~60 test classes**, **400+** `[Test(...)]` methods (Investments alone ~55).

TFS plan **647787** holds manual/API-linked suites; automation is code-first in git, not duplicated as Unqork steps.

---

## 5. Workflow API automation

**Path:** `Onboarding.Workflow.Api\Test\Onboarding.Workflow.Api.AutomationTest\WorkflowsTests.cs`

- Long-running saga/workflow tests (POST/GET workflow, Ark, Salesforce, Chorus consumers).
- TFS plan **658093**.

---

## 6. DCA Partner Dashboard E2E

**Path:** `DCA\MFE\DCA.Partner.Dashboard.UI\Tests\DCA.Partner.Dashboard.UI.EndToEndTests`

| File | ~Tests | What it is |
| --- | ---: | --- |
| `PartnerDashboardTests.cs` | ~65 | Newport partner dashboard |
| `IstPlanManagementTests.cs` | ~21 | **Digital IST** tab — grid, search, filters (MFE) |
| `SalesbridgeDashboardTests.cs` | ~22 | Sales Bridge dashboard |

Playwright + **LDAP** (`LdapSecurityClient`) + partner-specific navigation.  
This is **not** the advisor IST Unqork app (portal investment link).

---

## 7. Onboarding.Experience

Separate repo clone — hundreds of **C# unit** tests (Sales Bridge, flows, encryption) plus JS **Toolkit** tests. White “Group 3 / Experience” track. Ravens Unqork DOE does not replace this.

---

## How tests are run (typical White / CI)

1. **TeamCity** — Onboarding project builds; VSTest adapter publishes results.
2. **Local** — Visual Studio Test Explorer or `dotnet test` on a test csproj with QA config / VPN.
3. **Playwright install** — `pwsh bin/Debug/net10.0/playwright.ps1 install` (first time).
4. **JS** — `npm ci` in `OnboardingAutomation`, then `npx playwright test`.

Ravens do not need to run full API suites for daily Unqork QA; use **manual P0** when AuthServer/Bamboo SQL is unstable.

---

## Credentials and secrets

- UI automation configs in git use **shared automation accounts**. Never paste into SharePoint, TFS, or QA Hub reports.
- OTP in tests often pulled via SQL helpers — same rule.
- Portal links with `token=` stay in temp only (QA Hub IST rules).