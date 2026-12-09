# IST (CSS) - Confirm all Review tables have headers

| | |
| --- | --- |
| Story | [891374](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/891374) |
| QA task | [893196 - QA Review](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/893196) |
| Environment | QA evidence review only |
| Status | Evidence reviewed; no independent retest performed |
| Conclusion | **Post-fix screenshots indicate the requested headers are visible. Ready for QA comment review.** |
| TFS task state when reviewed | In Progress; not changed |

## Scope and source

Reviewed the story description, its empty Acceptance Criteria field, all three discussion comments, and all seven attached images. The description identifies Fund Lineup tables on Favorite Selection, Favorite Update, and IST Review screens, plus target-date tables on Favorite Selection and Favorite Update. It notes that the target-date headers on IST Review had already been fixed.

Matheus's comments say the required data was added for the front end, and explain that the Fund Lineup grid already had header cells but no heading text. The suggested fix was to provide labels such as Ticker and Fund Name; CSS alone could not add those labels.

## Evidence review

| Screen / state | Headers shown in the work-item image | Assessment |
| --- | --- | --- |
| Use Favorite - Fund Lineup | Ticker, Fund Name | Visible |
| Replace Favorite - Fund Lineup | Ticker, Fund Name | Visible |
| Review Favorite - Fund Lineup | Ticker, Fund Name | Visible |
| Save Favorite - Fund Lineup | Ticker, Fund Name | Visible |
| Save Favorite - Plan Default target-date table | Target date default funds, Start year, End year | Visible |
| Use Favorite - Plan Default target-date table | Target date default funds, Start year, End year | Visible |

`evidence/891374-006-pre-fix-empty-header-cells.png` is historical pre-fix developer evidence, not a current failure. The later screenshots are the post-fix evidence.

## Evidence files

- [Use Favorite - Fund Lineup](evidence/891374-001-use-favorite-fund-lineup.png)
- [Replace Favorite - Fund Lineup](evidence/891374-002-replace-favorite-fund-lineup.png)
- [Review Favorite - Fund Lineup capture](evidence/891374-003-review-favorite-fund-lineup.png); [clean crop for the DOCX](evidence/891374-003-review-favorite-fund-lineup-crop.png)
- [Save Favorite - Fund Lineup](evidence/891374-004-save-favorite-fund-lineup.png)
- [Save Favorite - Plan Default](evidence/891374-005-save-favorite-plan-default.png)
- [Historical pre-fix empty header cells](evidence/891374-006-pre-fix-empty-header-cells.png)
- [Use Favorite - Plan Default](evidence/891374-007-use-favorite-plan-default.png)

## Conclusion and limitation

The supplied post-fix screenshots show the requested Fund Lineup headers on all four relevant screens and show the applicable target-date headers. The evidence supports that the issue is resolved.

This is a review of existing work-item evidence, not a fresh QA run. No investment was created, no Submit action was taken, and no TFS fields or comments were changed. The QA task can be closed after the tester reviews and posts the prepared comment.

## Files

- [893196-qa-review.html](893196-qa-review.html) - copy-ready comment draft; not posted
- [891374-qa-summary.docx](891374-qa-summary.docx) - concise sharing note with Review Favorite evidence
- `evidence/` - copies of the discussion screenshots, including the historical pre-fix image
