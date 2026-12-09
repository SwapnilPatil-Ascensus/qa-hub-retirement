# 2026 sprint 112 / 901542-bug-ist-production-issue-99-99999999 - IST QA release record

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-12-07 |
| Tester | Swapnil Patil |
| Status | Ready for sign-off |
| Overall verdict | Pass with observations. Rounding and the 901663 horizontal scroll both pass in QA. |

## 1. Scope

| Id | Type | State | Sprint | Title | Parent | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| [901542](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901542) | Product Backlog Item | Committed | Sprint 112 | BUG: IST PRODUCTION ISSUE 99.99999999% |  | Pass with observations |
| [901613](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901613) | Task | Done | Sprint 112 | Analysis on the code changes | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pending |
| [901614](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901614) | Task | Done | Sprint 112 | Fixing the issue | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pending |
| [901615](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901615) | Task | Done | Sprint 112 | Dev Testing | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pending |
| [901616](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901616) | Task | Done | Sprint 112 | QA Promotion | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pending |
| [901617](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901617) | Task | In Progress | Sprint 112 | QA Testing 99,99999999% | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pass with observations |
| [901663](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901663) | Task | In Progress | Sprint 112 | Horizontal Scroll Issue - Dev | 901542 BUG: IST PRODUCTION ISSUE 99.99999999% | Pass on the 2026-12-07 QA retest |

Source of truth for each item is TFS. The raw pull is under `source/<id>/story.md`. Nothing in this folder updates TFS.

## 2. Documents in this release

| Document | What it is |
| --- | --- |
| [story-901542.md](story-901542.md) | Acceptance criteria, gaps, risks, questions |
| [test-plan.md](test-plan.md) | Approach, data, entry and exit criteria for this story |
| [test-cases.md](test-cases.md) | Positive, negative, boundary, resume and regression cases with results |
| [observations.md](observations.md) | What was found beyond pass or fail, and what to do about it |
| [00-links-and-criteria.md](00-links-and-criteria.md) | Scenarios, command center rows and criteria, payload files, Swagger, ids. No token |
| [questions-and-concerns.md](questions-and-concerns.md) | Questions and concerns for the team, kept apart from pass/fail |
| [regression-checklist.md](regression-checklist.md) | Screens checked against the baseline and Figma |
| [figma-comparison.md](figma-comparison.md) | Design versus build, headers, columns, PDF |
| [evidence-index.md](evidence-index.md) | Which screenshot proves what |
| [logrocket.md](logrocket.md) | LogRocket sessions for the walk |
| story-report.html | Built by scripts\Build-StoryHtml.ps1. Tabs, screenshots, payloads |
| [901613-analysis-on-the-code-changes.html](901613-analysis-on-the-code-changes.html) | Rich-text comment. Open it and click Copy comment |
| `source/` | Raw read-only pulls from TFS |
| `evidence/` | Screenshots and captures for this story. Tokens are redacted |

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 8 |
| Fail | 0 |
| Blocked | 0 |
| Not run | 0 |

Cases: TC-901542-001 and TC-901542-002 passed on the Mercer Fixed grid. TC-901542-003 (horizontal scroll, task 901663) passed on spare 2 after the module was in QA. TC-901542-004 through TC-901542-008 passed on the custom grid (99.19, 98.19, 99.99 stay red; a true 100 and the 0.1+0.2 float show green 100%; continue is blocked; Back does not bring back 99.999).

## 4. Defects and observations

- Rounding defect from production is not reproduced in QA. Growth shows green 100%.
- Near-100 custom totals stay themselves: red 99.19%, red 98.19%, red 99.99%. They are not shown as 100%, and Save and continue is blocked.
- 0.1 + 0.2 + 99.7 shows green 100%.
- OBS-1: Scroll retest passes. The scrollbar brings the full AGGRESSIVE header into view, lined up with the cells. A loading dialog can stay on top of that grid after the data is already visible.
- OBS-2: Review shows a minimum-investment warning. Out of scope. Submit was not clicked.
- OBS-3: The custom editor stores two decimal places. 33.33333333 becomes 33.33.
- OBS-4: Back from the custom grid, then forward, clears unsaved percentages to 0%. No 99.999.

## 5. Test data used

| Purpose | Command Center code | Proposal id | Investment id | First opened on |
| --- | --- | --- | --- | --- |
| Mercer Fixed models, submitted | 288 | 261207084105 | 8215e1a0-fd1c-41d5-ba3d-644ccdd10928 | 2026-12-07 |
| Mercer spare 1, opened, empty fund grid | 288 | 261207093707 | 8c2e0f36-0b91-4f7e-ab25-52214f38db9c | 2026-12-07 |
| Mercer spare 2, scroll retest, not submitted | 288 | 261207093718 | 861abe32-78a9-45f6-8467-97fd2649b1ca | 2026-12-07 |
| Mercer spare 3, not opened | 288 | 261207093720 | cc678a9b-d9bd-4064-bcb5-6b33b404224c | 2026-12-07 |
| Custom near-100 negatives | 23 | 261207090148 | 1c5cde05-d69d-4bae-984e-7195f3deda5e | 2026-12-07 |

The first Mercer link was submitted in the app, so it will not open again. Spare 2 is the scroll retest (not submitted). Spare 1 was opened and the fund lineup stayed empty, so it was not used for the result. Spare 3 has not been opened. The custom link is command center 23 so percentages can be typed.

## 6. Top recommendations

1. Paste `901617-qa-testing-99-99999999.html` on task 901617. Rounding and the scroll retest can be signed off.
2. The loading dialog that stays up after the model grid has drawn is worth a look. It blocked Back and Save and continue on the retest.

## 7. Open questions

| # | Question | Who can answer | Status |
| --- | --- | --- | --- |
| 1 | The scroll retest passes. The leftover question is the loading dialog that stays on the model grid after the cells are drawn. | Matheus Pimentel | Open |
| 2 | Acceptance criteria on 901542 are empty. QA used the discussion: the displayed total is 100%. | Paul Peca / Himanshu Mishra | Open only if the team wants a written AC |

## 8. Sign-off checklist

- [ ] Every acceptance criterion maps to at least one test case
- [ ] Every story has a positive case and a negative case, or a written reason why not
- [ ] All results are actual, not assumed. "Not run" is shown as "Not run"
- [ ] No Submit was clicked on Review the plan unless a story required it
- [ ] Evidence is saved and tokens are redacted
- [ ] `901617-qa-testing-99-99999999.html` is reviewed by the tester before posting
- [ ] You, not the agent, posted the comments and moved the work items


