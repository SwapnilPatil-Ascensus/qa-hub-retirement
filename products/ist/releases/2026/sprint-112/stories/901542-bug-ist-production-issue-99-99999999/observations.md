# Observations — 901542

Walk date 2026-12-07. First open. Submit was not clicked.

## OBS-1 — Scroll retest passes, and a loading dialog can stay up

Retest on 2026-12-07, spare 2, proposal 261207093718, after IST Model Portfolios : Required Fixed was in QA. Growth is still 4.8, 38.4, 20, 6.4, 9.6, 20.8 and the total is green 100%. No 99.999.

The horizontal scrollbar moves the header and the cells together. At the end of the bar the AGGRESSIVE header is fully inside the grid and lines up with the Aggressive cells. On this window the bar range was 246 px.

A dialog reading "Data is loading, please wait." stayed on top of that grid after the 100% cells were already visible. Back and Save and continue could not be clicked until the dialog was closed. Spare 1 (proposal 261207093707) opened with an empty fund lineup (Page 1 of 0), so the signed result is spare 2.

## OBS-2 — Minimum investment warning on Review

Review shows: one or more funds in the lineup require a minimum investment, and to submit the advisor should contact the installation coordinator. This plan was not submitted. The warning is not part of 901542.

## OBS-3 — The custom editor keeps two decimal places

On command center 23, typing `33.33333333` and leaving the cell stores `33.33%`. Three of those cells total red `99.99%`, not `100%`. A near-miss cannot be forced into 100% by adding extra digits.

## OBS-4 — Back from the custom grid clears unsaved percentages

Save and continue was blocked because columns were short of 100%. Back to the Yes/No question, then forward, reopened the grid at `0%`. The long float did not come back. Mercer Fixed totals survived their own Back path and stayed `100%`.

## What did not come back

- The production total `99.999999999999` was not on the Mercer model grid, on Review, on the custom grid, or after Back.
- 99.19, 98.19, and 99.99 stayed red. They were not shown as 100%.
- 0.1 + 0.2 + 99.7, the same kind of float as the production bug, showed green `100%`.
- The production look of percentages run together in one highlight (`1.2% 4.8%6% 2.4% 3.6%`) was not seen. Each percent is in its own cell.
