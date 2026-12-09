# Model Portfolios table: header, column resize and "Download a copy" test

Stories: 891374 (task 893196) and 890148 (task 892392). QA only. Do not Submit. Do not update TFS.
Date written: 2026-11-20. Environment: QA (`retsupport-qax.unqork.io`, style `ist-ascensus`).

## What Swapnil reported

1. On Review, the Model Portfolios table header looks very different from the Fund Lineup header.
2. There is a vertical bar between header cells. It can be dragged, so column widths change (including Percentage).
3. "Download a copy" gives a PDF whose tables look different from the screen.

Wanted result: every model column shown with tickers, fund names and percentages. The PDF matches the screen. An extra PDF column (for example Morningstar Category) is fine. Nothing odd.

## Step 1. Create the link (CC 23, no models skip)

Use Swagger `https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html`, `POST investments`. Then `GET investments/{id}` and open `data.portalLink`.

`salesProposalId` must be a new unique 12 digits (`yyMMddHHmmss`).

```json
{
  "businessName": "QA 891374 Model Headers 261120121722",
  "salesProposalId": "261120121722",
  "productName": "Ascensus",
  "planType": "401(k)",
  "installationType": "Startup",
  "estimatedAssets": 500000,
  "channel": "Advisor Sold",
  "advisorCompensationModel": "Fee Based",
  "fiduciaryServiceType": "None",
  "fiduciaryServiceProvider": null,
  "managedAccountProvider": "None",
  "advisorFirstName": "Swapnil",
  "advisorLastName": "Patil",
  "advisorEmailAddress": "swapnil.patil@ascensus.com"
}
```

The response has `commandCenterCode` 23. Do not use CC 160 for this test. CC 160 skips models for a Startup.

## Step 2. Walk to Create model portfolios

| # | Screen | Do |
| --- | --- | --- |
| 1 | Landing | Continue. |
| 2 | Investment lineup setup | Choose "Start with a blank fund list". Save and continue. |
| 3 | Fund lineup | Add these six, one at a time, waiting for each to appear: `02261T205`, `02261T304`, `02261T403`, `02508D815`, `02508D823`, `02508D831`. The page should say 6 funds added. Save and continue. |
| 4 | Models question | Yes. Save and continue. |
| 5 | Create model portfolios | See Step 3. |
| 6 | Plan default | Select individual fund. Save and continue. |
| 7 | Plan election | Forfeiture and AFCA. Save and continue. |
| 8 | Save favorite | No. Save and continue. |
| 9 | Review | Do not Submit. |

## Step 3. Fill every model column (7 columns, 6 funds)

CC 23 shows seven models. Scroll the grid right to reach them all. Each column must total 100%.

Order on the Create screen: Conservative, Growth & Income, Moderately-Conservative, Moderate, Moderately-Aggressive, Growth, Aggressive.

Values used (rows top to bottom: 02508D831, 02508D823, 02508D815, 02261T403, 02261T304, 02261T205):

| Model | 831 | 823 | 815 | T403 | T304 | T205 | Total |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Conservative | 30 | 25 | 15 | 10 | 10 | 10 | 100 |
| Growth & Income | 25 | 15 | 10 | 10 | 10 | 30 | 100 |
| Moderately-Conservative | 15 | 10 | 10 | 10 | 30 | 25 | 100 |
| Moderate | 10 | 10 | 10 | 30 | 25 | 15 | 100 |
| Moderately-Aggressive | 10 | 10 | 30 | 25 | 15 | 10 | 100 |
| Growth | 10 | 30 | 25 | 15 | 10 | 10 | 100 |
| Aggressive | 10 | 25 | 15 | 10 | 10 | 30 | 100 |

Each percentage is different in each column, so a wrong value in the PDF shows up.

Note: after typing the last cell, click another cell. Until then the total shows 90%.

Pick Rebalance frequency (Quarterly) and continue.

## Step 4. On Review: what to look at (recording shot list)

Record the screen. Go slow on each item.

1. Review the plan. Expand Fund Lineup. Show headers (Ticker, Fund Name) and style.
2. Expand Model Portfolios. For each of the 7 models, scroll so the model name, header row, all 6 rows and the Percentage column are on screen.
3. Zoom on tickers. Each must show in full, 9 characters, no cut-off.
4. Zoom on Percentage. Must show the full value and a full header word.
5. Hover the header row and the line between header cells. Try dragging. Try dragging Percentage left and right.
6. Compare header look (weight, colour, case, alignment) with Fund Lineup.
7. Check the table fits inside its card. No sideways scroll.
8. Click "Download a copy". Open the PDF. Go to Fund Lineup, then each model table. Compare with the screen: same models, same funds, same percentages, same order.

## Step 5. Expected result

| Check | Expected | Not acceptable |
| --- | --- | --- |
| Header row on Model tables | Visible, with Ticker, Fund Name, Percentage | No header row |
| Header style | Same as Fund Lineup | Different weight, colour or alignment |
| Column bar | Cannot be dragged. Widths fixed | Draggable bar, widths change |
| Ticker | Full ticker | `02261T2(` style cut-off |
| Percentage | Full header and value | `Percenta`, `Percer` |
| Table in card | Fits | Sticks out of the card |
| PDF Model tables | Same header row as the screen | No header row |
| PDF extra column | Allowed (Morningstar Category) | Missing, reordered or wrong columns |
| PDF values | Same models, funds and percentages as the screen | Different |

## Step 6. What I saw (2026-11-20, QA, fresh CC 23 link)

On screen (screenshots 03 and 04):

- The Model Portfolios tables in my session show no header row. The header container is `display: none` in the page (headers exist in the page only for screen readers: Ticker, Fund Name, Percentage).
- Tickers are cut off. Example: `02508D8`, `02261T4(`, `02261T3(`, `02261T2(`.
- Fixed column widths are 81 + 321 + 141 px = 543 px. The grid is 478 px wide in a 1400 px window. Row is 402 px. Percentage is pushed to the edge and is cut off in a narrow window.
- Model names are shown A to Z (Aggressive, Conservative, ...). The Create screen order is Conservative first. This is a difference, not necessarily a bug. Confirm with Matheus.
- Values match what I entered. Example: Aggressive 30, 25, 15, 10, 10, 10.

Swapnil's screenshots (10 and 11) show something different from my session:

- The header row is visible on the Model tables, in a bold dark style that differs from the grey caps of Fund Lineup.
- "Fund Name" header text is centered.
- A vertical bar sits between header cells and drags.
- Tickers and Percentage are cut off.

So the header row appears in his run and is hidden in mine. I do not know why yet. Possible reasons: a newer CSS build, a different style, or his browser width. Ask Matheus which build and style has the header fix before signing off.

PDF (`12-user-download-a-copy.pdf`, page 1 read): the Fund Lineup table has headers. The Model Portfolios tables have no header row. Page 2 not read.

Other things I did not confirm:

- Whether the draggable bar exists in my session (header hidden, resizer 0 px wide).
- Whether the PDF from my new link looks the same as his PDF. I did not click Download a copy on the new link.

## Questions for Matheus / Jodi

1. Which build and style should show the header row on the Model tables (890148 and 891374)?
2. Should the resize bar be turned off on Review tables?
3. Should the Model table use the same header style as Fund Lineup?
4. Should the PDF Model tables have the same header row as the screen?

## Evidence

Folder `evidence\model-table-retest-2026-11-20\`:

- `01-create-model-portfolios-grid-qa.png`
- `03-review-models-no-header-clipped-ticker-qa-narrow.png`
- `04-review-models-no-header-clipped-ticker-qa-1400.png`
- `10-user-screenshot-review-model-portfolios-header-differs.png`
- `11-user-screenshot-review-fund-lineup-and-models-top.png`
- `12-user-download-a-copy.pdf`
- `13-user-screenshot-prod-current-model-tables-with-header.png`
- `05-review-full-page-all-cards-expanded-qa-m1.png`

The portal link is not saved here because it carries a session token. Create a new one with Step 1.

## Update 12:45 PM: code was reverted, Figma pending

- Swapnil says the header change was reverted in QA. That is why my QA session shows no header row. When the change is back, Review should look like screenshot 13 (the Prod look he shared): a header row with a dividing bar, centred Fund Name, clipped ticker and clipped Percentage.
- Screenshot 13 is the Prod look. It still has the clipped ticker, the clipped "Percer" header and the bar. These are the "weird things" to get fixed or confirmed against Figma.
- Figma: not received yet. When it is here, compare header style, spacing, column widths and the PDF against it.
- Evidence rule for this test: keep a short recording and also a full-page screenshot of Review with every card expanded. Full page: `05-review-full-page-all-cards-expanded-qa-m1.png` (969 x 5852). Retake it after the change is back.

## Command Center: what decides the model screen

Source: `IstStudio\App_Data\command-center.json` (314 rows). Column `modelExperience`:

| modelExperience | Rows | What the user sees |
| --- | --- | --- |
| NotAllowed | 174 | No models question. No Model Portfolios card. |
| Custom | 99 | Models question, then the Create model portfolios grid. Review shows one table per model. This is the case for the header test. |
| Fixed | 37 | Models are predefined. Some rows have `modelDefaultType` "Single model as default" or "Vary default model based on age". |
| PickOne | 4 | User picks from predefined models. |

Other columns that pick the row: product, channel, advisor compensation model, fiduciary type and provider, managed account provider, plan type, and in some cases estimated assets and installation type.

Related column `modelDefaultType`: blank, "Single model as default", "Vary default model based on age". It changes the Plan Default screen, not the model tables.

CC 160 and 893804: models are skipped for a Startup at any size and for a Takeover under 1,000,000. Exactly 1,000,000 shows models.

Custom rows with model tables (families):

| CC ids | Product | Fiduciary | Fund list | Plan default |
| --- | --- | --- | --- | --- |
| 23, 24-26 | Ascensus | None | Custom | Custom |
| 27-36 | Ascensus | 3(21) Mesirow, UBS, Wilshire | Custom | Custom |
| 38, 81-84 | Ascensus | 3(38) Cetera, Wilshire | Fixed | Fixed |
| 45-62 | Ascensus, Level Comp | 3(38) Mesirow | PickOne | Custom |
| 63-68 | Ascensus | 3(38) Mesirow | Fixed | Custom |
| 160 | ML | 3(21) Merrill Lynch | Custom | Custom |
| 161-172 | ML | 3(38) Merrill Lynch | PickOne | Fixed |
| 140-143, 295, 296 | Goldman | None | Custom | Custom |
| 240-246, 298 | Vanguard Institutional | various | various | Custom or Fixed |
| 257-268, 301-312 | Vanguard | 3(38) Mesirow | PickOne | Custom |
| 275, 238, 121, 287, 290, 291 | others | various | various | various |

The full list is in `model-command-center-rows.txt` (script `Get-ModelCommandCenterRows.ps1`).

## Scenarios (links created 12:36 PM, QA)

Payloads are in `payloads\M1.json` to `M8.json`. Same fields as Step 1. Only these change: `productName`, `planType`, `installationType`, `estimatedAssets`, `fiduciaryServiceType`, `fiduciaryServiceProvider`, `managedAccountProvider`. `channel` is Advisor Sold and compensation is Fee Based in all of them.

| Key | CC | What it covers | Install | Assets | Product / fiduciary | Walk |
| --- | --- | --- | --- | --- | --- | --- |
| M1 | 23 | Custom models, 7 columns | Startup | 500,000 | Ascensus / None | Full walk, Steps 2-3 |
| M2 | 23 | Same, Transfer | Transfer | 2,000,000 | Ascensus / None | Same, plus Transfer Plan Details on Review |
| M3 | 160 | ML 3(21), models shown under the 893804 rule | Transfer | 2,000,000 | ML / 3(21) Merrill Lynch | Answer Yes to models |
| M4 | 161-172 | ML 3(38), pick-one fund list | Startup | 500,000 | ML / 3(38) Merrill Lynch | Matches 12 rows. Final row depends on the answers |
| M5 | 63-68 | Custom models with a fixed fund list | Startup | 500,000 | Ascensus / 3(38) Mesirow | Matches 6 rows |
| M6 | 41 | Fixed (predefined) models | Startup | 500,000 | Ascensus / 3(38) Creative Planning | Check how Review shows predefined models |
| M7 | 42 | Pick-one model | Startup | 500,000 | Ascensus / 3(38) Focus Partners | Check how Review shows the picked model |
| M8 | 97-98 | Fixed model, single model as default | Startup | 500,000 | Cetera Retire / 3(38) Cetera | Matches 2 rows |

I have only walked M1's type (CC 23) so far. I have not walked M2 to M8, so I do not yet know what Review shows for Fixed and PickOne.

For Prod: the same payloads work on the Prod API once the Prod host is known. Use a new `salesProposalId` each time.

