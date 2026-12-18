# 895582 — Links and criteria

Story: [895582](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895582)  
QA task: [899280](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/899280)  
Sprint 112 · QA only · Submit not clicked · Download a copy PDF out of scope (Swapnil)

## What this is

Pick One model experience (Focus Partners). On Review, Model Portfolios must show the selected set name, each model title above its table (not `None`), and fund rows with Ticker / Fund Name / Percentage. After Back or Edit, and after changing the model set, the same data must still show. Prior QA (2026-11-20, CC 42) saw `None` titles and empty grids (`Dynamic Grid is not configured as editable`) after a set change.

## Acceptance criteria

| # | Criterion | Source |
| --- | --- | --- |
| AC1 | On first reach of Review, Model Portfolios lists the selected set name and each model with its real title above the table (for example Defensive, Conservative — not `None`). | Task 899280 + expected screenshot |
| AC2 | Each model table shows Ticker, Fund Name, Percentage with fund rows and allocations for that model. | Task 899280 + expected screenshot |
| AC3 | Back from Review (or Edit Model Portfolios), return without changing the set: tables and titles still correct. | Story AC + task |
| AC4 | Change the Pick One model set, continue to Review: tables show the **new** set’s funds, percentages, and model titles. No empty grid / `Dynamic Grid is not configured as editable`. | Story description (especially likely after change) |
| AC5 | Edit Model Portfolios from Review, change or re-confirm the set, return to Review: same as AC4. | Task 899280 |
| AC6 | Regression on other Pick One Focus Partners rows (CC 107, CC 112): model titles and allocations still populate after first pass and after a set change. | Swapnil scope |

Out of scope for this pass: Download a copy PDF, Submit, Production.

## How to create the scenarios

1. Start QA Hub (`.\Start-QaHub.ps1`) so IST Studio is on port 5088.
2. From `products/ist`:  
   `.\scripts\New-ScenarioLinks.ps1 -Keys P42,P107,P112 -ShowLinks`  
   Links go only to `%TEMP%\ist-scenario-links.json` (token not stored in the repo).
3. Or use IST Studio / Review combos: shapes R11 (CC 42), R30 (CC 107), R34 (CC 112).
4. Open one portal link at a time in a single IST tab. Stop before Submit.

## Investments for this pass

Filled when links are created. Portal tokens are not stored here. Use **Open in QA** from the HTML report or recreate with the script.

| Walk | Key | Target CC | Product | Models | Plan default | Proposal | Investment | Business |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A (primary) | P42 | 42 | Ascensus · Focus Partners | PickOne | Fixed Target date | 261214113852 | 2b859808-083f-485d-a96a-6c0415cc0651 | QA 895582 P42 261214113852 |
| B (regression) | P107 | 107 | DBCB Ascensus · Focus Partners | PickOne | Fixed Select individual fund | 261214120518 | 35aa1e2f-8bda-4a96-a49a-20643adab1ea | QA 895582 P107 261214120518 |
| C (regression) | P112 | 111/112 matched | DBCB Vanguard Advisor · Focus Partners | (resolve on open) | Fixed Select individual fund | 261214113910 | 55a1e7e7-b8b1-4cbe-94a5-a9108c6a3541 | QA 895582 P112 261214113910 |

## Payload shape (no token)

| Key | productName | planType | channel | fiduciary | managedAccountProvider | estimatedAssets |
| --- | --- | --- | --- | --- | --- | --- |
| P42 | Ascensus | 401(k) | Advisor Sold | 3(38) Focus Partners | null | 500000 |
| P107 | DBCB Fund Account (Ascensus) | Cash Balance | Advisor Sold | 3(38) Focus Partners | None | 500000 |
| P112 | DBCB Fund Account (Vanguard Advisor) | Cash Balance | Institutional | 3(38) Focus Partners | None | 500000 |

Files: `Docs/scenarios/payloads/P42.json`, `P107.json`, `P112.json`.

## Test cases (criteria table)

| Case | Walk | What to check | AC | Result |
| --- | --- | --- | --- | --- |
| TC-895582-001 | A | First Review: set name + model titles (not None) + fund rows | AC1, AC2 | Pass |
| TC-895582-002 | A | Back then continue, same set: still populated | AC3 | Pass |
| TC-895582-003 | A | Change model set, Review: new set data + titles | AC4 | Pass |
| TC-895582-004 | A | Edit from Review, change or re-save set, Review again | AC5 | Pass |
| TC-895582-005 | B | CC 107 first Review + set change | AC6 | Pass with observation |
| TC-895582-006 | C | CC 112 first Review + set change | AC6 | Not run |

## Related closed / in-flight work

| Id | Type | State | Role |
| --- | --- | --- | --- |
| 899277 | Development | Done | Erik Youdal |
| 899278 | Add Task to Promotion List | To Do | Erik Youdal |
| 899279 | Promote to QA | In Progress | Aashay Bhargava |
| 899280 | QA Review | To Do | Swapnil Patil |
| Prior finding | 891374 folder | — | CC 42 wipe after set change + None titles (2026-11-20) |
