# Links and criteria — 901542

QA only. No portal token is stored here.

## Why this row

The production report is the Mercer Advisors Ascensus 3(38) product. Command center **288** is that product: fund list Fixed (`Ascensus Mercer 3(38)`), models Fixed (`Mercer Advisors Models`, five models, six funds), plan default Fixed target date, FFR Fixed, AFCA Fixed, satellite No. Combo catalog key **R62**.

The screen in the report is `istmodelportfoliosrequiredfixed` (“Review model portfolios”). The workflow for command center 288 includes that module. Trust the GET: `commandCenterCode` 288 and `modelExperience` Fixed.

## Link used

| Field | Value |
| --- | --- |
| Created | 2026-12-07, IST Studio `POST /api/links` |
| Business | QA 901542 C288 261207084105 |
| Proposal | 261207084105 |
| Investment | `8215e1a0-fd1c-41d5-ba3d-644ccdd10928` |
| Installation | Startup |
| Plan type sent | null (blank on the command center row) |
| Command center returned | 288 (matches the row picked) |
| Open | Submitted by Swapnil on 2026-12-07. Do not open this one again. |
| Payload file | `payloads/cc288-create.json` |

Do not reuse this link. It was walked through Review, then submitted in the app, so the session is closed.

QA URL, no token: `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=8215e1a0-fd1c-41d5-ba3d-644ccdd10928&userRole=Advisor`

IST Studio: `http://localhost:5088`

## Spare Mercer links for manual testing

Created 2026-12-07 after the first Mercer link was submitted. Same row: command center 288, models Fixed, fund list Ascensus Mercer 3(38). No portal token is stored. Open one at a time, in a single IST tab.

Spare 1 was opened on 2026-12-07. The fund lineup stayed empty (Page 1 of 0), so it was not used for the scroll result. Spare 2 is the scroll retest. It is still open in the app and was not submitted. Spare 3 has not been opened.

| # | Business | Proposal | Investment | QA address (no token) |
| --- | --- | --- | --- | --- |
| 1 | QA 901542 C288 261207093707 | 261207093707 | `8c2e0f36-0b91-4f7e-ab25-52214f38db9c` | https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=8c2e0f36-0b91-4f7e-ab25-52214f38db9c&userRole=Advisor |
| 2 | QA 901542 C288 261207093718 | 261207093718 | `861abe32-78a9-45f6-8467-97fd2649b1ca` | https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=861abe32-78a9-45f6-8467-97fd2649b1ca&userRole=Advisor |
| 3 | QA 901542 C288 261207093720 | 261207093720 | `cc678a9b-d9bd-4064-bcb5-6b33b404224c` | https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=cc678a9b-d9bd-4064-bcb5-6b33b404224c&userRole=Advisor |

Payload files: `payloads/cc288-spare-1.json`, `payloads/cc288-spare-2.json`, `payloads/cc288-spare-3.json`. GET on each returned command center 288 and model experience Fixed.

## Negative link (custom models)

Fixed Mercer cells cannot be edited, so the near-100 combinations were typed on command center **23** (Custom fund list, Custom models).

| Field | Value |
| --- | --- |
| Created | 2026-12-07, IST Studio |
| Business | QA 901542 C23 261207090148 |
| Proposal | 261207090148 |
| Investment | `1c5cde05-d69d-4bae-984e-7195f3deda5e` |
| Command center returned | 23 |
| Funds | VBTLX, VTSAX, VFIAX |
| Open | Walked. Not submitted. Marked Abandoned after the negative pass. |
| Payload file | `payloads/cc23-negative.json` |

QA URL, no token: `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=1c5cde05-d69d-4bae-984e-7195f3deda5e&userRole=Advisor`

## Expected percentages (from the story discussion)

Growth column, the set that JavaScript sums to `99.99999999999999`:

| Ticker | Growth |
| --- | --- |
| FPADX | 4.8% |
| FXAIX | 38.4% |
| SWAGX | 20% |
| SWSSX | 6.4% |
| VIMAX | 9.6% |
| VTMGX | 20.8% |

Base-10 sum is 100. The screen must show **100%**, not the long float.

## Negative criteria

Typed on the custom grid, not on the fixed Mercer grid:

| Combination | Must display |
| --- | --- |
| 50 + 49.19 + 0 | 99.19%, not 100% |
| 40 + 30 + 28.19 | 98.19%, not 100% |
| 33.33 + 33.33 + 33.33 | 99.99%, not 100% |
| 33.3 + 33.3 + 33.4 | 100% |
| 0.1 + 0.2 + 99.7 | 100% (this is the float trap) |

Save and continue must stay on the page while any used column is short of 100%. Submit is not clicked. Back must not bring back `99.999`.

## Out of this pass

Task **901663** was retested in QA on 2026-12-07 on spare 2 (proposal 261207093718). The scrollbar brings the full AGGRESSIVE header into view, lined up with the cells. Growth stays green 100%. Submit was not clicked.
