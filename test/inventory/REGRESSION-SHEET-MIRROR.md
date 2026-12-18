# Manual regression sheet — Ravens vs Team White

Source workbook: Retirement Testing Team SharePoint Excel (Michael Williams mail, due 2025-12-18).

## Team Ravens (Swapnil Patil) — what you filed

| Row | Product | Where tests live | Automatable? |
| --- | --- | --- | --- |
| DOE Group 1 (Unqork) | Playwright folder in **Onboarding** git | YES (C# Playwright) | |
| DOE Group 2 (BAML & ShareBuilder Unqork) | Group2 EndToEnd in same repo | YES | |
| DOE Group 2.2 (Sales Portal Unqork) | Manual — welcome email vs options | NO | |
| IST (advisor Unqork app) | Story-by-story; no standing suite | NO | |
| IST endpoints under Onboarding Api | TFS plan **909465**, suite **909666** | API automation (not Unqork UI) | |
| Complete test suite for DOE Apps | TFS plan **647787**, suite **836144** | **Mislabeled** — suite is **User Scoped OTP** (17 API cases). See [TFS-CASE-CATALOG.md](TFS-CASE-CATALOG.md). | |

## Team White — what their rows actually are

| White label | Reality | Ravens equivalent? |
| --- | --- | --- |
| Onboarding Portal and DOE UI | Plan 647787 / suite **836144** = **User Scoped OTP** (17 cases), not Unqork UI | No — use Playwright links instead |
| Onboarding Group1 Workflow | `Onboarding.Workflow.Api.AutomationTest` | White middleware |
| Onboarding Group1, Group2, Group2.2 | `Onboarding.Api.AutomationTest` (API features) | White API layer |
| Onboarding Experience - Group 3 | `Onboarding.Experience` API tests | White / Group 3 |
| Sales Portal UI | One-line manual email note | Same as Ravens 2.2 |
| Partner Dashboard MFE | `DCA` … `PartnerDashboardTests.cs` | Dashboard MFE, not IST advisor app |
| IST Dashboard | `IstPlanManagementTests.cs` | Partner dashboard IST **plans** screen |
| Sales bridge Dashboard | `SalesbridgeDashboardTests.cs` | Sales Bridge MFE |

**Takeaway:** Copying White’s git links into Ravens rows would misstate ownership. Ravens owns **Unqork QA screens** (G1, G2, G2.2, advisor IST). White owns **API, ARK setup, Experience, dashboard MFE**.