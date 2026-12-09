# Retest after the header fix, 2026-11-20 about 2:15 PM (QA)

Stories: 891374 (task 893196) and 890148 (task 892392). Also a quick check of 893804 (ML skip models). Nothing submitted. No TFS update. Quick pass, one round.

Evidence: `evidence\retest-after-fix-2026-11-20\` (files 01, 03, 04, 05, 06, 07).

## 891374: model tables on Review (CC 23, link M1, proposal 261120141331)

Walked the full flow: 6 funds, 7 model columns filled (every column totals 100%), Quarterly, Review.

| Check | Result |
| --- | --- |
| Header row on all 7 model tables | Pass. Visible: Ticker, Fund Name, Percentage (was hidden this morning) |
| Resize bar | Pass. Resize handle is 0 px and display none. Not dragged by hand |
| Percentage column visible | Pass at 969 and 1400 px |
| Values vs what was entered | Pass for all 7 models, same order, same percentages |
| Header style vs Fund Lineup | Close. Same light grey, regular weight. Fund Lineup centres "Fund Name". Model tables left align it |
| Ticker | Not clipped now. It wraps onto two lines (`02508D` / `831`). Fund Lineup wraps the same way. Confirm with Matheus that wrapping is acceptable |
| Narrow window (about 970 px) | Fund Lineup on the ML plan wraps a 5-letter ticker into three lines (`VB` / `TL` / `X`). Looks odd. Ask |
| Model names order on Review | A to Z (Aggressive first). Create screen starts with Conservative. Unchanged question |

## Download a copy (PDF), file 07

| Check | Result |
| --- | --- |
| Fund Lineup table | Header row present (Ticker, Fund Name, Morningstar Category) |
| Model Portfolio tables | **No header row.** The screen has one, the PDF does not. Percentage column has no label |
| Values | Same funds and percentages. Page 1 checked in the browser. Pages 2 to 4 not read |

This is the item to raise: the screen and the PDF do not match for the model tables.

## 890148: Hybrid QDIA (CC 189, link H189, proposal 261120142426)

| Check | Result |
| --- | --- |
| Review > Plan Default, Hybrid QDIA table headers | Present: Target date default funds, Start year, End year |
| Ticker header | **Not shown.** The story text lists Ticker, Start year and End year. Review has no Ticker column. Ask Erik or Matheus if Ticker is expected on Review |
| Earlier screen (Plan Default: Fixed: Hybrid QDIA) | Has Ticker, Start year, End year columns, with the right edge cut off in a narrow window |
| Other Review tables | Fund Lineup and Designated Investment Account(s) kept their headers |

## 893804: ML skip models (CC 160)

| Case | Result |
| --- | --- |
| S1 Startup 500,000 | Pass. Models question skipped. Review Model Portfolios shows "No" and Complete with no Edit |
| S4 Transfer 2,000,000 | Models question shown (pass). I stopped before the model grid and Review, so Edit on Review was not checked in this run. It was checked on 2026-11-19 and 2026-11-20 earlier |

## Not done

- No model table on an ML plan (S4 grid not filled, interrupted).
- PDF pages 2 to 4 not read. PDF for CC 189 and ML not downloaded.
- Favorites screen header (the item Matheus noticed in 890148) not checked.
- M2 to M8 not walked. Prod not checked. Figma comparison not done.
- Hand drag test of the resize bar not done (checked by CSS only).
- LogRocket session not looked up.
