# Test cases — 901542

Environment: **QA only** (`retsupport-qax.unqork.io`, style `ist-ascensus`). Results are from the 2026-12-07 first open.

## Summary

| Id | Story | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| TC-901542-001 | 901542 / 901617 | Positive | Growth column total displays 100% | High | Pass |
| TC-901542-002 | 901542 / 901617 | Data | Review and PDF keep the same percentages | High | Pass |
| TC-901542-003 | 901663 | Regression | Last model column can be scrolled into view | Medium | Pass |
| TC-901542-004 | 901542 / 901617 | Negative | 99.19 and 98.19 stay short of 100% | High | Pass |
| TC-901542-005 | 901542 / 901617 | Negative | 33.33 three times stays 99.99% | High | Pass |
| TC-901542-006 | 901542 / 901617 | Positive | 0.1 + 0.2 + 99.7 displays 100% | High | Pass |
| TC-901542-007 | 901542 / 901617 | Negative | Continue is blocked while a column is short of 100% | High | Pass |
| TC-901542-008 | 901542 / 901617 | Monkey | Back does not bring back 99.999 | Medium | Pass |

## Cases

### TC-901542-001 — Growth column total displays 100%

| | |
| --- | --- |
| Story / AC | 901542 / discussion (AC field empty). Task 901617 |
| Type | Positive |
| Priority | High |
| Command Center row | 288 |
| Link | Fresh link, first open. Proposal 261207084105 |

**Preconditions**
- Startup investment on command center 288. GET model experience Fixed.

**Steps**
1. Open the portal link once.
2. Let's do it. Save and continue on Review fund lineup.
3. On Review model portfolios, read every column total, especially Growth (4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8).

**Expected**
- Each model column total is the text `100%`, shown in green.
- The page does not show `99.999999999999` or `99.99999999%`.
- Cell values stay in their own columns.

**Actual**
- First open of `istmodelportfoliosrequiredfixed`. All five totals are the text `100%` in green (`rgb(0, 128, 0)`): Conservative, Moderately-Conservative, Moderate, Growth, Aggressive.
- Growth cells: FPADX 4.8%, FXAIX 38.4%, SWAGX 20%, SWSSX 6.4%, VIMAX 9.6%, VTMGX 20.8%.
- Visible page text has no `99.999`. The only `99.9` strings in the HTML are AG Grid fade gradients (`99.93%`).
- Percentages sit in separate cells. The mashed production string `1.2% 4.8%6%` was not seen.

**Result:** Pass
**Evidence:** `evidence/02-models-growth-aggressive-totals-qa.png`, `evidence/02-models-full-table-scrolled-qa.png`

### TC-901542-002 — Review lists the same percentages

| | |
| --- | --- |
| Story / AC | 901542 / 901617 |
| Type | Data |
| Priority | High |
| Command Center row | 288 |
| Link | Same first open, continued. Not submitted |

**Preconditions**
- TC-901542-001 passed. Plan default auto-transfer answered No (the row does not preset it). FFR and AFCA were already VMFXX and disabled.

**Steps**
1. Save and continue through Plan default and Designated investment accounts.
2. On Review the plan, expand Model Portfolios.
3. Download a copy. Do not click Submit.

**Expected**
- Growth lists 38.4, 9.6, 6.4, 20.8, 4.8, and 20 with no long float.
- The other four models match the fixed grid.
- Submit is not clicked.

**Actual**
- Review shows five tables (Ticker, Fund Name, Percentage): Conservative, Moderately-Conservative, Moderate, Growth, Aggressive. Rebalance frequency Quarterly.
- Growth: FXAIX 38.4%, VIMAX 9.6%, SWSSX 6.4%, VTMGX 20.8%, FPADX 4.8%, SWAGX 20%.
- No `99.999` in the Review text.
- PDF saved as `evidence/03-review-download-a-copy-qa.pdf` (Download a copy finished). Word text extraction of that PDF was stopped before it finished, so the PDF bytes were not compared line by line. The on-screen Review text is the comparison.
- Submit was not clicked.
- A minimum-investment warning is on the page. It is outside this story.

**Result:** Pass
**Evidence:** Review text captured in this case. PDF file in `evidence/`.

### TC-901542-003 — Last model column scrolls fully into view

| | |
| --- | --- |
| Story / AC | 901663. Not the rounding task |
| Type | Regression |
| Priority | Medium |
| Command Center row | 288 |
| Link | Spare 2, proposal 261207093718, investment 861abe32-78a9-45f6-8467-97fd2649b1ca. Not submitted |

**Preconditions**
- Module IST Model Portfolios : Required Fixed is in QA. Fresh first open of spare 2. Fund lineup shows Page 1 of 2.

**Steps**
1. Let's do it. Save and continue on Review fund lineup.
2. On Review model portfolios, read the totals, then use the horizontal scrollbar until it stops.

**Expected**
- Growth still shows green 100%. The page does not show 99.999.
- The full AGGRESSIVE header is inside the grid and lines up with the Aggressive cells.

**Actual**
- 2026-12-07 retest. Growth cells: 4.8%, 38.4%, 20%, 6.4%, 9.6%, 20.8%, total 100% in green (`rgb(0, 128, 0)`). All five model totals are green 100%. Page text has no 99.999.
- At rest the center viewport is narrower than the 664 px of model columns. On this window the scrollbar range was 246 px and the Aggressive header started 246 px past the viewport.
- Scrolling the horizontal scrollbar to the end moves the header and the cells together (same left edge). Header text is AGGRESSIVE and the header sits fully inside the center viewport.
- Back to the fund lineup, then Save and continue, shows the same Growth numbers and 100% again.
- Submit was not clicked.
- A "Data is loading, please wait." dialog stayed up after the grid had already drawn and blocked the buttons until it was closed. Spare 1 (261207093707) opened with an empty fund lineup (Page 1 of 0), so it was not used for this result.

**Result:** Pass
**Evidence:** Measurements on spare 2. Earlier pictures `evidence/02-models-growth-aggressive-totals-qa.png` and `evidence/02-models-full-table-scrolled-qa.png` are from the first pass, before this promotion.

### TC-901542-004 — 99.19 and 98.19 stay short of 100%

| | |
| --- | --- |
| Story / AC | 901542 / 901617. Negative, custom models |
| Type | Negative |
| Priority | High |
| Command Center row | 23 (Custom fund list and Custom models). Fixed Mercer cells are read-only, so the near-100 numbers were typed here. |
| Link | Proposal 261207090148. Investment `1c5cde05-d69d-4bae-984e-7195f3deda5e`. Funds VFIAX, VTSAX, VBTLX. |

**Steps**
1. Create a custom model column of 50 + 49.19 + 0.
2. Create a second column of 40 + 30 + 28.19.
3. Create a control column of 33.3 + 33.3 + 33.4.

**Expected**
- 99.19 and 98.19 display as themselves, in red, and are not shown as 100%.
- The control that really sums to 100 displays green 100%.

**Actual**
- Conservative total is red `99.19%`.
- Growth & Income total is red `98.19%`.
- Moderately-Conservative total is green `100%`.
- No `99.999` in the page text.

**Result:** Pass
**Evidence:** `evidence/04-custom-99-19-and-98-19-red.png`

### TC-901542-005 — 33.33 three times stays 99.99%

| | |
| --- | --- |
| Type | Negative |
| Command Center row | 23 |

**Steps**
1. Enter 33.33 in all three funds of a column.
2. Also type 33.33333333 and leave the cell.

**Expected**
- 99.99 stays 99.99. It is not rounded to 100%.

**Actual**
- Three columns of 33.33 show a red `99.99%` total (Moderate, Moderately-Aggressive, Growth).
- The editor rewrites `33.33333333` to `33.33` when the cell is committed. The total of those three cells is still red `99.99%`.

**Result:** Pass
**Evidence:** `evidence/05-custom-99-99-red.png`, `evidence/06-custom-aggressive-100-green.png`

### TC-901542-006 — 0.1 + 0.2 + 99.7 displays 100%

| | |
| --- | --- |
| Type | Positive |
| Command Center row | 23 |

**Steps**
1. Enter Aggressive as 0.1, 0.2, and 99.7. In JavaScript, 0.1 + 0.2 is the same class of float that produced 99.99999999999999 in production.

**Expected**
- The total displays `100%` in green.

**Actual**
- Aggressive total is green `100%`. The long float is not shown.

**Result:** Pass
**Evidence:** `evidence/06-custom-aggressive-100-green.png`

### TC-901542-007 — Continue is blocked while a column is short of 100%

| | |
| --- | --- |
| Type | Negative |
| Command Center row | 23 |

**Steps**
1. With the mix above on the grid, choose rebalance Quarterly.
2. Click Save and continue. Do not click Submit.

**Expected**
- The page does not advance. A column that is 99.19, 98.19, or 99.99 is not treated as 100%.

**Actual**
- The first click, before a rebalance was chosen, said "A selection is required."
- After Quarterly, the page stayed on Create model portfolios and showed: "At least three model portfolios are required to proceed. Model allocations must equal 100%."
- Only the two columns that were really 100% (Moderately-Conservative and Aggressive) count as finished models. The red columns do not.

**Result:** Pass
**Evidence:** `evidence/07-near-100-continue-blocked.png`

### TC-901542-008 — Back does not bring back 99.999

| | |
| --- | --- |
| Type | Monkey |
| Command Center rows | 288 and 23 |

**Steps**
1. On the Mercer Fixed grid, go Back from Review through FFR and plan default to the model grid. Try to edit a percent.
2. On the custom grid, click Back to the model Yes/No question, switch No and then Yes, and come forward again.

**Expected**
- 99.999 does not reappear.
- Fixed Mercer percents cannot be typed over.

**Actual**
- Mercer totals after Back are still five green `100%` values. The Growth cell has the read-only class. No `99.999`.
- Custom percentages were cleared to `0%` after Back and forward. They were not saved by the blocked continue. No `99.999`.

**Result:** Pass
