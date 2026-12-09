# 2026 sprint 111 / 889482-ist-edit-button-from-review-page-is-erroring-out - IST QA release record

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-11-18 |
| Tester | Swapnil Patil |
| Status | Testing complete for reduced scope |
| Overall verdict | **Pass with observations (partial coverage; not a full-matrix sign-off)** |

## 1. Scope

| Id | Type | State | Sprint | Title | Parent | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| [889482](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/889482) | Product Backlog Item | Committed | Sprint 111 | IST - Edit Button (from review page) is erroring out on some experiences - PRODUCTION ISSUE | 873254 Maintenance/ Enhancements | Pending |
| [892383](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/892383) | Task | In Progress | Sprint 111 | Test in QA | 889482 IST - Edit Button (from review page) is erroring out on some experiences - PRODUCTION ISSUE | Pending |

Source of truth for each item is TFS. The raw pull is under `source/<id>/story.md`. Nothing in this folder updates TFS.

## 2. Documents in this release

| Document | What it is |
| --- | --- |
| [story-889482.md](story-889482.md) | Acceptance criteria, gaps, risks, questions |
| [test-plan.md](test-plan.md) | Approach, data, entry and exit criteria for this story |
| [test-cases.md](test-cases.md) | Positive, negative, boundary, resume and regression cases with results |
| [observations.md](observations.md) | What was found beyond pass or fail, and what to do about it |
| [892383-test-in-qa.html](892383-test-in-qa.html) | Rich-text comment. Open it and click Copy comment |
| `source/` | Raw read-only pulls from TFS |
| `evidence/` | Screenshots and captures for this story. Tokens are redacted |

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 6 |
| Fail | 0 |
| Blocked | 1 |
| Not run | 4 |

## 4. Defects and observations

No Edit-route defects were observed in the executed cases. See observations O-1 through O-3 for a data blocker, a custom-model setup issue, and browser-history behavior.

## 5. Test data used

_Record investment ids and proposal ids only. Never write a portal link or token here._

| Purpose | Command Center code | Proposal id | Investment id | First opened on |
| --- | --- | --- | --- | --- |
| Fixed / Custom default / NotAllowed models | 105 | Not retained in handoff | Not retained in handoff | 2026-11-18 |
| Fixed / Custom default / Fixed models | 196 | 261118160442 | 769a5e24-3a9a-44dd-bf4b-3e4f9d88759e | 2026-11-18 |
| Fixed / Fixed target default / PickOne models | 42 | Not retained in handoff | Not retained in handoff | 2026-11-18 |
| PickOne / Custom default / Custom models (malformed response) | 307 | 261118161140 | 3a5c997a-dd35-480d-9379-ea72cfa93645 | 2026-11-18 |
| Fixed / Fixed individual default / PickOne models (incomplete) | 107 | 261118162259 | 1f9e85c2-5ee1-437f-ab34-3eae387d4869 | 2026-11-18 |
| Fixed / Fixed target default / Custom models | 38 | 261118161350 | d0abb2d3-4501-40be-b844-0638ce86a753 | 2026-11-18 |
| Custom / Custom default / NotAllowed models | 241 | 261118161733 | 8c85a75d-8fb0-40e0-99c9-6bfcb34a9f03 | 2026-11-18 |

## 6. Top recommendations

1. No Edit-route defect was observed for the five command-center combinations exercised. The remaining matrix rows and same-link reopen case were not completed, so do not mark the full acceptance matrix signed off.

## 7. Open questions

| # | Question | Who can answer | Status |
| --- | --- | --- | --- |
| 1 | Can the remaining matrix combinations and same-link resume be tested later if full sign-off is required? | QA / data owner | Open; partial coverage remains |
| 2 | Can valid data be provided for CC 307's intended experience? | QA data owner | Open; supplied alternates were PENDING FILE |

## 8. Sign-off checklist

- [ ] Every acceptance criterion maps to at least one test case
- [ ] Every story has a positive case and a negative case, or a written reason why not
- [ ] All results are actual, not assumed. "Not run" is shown as "Not run"
- [ ] No Submit was clicked on Review the plan unless a story required it
- [ ] Evidence is saved and tokens are redacted
- [ ] `892383-test-in-qa.html` is reviewed by the tester before posting
- [ ] You, not the agent, posted the comments and moved the work items

