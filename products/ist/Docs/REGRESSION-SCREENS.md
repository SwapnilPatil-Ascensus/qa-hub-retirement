# Regression screens (the baseline list)

**Start with `IST-REGRESSION-STRATEGY.md`** (levels, shapes, time) and `REGRESSION-NAV-MATRIX.md` (Back, change, Forward). This file is the per-screen list. The terms are in `IST-GLOSSARY.md`. The pictures are in `guides\IST-BUSINESS-GUIDE.html`. The Figma frames are in `figma\FRAME-INDEX.md`.

IST has a small number of screens. For every story, walk the ones the change can touch and compare each to the baseline image and to Figma. This file is the list. Fill the baseline columns once and keep them current.

Route names come from the page address (`#/workflow/ist/<route>`) and the progress list seen on 2026-11-20 walks. Which screens appear depends on the command center row.

| # | Screen | Route (seen) | Appears when | Baseline image (QA) | Figma frame | Check |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Landing | `landingpage` | Always | TODO | TODO | Text, buttons |
| 2 | Investment lineup setup | `investmentlineupsetup` | CC 23 and other Custom fund lists | TODO | TODO | Start with a blank fund list |
| 3 | Fund lineup (open architecture) | `istfundlineupopenarc` | Custom or pick-one fund list | `Docs\walks\` and story evidence | TODO | Table headers, add fund, ticker/fund name |
| 4 | Models question | `istmodelportfolioscustom` | modelExperience Custom | TODO | TODO | Yes/No |
| 5 | Create model portfolios | `istmodelportfolioscustomopenarc` | Answer Yes | `891374 evidence\...\01-create-model-portfolios-grid-qa.png` | inside Custom | Grid headers, 100% totals, scroll to all models |
| 6 | Plan default | `istplandefaultcustomopenarc` | Custom plan default | TODO | Pre-Selected Target Dates - Plan Defaults | Options: target date, model portfolio, individual fund |
| 7 | Plan default (target date) | `istplandefaultcustomtargetdate` | Target date chosen | TODO | TODO | Trigger age, series |
| 8 | Plan election FFR | `istplanelectionffrcustom` | planElectionExperienceFFR Custom | TODO | TODO | Forfeiture and AFCA |
| 9 | Save favorite | `istsavefavorite` | Always on Custom flows | TODO | TODO | No / Save |
| 10 | Review the plan | `istreview` | Always | `891374 evidence\...\05-review-full-page-all-cards-expanded-qa-m1.png` | TODO | Every card: Fund Lineup, Model Portfolios, Plan Default, Designated Investment Account(s), Transfer Plan Details; Download a copy |
| 11 | Download a copy (PDF) | button on Review | Always | `891374 evidence\...\12-user-download-a-copy.pdf` | n/a | Matches the screen. See `EVIDENCE-HOW-TO.md` |
| 12 | Submission | `istsubmission` | Only if told to finish | Not walked | TODO | Never in QA walks unless told |
| 13 | Favorites screens | Use / Replace / Review / Save Favorite | Favorites flow | `890148` and `891374` evidence | TODO | Headers (stories 888043, 890148, 891374) |
| 14 | Transfer Plan Details | on Review, Transfer only | installationType Transfer | TODO | TODO | Non-liquid assets, transfer method |

## What to check on every screen (the regression pass)

- It loads. No error, no blank, no spinner that never ends.
- Header text and style match the baseline and Figma.
- Tables: header row visible, columns not clipped, no draggable resize bar, no sideways scroll, no overflow outside the card.
- Buttons: Back, Save and continue, Edit, Download a copy work.
- Edit from Review returns to the right screen and comes back to Review.
- Totals and values you entered are shown unchanged on Review and in the PDF.
- Widths: 1400 px and a narrow window (about 970 px).
- Back and forward: go Back, change an earlier answer (model set, fund, default), Save and continue to Review. Tables must still show tickers, percentages and model names (not empty, not "None", no "not configured as editable"). Found on PickOne CC 42 on 2026-11-20.
- Combinations: for any Review story walk the shapes in `Docs\scenarios\combos\REVIEW-COMBOS.md` (P1 first). One plan is not enough.

## Baseline capture plan (Saturday)

1. Make fresh links for M1, M2, M3 and M6 (`scripts\New-ScenarioLinks.ps1`).
2. Walk each to Review. Full-page screenshot of every screen (`EVIDENCE-HOW-TO.md`). Save in `Docs\baseline\<date>\<screen>-<scenario>.png`.
3. Export the matching Figma frames to `Docs\figma\frames\` and list them in `Docs\figma\MANIFEST.md`.
4. Fill the Baseline image and Figma frame columns above.
5. Note the build and the date. Whenever a story changes a screen, update the baseline after sign-off.
