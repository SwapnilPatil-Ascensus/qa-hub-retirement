# 2026 sprint 112 / 902978 — Create model two decimal place limit

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-12-08 |
| Last tested | 2026-12-11 |
| Tester | Swapnil Patil |
| Status | Retested after the fix |
| Overall verdict | Pass with observations |
| TFS | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902978 |
| QA task | 903437 |

## Documents

| Document | What it is |
| --- | --- |
| [902978-Two-Decimal-Percent-QA-Report.html](902978-Two-Decimal-Percent-QA-Report.html) | HTML report |
| [902978-Two-Decimal-Percent-QA-Report.docx](902978-Two-Decimal-Percent-QA-Report.docx) | Word report |
| [test-cases.md](test-cases.md) | TC-902978-001 … 005 |
| [observations.md](observations.md) | Lineup and paste notes |
| [903437-tfs-comment.html](903437-tfs-comment.html) | Paste-ready comment. Not posted. |
| `evidence/` | Retest screenshots. No token. |

## Results

| Result | Count |
| --- | --- |
| Pass | 4 |
| Pass with observation | 1 |
| Fail | 0 |

Typing stops at two decimals. 20, 20.1, and 20.12 are accepted. Totals use the two-decimal values, and continue still requires 100%. Mercer Fixed Growth still displays green 100%.
