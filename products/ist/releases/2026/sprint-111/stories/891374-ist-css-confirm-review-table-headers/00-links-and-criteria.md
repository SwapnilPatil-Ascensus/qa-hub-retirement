# 891374 and 890148: links and criteria (model tables on Review)

How to recreate this test. No portal token in this file. Stories: 891374 (task 893196) and 890148 (task 892392).

## Scenarios used

Payloads are in `payloads/` and in `Docs/scenarios/payloads/`. Table is in `Docs/SCENARIO-LIBRARY.md`.

| Key | Command center row(s) | Why | Install | Assets | Investment id | Proposal id | Walked |
| --- | --- | --- | --- | --- | --- | --- | --- |
| first link (not a key) | 23 | Custom models, blank fund list | Startup | 500,000 | ed383640-b607-4ccc-aa25-f1ce3244d39e | 261120121722 | Yes, to Review, 2026-11-20 12:17 PM |
| M1 | 23 | Same as the first link, saved as a scenario | Startup | 500,000 | made 12:36 PM | 261120123608 | No |
| M2 | 23 | Transfer variant | Transfer | 2,000,000 | made 12:36 PM | 261120123613 | No |
| M3 | 160 | ML 3(21), models shown | Transfer | 2,000,000 | made 12:36 PM | 261120123616 | No |
| M4 | 161-172 | ML 3(38) pick-one fund list | Startup | 500,000 | made 12:36 PM | 261120123619 | No |
| M5 | 63-68 | Custom models, fixed fund list | Startup | 500,000 | made 12:36 PM | 261120123621 | No |
| M6 | 41 | Fixed models | Startup | 500,000 | made 12:36 PM | 261120123623 | No |
| M7 | 42 | Pick-one model | Startup | 500,000 | made 12:36 PM | 261120123626 | No |
| M8 | 97-98 | Fixed, single model as default | Startup | 500,000 | made 12:36 PM | 261120123631 | No |

## Command center criteria that drive this story

| Column | Value | Effect |
| --- | --- | --- |
| modelExperience | Custom (99 rows) | Models question, Create model portfolios grid, one table per model on Review. The header test needs this. |
| modelExperience | Fixed (37 rows), PickOne (4 rows) | Predefined models. Review not yet checked. |
| modelExperience | NotAllowed (174 rows) | No Model Portfolios card. Negative case. |
| fundListExperience | Fixed, PickOne, Custom | CC 23 is Custom: blank fund list, add funds |

Positive rows: 23 (baseline), 160, 161-172, 63-68. Rows with other model types: 41 (Fixed), 42 (PickOne), 97-98 (Fixed with single default). Negative row: any with modelExperience NotAllowed (not yet picked). Full list: `model-command-center-rows.txt`.

## How to make the links

1. `scripts\New-ScenarioLinks.ps1 -Keys M1 -ShowLinks`
2. Swagger: https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html
3. Guide: `Docs/COMMAND-CENTER-GUIDE.md`

## Walk steps (M1 / CC 23)

Full steps and the model value table are in `MODEL-TABLE-HEADERS-TEST.md`. Short:

1. Open the link. Continue.
2. Choose "Start with a blank fund list". Save and continue.
3. Add `02261T205`, `02261T304`, `02261T403`, `02508D815`, `02508D823`, `02508D831`. Wait for each. Save and continue.
4. Models question: Yes.
5. Create model portfolios: fill all 7 columns so each totals 100%. Click another cell after the last entry. Pick Quarterly.
6. Plan default: select individual fund. Plan election. Save favorite: No.
7. Review. Expand every card. Do not Submit.

## Figma frames used

None exported yet. See `figma-comparison.md`.

## LogRocket

See `logrocket.md`.
