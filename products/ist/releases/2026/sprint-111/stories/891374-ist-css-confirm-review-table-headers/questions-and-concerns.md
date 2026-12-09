# 891374 and 890148: questions and concerns

For the team to answer. Swapnil raises them. Nothing is posted from here.

| # | Type | Screen | What was seen | Expected or unclear | Evidence | Ask whom | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Concern | Review, Model Portfolios | Swapnil's screenshots (Prod and earlier QA) show a header row with a dragging bar between header cells. Percentage can be moved and column sizes change. | Header row should look like the Fund Lineup header. The bar should not drag. | `evidence/model-table-retest-2026-11-20/10-...png`, `13-...png` | Matheus, Jodi | Open |
| 2 | Defect | Review, Model Portfolios | Tickers cut off (`02261T2(`). Percentage header cut off (`Percer`). | Full ticker and full header. | 10, 11, 13 | Matheus | Open |
| 3 | Defect | Download a copy PDF | Model tables have no header row in the PDF. Fund Lineup table has one. | Same header row as on screen. Extra column like Morningstar Category is fine. | `12-user-download-a-copy.pdf` | Matheus | Open |
| 4 | Question | Review, Model Portfolios | Models listed A to Z on Review (Aggressive first). Create screen starts with Conservative. | Same order, or A to Z by design? | 03, 04 | Matheus, designer | Open |
| 5 | Question | QA build | In QA on 2026-11-20 12:20 PM the header row is hidden by CSS (display none). Swapnil says the code was reverted. | Which build and style carries the header fix? When will it be back in QA? | 03, 04 | Matheus | Open |
| 6 | Concern | Figma | Erik Youdal does not see the header change in Figma either. | Figma should show the intended header and the PDF look. | none | Erik, designer | Open |
| 7 | Question | Fixed and PickOne model flows | Not walked. | How do Review and the PDF show predefined models? | none | n/a | Not run |

## Design (Figma) concerns

- The local Figma copy is partial (one page of 42). Frame images for the Custom, Fixed and Pick One flows still have to be exported (`Docs/figma/MANIFEST.md`).

## Build or environment concerns

- The 2026-11-20 QA session had the header hidden, so the dragging bar and the exact header style could not be tested by me. Only Swapnil's screenshots show them.
