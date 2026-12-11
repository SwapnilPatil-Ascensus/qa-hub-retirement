# Observations — 904337

## O-1 — Toolbar overlap at 768 px

At 768 px wide, **39 funds added** overlaps **Upload new file**. Column headers still align with the values. At 980 px and 1100 px the labels stay separate. This is outside the header-alignment acceptance criteria.

Evidence: `evidence/904337-C5-toolbar-768-overlap.png`, `evidence/904337-C6-toolbar-980.png`, `evidence/904337-C4-toolbar-1100.png`.

## O-2 — Back before save clears the unsaved lineup

Back from Build a fund lineup before Save and continue, then Start with a blank fund list, returns **0 funds**. Uploading the template again restores 40 funds, and wrapping plus alignment still hold.

Evidence: `evidence/904337-C10-return-after-back-0-funds.png`, `evidence/904337-C11-reupload-after-back.png`.

## O-3 — Minimum investment dialog

Save and continue opens **Action required for fund minimum investment** because WWIAX has a $1000.00 minimum. Returning to the lineup keeps the 40 funds aligned. Submit was not clicked.

Evidence: `evidence/904337-C12-min-invest-dialog.png`.
