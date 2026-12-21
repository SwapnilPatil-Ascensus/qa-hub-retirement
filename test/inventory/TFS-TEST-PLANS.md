# TFS test plans — read-only inventory

Pulled via `/_apis/test/plans` (api-version **5.0**). Sprint work items stay read-only; **Team Ravens manual plan** is maintained via `test/scripts/Push-TfsManualRegression.ps1` when approved.

## Plans tied to the regression sheet

| Plan ID | Name | Top-level suites | Notes |
| --- | --- | --- | --- |
| **647787** | Onboarding API | 18 | **100** manual cases total (all API). Suite **836144** = OTP (17). Largest suite **650309** Create Onboarding Record (18). Detail: [TFS-CASE-CATALOG.md](TFS-CASE-CATALOG.md). |
| **909465** | Investment Selection Tool (IST) | 13 | **Onboarding API** investment endpoints — not Unqork advisor UI. Suite **909666** = *Partner Dashboard proxy* (1 case). |
| **658093** | Onboarding Workflow Api | 1 | Workflow API automation (~6 cases in root suite). |
| **656891** | Onboarding.Setup.Plan API | 126+ | ARK / PAS story-linked suites (setup layer). Not Unqork. |
| **691007** | Onboarding.UX | 1 | Empty — zero cases. |

### Plan 647787 — suite names (API)

Create Onboarding Record · Get Advisor CRD · GET Bank Info by Routing Number · GET Brand Colors · GET Brand Data Styles · Get Document(s) · GET Funds · Get Onboarding Advisor/Record · Legacy OTP · Onboarding API (root) · POST Funds · Post Purchase · SalesForce Opportunities · Stage completed plan document · **User Scoped OTP** · Verify Plan Sponsor EIN

### Plan 909465 — suite names (IST / investments API)

Advisor Favorites · Append and merge IST blob · Business name, disable, reset · Complete investment commands (Cliff and Ark) · Create/read investment records · Documents and PEK export · Dynamics CRM fund lookup · Fund list selection · Fund waivers / model names / non-eligible · Models and target date series · **Operations investments** · Partner Dashboard proxy

## Team Ravens — Unqork manual regression

| Plan ID | Name | Cases | Link |
| --- | --- | --- | --- |
| **910112** | Team Ravens — Unqork manual regression | **33** (+ suites incl. IST Create link) | [Define](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&suiteId=910113) · [Execute](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/execute?planId=910112&suiteId=910113) |

Local manifest: `test/manual/team-ravens-unqork/_tfs-export/tfs-plan-record.json`