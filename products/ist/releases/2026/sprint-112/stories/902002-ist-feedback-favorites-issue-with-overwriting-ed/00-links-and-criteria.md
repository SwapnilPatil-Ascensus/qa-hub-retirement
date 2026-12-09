# Links and criteria - 902002

QA only. **No portal tokens.** Updated 2026-12-08.

## Criteria (story + 902595)

1. After favorite **edits** on first runthrough, reopen must **not** show Use Saved Favorite / blank list.
2. Edits must remain on fund lineup.
3. First open may still show favorite selection.
4. After **Use this favorite with no changes** (no Submit), reopen must **still** offer blank vs Use saved favorite.
5. After an **exception / non-eligible** fund is added, reopen must **skip** favorite selection.
6. Submit not required / not clicked.

## Walks used

### Walk A — 902307 (2026-12-07)

| Field | Value |
| --- | --- |
| Command center | 23 Custom |
| Proposal | 261207141103 |
| Investment | 5ece3e3b-dcc8-4c05-bbc4-5e9e428e3d0b |
| Business | QA 902002 C23 261207141103 |
| Payload | `payloads/cc23-retest.json` |
| Open in Unqork (no token) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=5ece3e3b-dcc8-4c05-bbc4-5e9e428e3d0b&userRole=Advisor` |

### Walk B — 902595 (2026-12-08)

| Field | Value |
| --- | --- |
| Command center | 23 Custom |
| Proposal | 261208145056 |
| Investment | e6e1576e-65fd-4106-a9bf-13b7dbbc71f3 |
| Business | QA 902595 C23 261208145056 |
| Payload | `payloads/cc23-902595-nonelig.json` |
| Exception fund | XXXXX / QA Exception Fund X / Active |
| Open in Unqork (no token) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId=e6e1576e-65fd-4106-a9bf-13b7dbbc71f3&userRole=Advisor` |

## Extra validation links

| Tool | URL |
| --- | --- |
| IST Studio | http://localhost:5088 |
| Partner Dashboard QA | https://secure-qa.ascensus.com/onboarding/partner |
| Onboarding API Swagger QA | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| QA Hub | http://localhost:5090/ |
| HTML report (hub) | http://localhost:5090/f/hub/products/ist/releases/2026/sprint-112/stories/902002-ist-feedback-favorites-issue-with-overwriting-ed/902002-Favorites-Second-Runthrough-QA-Report.html |

## Evidence map

| File | Proves |
| --- | --- |
| `evidence/01-second-open-landing-only.png` | 902307 reopen → landing only |
| `evidence/01b-second-open-skips-to-fund-lineup.png` | 902307 skip → fund lineup, 10 funds |
| `evidence/02-target-date-series-ok.png` | Healthy target date (Year Increment 3) |
| `evidence/03-target-date-invalid-option-year-increment.png` | Non-story: Year Increment 5 / invalid option |
| `evidence/04-review-stop-before-submit.png` | 902307 Review; no Submit |
| `evidence/902595-A1-review-after-no-changes.png` | 902595 Review after no-changes |
| `evidence/902595-A2-reopen-favorite-choice-still-shown.png` | 902595 reopen still offers favorites |
| `evidence/902595-C1-after-exception-skips-favorite-to-fund-lineup.png` | 902595 skip after exception |
| `evidence/902595-C2-page2-exception-fund-XXXXX.png` | Exception fund XXXXX on page 2 |
