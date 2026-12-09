# 890089 - QA Testing

| | |
| --- | --- |
| Type / State | Task / In Progress |
| Sprint | Sprint 110 |
| TFS | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/890089 |
| Parent | 888043 - IST Favorites - only displaying "part" of the fund lineup on the "how would you like to use saved favorite" page |
| Raw source | `source/890089/story.md` |

## 1. What the story asks for

This is the QA task under 888043. It has no description and no acceptance criteria of its own. The work is to test the parent story in QA and leave a comment Swapnil can paste. The task is assigned to Swapnil Patil and is In Progress.

## 2. Acceptance criteria

| # | Criterion | Testable? | Where it came from |
| --- | --- | --- | --- |
| AC1 | The parent story's AC1 through AC4 pass or fail in QA. | Yes | Parent 888043. This task adds no criteria. |

Use the criteria table in [888043](888043-ist-favorites-only-displaying-part-of-the-fund-lin.md). Do not invent a second set for the task.

## 3. IST screens and rules touched

Same screens as 888043. The result is posted, by Swapnil, on this task.

## 4. Data and API

Same investment data as the parent. Record proposal ids and investment ids in the release README. Do not put a portal token in the task comment.

## 5. Assumptions

- Assumed: "QA Testing" means execute the parent story in QA and report. It does not mean a separate charter.
- Assumed: the comment belongs on 890089. A shorter copy can also go on 888043 if the team wants the story updated. Nothing is posted from this repo.

## 6. Gaps, ambiguities and questions

| # | Gap | Proposed answer | Ask |
| --- | --- | --- | --- |
| Q1 | The task is empty. | Test 888043 and paste the 890089 block. | Swapnil, only if the task was meant to cover a different story. |

## 7. Risks

| Risk | Likelihood | Impact |
| --- | --- | --- |
| Signing the task off while a case is Not run | Medium | The comment must match the case results. "Ready to close" is not written over a Not run or a Fail. |

## 8. Test approach for this story

- Positive: covered by the parent cases.
- Negative: covered by TC-888043-003.
- Boundary: covered by TC-888043-004, 005, and 006.
- Resume and first-open versus second-open: covered by TC-888043-009.
- Regression: covered by TC-888043-010 and TC-888043-011.

## 9. Traceability

| AC | Cases |
| --- | --- |
| Parent AC1–AC4 | TC-888043-001 through TC-888043-012 |

## 10. Child tasks

(none)
