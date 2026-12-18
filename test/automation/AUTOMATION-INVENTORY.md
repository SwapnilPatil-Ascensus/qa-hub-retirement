# Automation inventory (cloned repos)

## 1. Onboarding — C# Playwright (primary for regression sheet)

**Path:** `retirement-tfs\Onboarding\Onboarding.UI.AutomationTest`

### Group 1 — `Test\Onboarding.UI.AutomationTest\Tests\DOE`

| File | Covers |
| --- | --- |
| `AmeripriseSponsorFlowTests.cs` | G1 sponsor |
| `AmundiSponsorFlowTests.cs` | G1 sponsor (Victory/Amundi) |
| `AscensusBalFwdSponsorFlowTests.cs` | G1 sponsor |
| `AscensusDailyFeeBasedSponsorFlowTests.cs` | G1 sponsor |
| `AscensusDailyLCSponsorFlowTests.cs` | G1 sponsor |
| `JPMorganSponsorFlowTests.cs` | G1 sponsor |
| `PershingSponsorFlowTests.cs` | G1 sponsor |
| `StateFarmSponsorFlowTests.cs` | G1 sponsor |
| `Group1AdvisorFlowTests.cs` | G1 advisor (all partners) |
| `CRDNumberTests.cs`, `EINNumberTests.cs`, `RoutingNumberTests.cs` | Lookups / validation |

### Group 2 — `Test\Onboarding.UI.DOE.Group2.EndToEnd\Tests\DOE`

| File | Covers |
| --- | --- |
| `BamlDoeExperienceTests.cs` | BAML Unqork flow |
| `BamlPortalLinkTests.cs` | BAML portal SSO link |
| `ShareBuilderDoeExperienceTests.cs` | ShareBuilder simulator |
| `ShareBuilderPortalLinkTests.cs` | SB portal link |

Page objects under `Pages\DOE\` (BAML + ShareBuilder) — use for **screen-based** manual case naming.

## 2. Onboarding.AutomationTest — JS Playwright (legacy / broader)

**Path:** `retirement-tfs\Onboarding.AutomationTest\OnboardingAutomation\tests`

**72** `*.spec.js` files: BAML/SB IK and Group, hard stops (EIN, IRA, business group), DocuSign, load tests, **`CoPilot/`** (13 files — G2.2 / Sales Portal style flows).  
**Team:** likely White/SDET historical. Useful for **gap analysis** and extra scenarios not in C# suite. Counts: [TEST-COUNTS.md](TEST-COUNTS.md).

## 3. Onboarding.Api.AutomationTest — API (not UI)

**Path:** `retirement-tfs\Onboarding\Onboarding.Api\Test\Onboarding.Api.AutomationTest`

Feature folders: Administration, Analytics, BrandContentDelivery, Commands, CoreOnboarding, CrdLookup, Documents, ExternalWebhooks, Funds, Investments, Partners, ProspectiveSales, Security, SponsorLookup.

Matches White regression row “Group1, Group2, Group2.2” **API** — not Unqork.

## 4. Onboarding.Workflow.Api.AutomationTest

`WorkflowsTests.cs` — workflow API (plan 658093).

## 5. DCA — Partner dashboard E2E

**Path:** `retirement-tfs\DCA\MFE\DCA.Partner.Dashboard.UI\Tests\DCA.Partner.Dashboard.UI.EndToEndTests`

| File | White sheet label |
| --- | --- |
| `PartnerDashboardTests.cs` | Partner Dashboard MFE |
| `IstPlanManagementTests.cs` | IST Dashboard |
| `SalesbridgeDashboardTests.cs` | Sales bridge Dashboard |

## 6. Onboarding.Experience

API automation tests under Experience repo — Group 3 / Sales Bridge (White).

---

**Ravens Playwright roadmap (discussion):** extend C# suite for G2.2 and IST only after manual P0 cases exist in TFS; prefer same repo patterns as G1/G2.