# TFS manual test case catalog (read-only)

Pulled from Azure DevOps Server (`/_apis/test/plans`, api-version 5.0) and work item titles (api-version 6.0). **Do not edit TFS from automation.**

## Plans on your regression sheet

| Plan | Name | What it actually is |
| --- | --- | --- |
| **647787** | Onboarding API | REST API cases + automation twin in git. **Not** Unqork UI. |
| **909465** | Investment Selection Tool (IST) | **Onboarding API** investment/IST endpoints (~75 cases). **Not** advisor Unqork UI. |
| **836144** (under 647787) | User Scoped OTP Validate/Authentication | 17 OTP/SMS/portal-link API cases — **not** “complete DOE apps” despite sheet label |

There is **no** TFS plan named for Ravens Unqork manual UI. Plan **691007** Onboarding.UX has **zero** cases.

---

## Suite 836144 — all 17 case titles (OTP / security API)

| ID | Title |
| --- | --- |
| 836146 | Happy Path: Validate correct OTP for SecondaryUser |
| 836147 | Happy Path: Validate correct OTP for Advisor |
| 836148 | Unhappy Path: Unknown userId |
| 836149 | Unhappy Path: User belongs to a different onboarding |
| 836150 | Unhappy Path: Advisor validation does not save plan contact data |
| 836541 | Unhappy Path: Invalid OTP code (valid format) |
| 836542 | Unhappy Path: Invalid OTP format (wrong length) |
| 836543 | Unhappy Path: Invalid OTP format (non-number) |
| 836637 | Unhappy Path: Valid OTP entered after 5 minutes expired |
| 836662 | Unhappy Path: Missing OTP session header |
| 836663 | Unhappy Path: Onboarding ID not found |
| 836667 | Unhappy Path: Stale OTP code used after a newer OTP is issued |
| 836678 | Unhappy Path: Attempted OTP verification after Account suspended |
| 836716 | Unhappy Path: Secondary User validation does not save plan contact data |
| 836717 | Happy Path: Successful Sponsor SMS validation saves plan contact data |
| 836727 | Happy Path: Successful Sponsor SMS validation generates portal link |
| 836729 | Happy Path: Successful Advisor SMS validation generates portal link |

Tester on file: **Anitha Moturi** (Chrome config).

---

## Plan 909465 — static suites (~75 cases total)

| Suite ID | Suite name | Cases |
| --- | --- | ---: |
| 909515 | Create and read investment records | 8 |
| 909547 | Append and merge IST blob data | 3 |
| 909571 | Business name, disable, and reset | 7 |
| 909622 | Models and target date series | 4 |
| 909628 | Fund waivers, model names, non-eligible funds | 8 |
| 909637 | Complete investment commands (Cliff and Ark) | 6 |
| 909644 | Advisor Favorites | 8 |
| 909653 | Documents and PEK export | 4 |
| 909663 | Dynamics CRM fund lookup | 2 |
| 909576 | Fund list selection and fund queries | 11 |
| **909468** | **Operations investments** | **13** |
| **909666** | **Partner Dashboard proxy** | **1** |
| 909466 | Investment Selection Tool (IST) (root) | 0 |

### Suite 909666 (your “IST endpoints” row)

| ID | Title |
| --- | --- |
| 909668 | Partner user loads IST grid via dashboard BFF (Backend for Frontend) |

### Suite 909468 — sample titles (ops / admin API + one UI load case)

| ID | Title |
| --- | --- |
| 909469 | Ops user lists investments with default paging |
| 909470 | Ops user filters by istStatus |
| 909471 | Ops user applies product and date range filters |
| 909472 | Ops user downloads investments CSV export |
| 909474 | CSV export returns not found when no rows qualify |
| 909476 | Ops user retrieves a single ops record |
| 909490 | Ops record not found |
| 909491 | Ops user downloads PEK file |
| 909493 | Ops user downloads Investment Summary PDF |
| 909496 | Document missing on disk |
| 909507 | Ops refreshes document list from disk |
| 909510 | IST UI loads dropdown and visibility options |
| 909511 | Admin views command center update history |

These support **IST data setup / ops**, not replacing advisor Unqork walkthroughs.

---

## Plan 656891 — Onboarding.Setup.Plan API

126+ top-level suites tied to **user story work items** (ARK/PAS setup). Used by Archers/White for middle-tier verification. Not Ravens Unqork regression.

---

## Plan 658093 — Onboarding Workflow Api

Workflow saga automation twin: `WorkflowsTests.cs` in git.

---

## Plan 647787 — all static suites (100 cases)

| Suite ID | Suite name | Cases |
| --- | --- | ---: |
| 650309 | Create Onboarding Record | 18 |
| 836144 | User Scoped OTP Validate/Authentication | 17 |
| 836041 | Legacy OTP Validate/Authentication | 16 |
| 652387 | Get Onboarding Advisor Record | 12 |
| 655706 | Verify Plan Sponsor EIN | 8 |
| 658535 | Get Advisor CRD | 6 |
| 652428 | Get Onboarding Record | 5 |
| 833965 | Post Purchase | 4 |
| 661477 | GET Funds | 3 |
| 657303 | Stage completed plan document | 3 |
| 663369 | GET Brand Data Styles | 2 |
| 666977 | GET Bank Info by Routing Number | 2 |
| 663368 | GET Brand Colors | 2 |
| 661478 | POST Funds | 1 |
| 647788 | Onboarding API (root) | 1 |
| 658090 | Get Document by Document Id | 0 |
| 658091 | Get Documents by Onboarding Id | 0 |
| 832737 | SalesForce Opportunities | 0 |

**None of these** are step-by-step Unqork UI walkthroughs.

---

## Search note

No TFS test plan title matched **Team Ravens**, **Unqork manual**, or **DOE UI** in the first 200 plans. Ravens manual work remains **to be created**.

**Refresh counts (read-only):** `GET {base}/_apis/test/Plans/{planId}/suites/{suiteId}/testcases?api-version=5.0`