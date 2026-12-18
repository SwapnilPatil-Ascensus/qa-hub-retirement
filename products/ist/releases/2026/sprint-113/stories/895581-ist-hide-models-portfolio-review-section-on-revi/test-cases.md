# Test cases - 2026 sprint 112 / 895581-ist-hide-models-portfolio-review-section-on-revi

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`. Do not write Pass for a case that was not executed.

Case id format: `TC-<story id>-<nnn>`. Type: `Positive`, `Negative`, `Boundary`, `Resume`, `Regression`, `Data`.

## Summary

| Id | Story | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| | | | | | Not run |

## Cases

### TC-0000-001 - Title

| | |
| --- | --- |
| Story / AC | 0000 / AC1 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |
| Link | Fresh link, first open |

**Preconditions**
- 

**Steps**
1. 

**Expected**
- 

**Actual**
- _Fill when run._

**Result:** Not run
**Evidence:** `evidence/0000-001-...png`
**Notes:**

---

## Coverage check

| Acceptance criterion | Cases |
| --- | --- |
| AC1 | TC-0000-001 |

## Negative-case prompts

Use these to avoid writing only happy paths:

- Required value left empty. Invalid value. Value that was valid and then removed (888041).
- Save and continue with the minimum number of funds, one less than the minimum, and a large list.
- Go back, change an earlier answer, then come forward. Does a later screen keep a stale value?
- Leave and re-open the same link. Is every answer still there?
- Same action on first open and on second open.
- Browser Back and Refresh in the middle of a step.
- A Command Center row where the experience is Fixed, PickOne, or NotAllowed, not just Custom.
- A fund with no ticker, a long name, a special character, or a deleted or closed fund.

