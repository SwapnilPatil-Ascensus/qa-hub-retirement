# Test cases - 2026 sprint 111 / 890148-ist-css-column-headers-not-showing-for-hybrid-qd

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`. Do not write Pass for a case that was not executed.

Case id format: `TC-<story id>-<nnn>`. Type: `Positive`, `Negative`, `Boundary`, `Resume`, `Regression`, `Data`.

## Summary

| Id | Story | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| TC-890148-001 | 890148 | Positive | Hybrid QDIA Review table headers (CC 189) | Critical | Not run |
| TC-890148-002 | 890148 | Regression | Review table header visibility on existing QA link | High | Pass |

## Cases

### TC-890148-001 - Hybrid QDIA Review table headers (CC 189)

| | |
| --- | --- |
| Story / AC | 890148 / AC1, AC2 |
| Type | Positive |
| Priority | Critical |
| Command Center row | 189 |
| Link | Existing link only; first/second open is not the criterion |

**Preconditions**
- Use an existing saved QA link for CC 189 if one is available; otherwise leave this case Not run and do not create a replacement.

**Steps**
1. Open the existing CC 189 QA link; do not create a new link.
2. Expand Plan Default on Review and inspect the target-date table.
3. Verify the four headers and that values align under their respective columns.
4. Stop without clicking Submit.

**Expected**
- The table shows Target date default funds, Ticker, Start year, and End year; the row values align beneath them.

**Actual**
- No CC 189 link was present in the saved prior-run list. This exact Hybrid QDIA case was not exercised; no other command-center row was substituted.

**Result:** Not run
**Evidence:** None; no matching existing link.
**Notes:** Per the user's instruction, no new investment or link was created.

---

### TC-890148-002 - Review table header visibility on existing QA link

| | |
| --- | --- |
| Story / AC | 890148 / AC3 |
| Type | Regression |
| Priority | High |
| Command Center row | 42 |
| Link | Reuse saved link from prior QA run; second open |

**Preconditions**
- The prior CC 42 QA link is available. It is not submitted.

**Steps**
1. Reopen the existing CC 42 link and use the previously selected choices to reach Review.
2. Expand Fund Lineup, Model Portfolios, and Plan Default; inspect every visible table at an expanded browser width.
3. Confirm displayed headers are legible and values align beneath the displayed columns.
4. Do not change selection values or click Submit.

**Expected**
- Review tables display their applicable headers legibly with values aligned beneath them. Confirm separately whether Ticker applies to this plan.

**Actual**
- Fund Lineup showed Ticker and Fund Name headers. Model Portfolios showed Ticker, Fund Name, and Percentage headers. At an expanded browser width, Plan Default showed Target date default funds, Start year, and End year clearly, with values beneath the year columns. Ticker was not shown; its applicability was not established by this test. A narrower capture made the headings look crowded, but they were legible at expanded width.

**Result:** Pass
**Evidence:** `evidence/890148-003-review-wide.png`
**Notes:** Ticker applicability remains a product question. The exact Hybrid QDIA configuration was not exercised. Submit was not clicked.

---

## Coverage check

| Acceptance criterion | Cases |
| --- | --- |
| AC1 | TC-890148-001 |
| AC2 | TC-890148-001 |
| AC3 | TC-890148-002 |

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

