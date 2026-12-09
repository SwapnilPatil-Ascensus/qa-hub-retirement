# 2026 sprint 111 / 890148-ist-css-column-headers-not-showing-for-hybrid-qd - IST QA release record

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-11-18 |
| Tester | Swapnil Patil |
| Status | Testing complete; Ticker applicability clarification open |
| Overall verdict | **Pass for header visibility on the reviewed screen; confirm whether Ticker applies to this plan** |

## 1. Scope

| Id | Type | State | Sprint | Title | Parent | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| [890148](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/890148) | Product Backlog Item | Committed | Sprint 111 | IST (CSS) - Column Headers not showing for Hybrid QDIA Target Series on Review Screen | 873254 Maintenance/ Enhancements | Pending |
| [892392](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/892392) | Task | In Progress | Sprint 111 | Test in QA | 890148 IST (CSS) - Column Headers not showing for Hybrid QDIA Target Series on Review Screen | Pending |

Source of truth for each item is TFS. The raw pull is under `source/<id>/story.md`. Nothing in this folder updates TFS.

## 2. Documents in this release

| Document | What it is |
| --- | --- |
| [story-890148.md](story-890148.md) | Acceptance criteria, gaps, risks, questions |
| [test-plan.md](test-plan.md) | Approach, data, entry and exit criteria for this story |
| [test-cases.md](test-cases.md) | Positive, negative, boundary, resume and regression cases with results |
| [observations.md](observations.md) | What was found beyond pass or fail, and what to do about it |
| [892392-test-in-qa.html](892392-test-in-qa.html) | Rich-text comment. Open it and click Copy comment |
| [890148-qa-note-for-eric.docx](890148-qa-note-for-eric.docx) | Concise sharing note with the expanded Review screenshot |
| `source/` | Raw read-only pulls from TFS |
| `evidence/` | Screenshots and captures for this story. Tokens are redacted |

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 1 |
| Fail | 0 |
| Blocked | 0 |
| Not run | 1 |

## 4. Defects and observations

On the expanded Review screen, the Plan Default target-date table's visible headers were legible: Target date default funds, Start year, and End year. Values appeared beneath the year columns. Ticker was not shown; this is a question about whether that column applies to the selected plan, not a confirmed header-visibility defect. Fund Lineup and Model Portfolios headers were also visible. The exact Hybrid QDIA configuration was not exercised.

## 5. Test data used

_Record investment ids and proposal ids only. Never write a portal link or token here._

| Purpose | Command Center code | Proposal id | Investment id | First opened on |
| --- | --- | --- | --- | --- |
| Existing target-date Review header check | 42 | 261118155318 | 307a760c-9ad7-4346-9a8b-1ade037dcb96 | 2026-11-18 |

## 6. Top recommendations

1. Ask Eric whether Ticker is expected for this plan. If it is, investigate the missing column; if not, no issue remains in the header-visibility behavior checked. No new link was created for this run.

## 7. Open questions

| # | Question | Who can answer | Status |
| --- | --- | --- | --- |
| 1 | Is Ticker expected for the Plan Default table on this plan? | Eric / product | Open |
| 2 | Can the exact Hybrid QDIA configuration be checked when a matching existing QA setup is available? | QA / data owner | Not run |

## 8. Sign-off checklist

- [ ] Every acceptance criterion maps to at least one test case
- [ ] Every story has a positive case and a negative case, or a written reason why not
- [ ] All results are actual, not assumed. "Not run" is shown as "Not run"
- [ ] No Submit was clicked on Review the plan unless a story required it
- [ ] Evidence is saved and tokens are redacted
- [ ] `892392-test-in-qa.html` is reviewed by the tester before posting
- [ ] You, not the agent, posted the comments and moved the work items


## Model table header and PDF retest 2026-11-20
Steps, shot list and findings are in ..\891374-ist-css-confirm-review-table-headers\MODEL-TABLE-HEADERS-TEST.md (covers 890148 and 891374).
