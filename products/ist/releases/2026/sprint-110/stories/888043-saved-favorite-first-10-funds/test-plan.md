# Test plan - 888043 saved favorite first 10 funds

Environment: **QA only**. Application under test: IST (Investment Selection Tool, Unqork) reached through a link from the QA onboarding API. See `Docs/MASTER-TEST-PLAN.md` for the standing plan. This file is the release-specific slice of it.

## 1. Objective

Decide whether story 888043 is fixed in QA: the saved-favorite page shows the first 10 lineup funds on the initial load, the range label is complete, and the next page shows the rest. The decision is recorded for task 890089. Swapnil pastes the comment.

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| 888043 | First load of Fund Lineup on "How would you like to use this saved favorite?" shows 10 funds, not 5. The label is `1 - 10 of N`, not `1 - of N`. Page 2 shows the remainder. |
| 888043 | A favorite created in this session, with a known fund count, is what the page displays. |
| 888043 | Next screen after the lineup and after the favorite page. Add, remove, a 3-fund favorite, a 10-fund favorite, an 11-fund favorite, and two favorites side by side. |
| 890089 | The QA task. No extra behavior. The comment reports the parent results. |

### Out of scope

- Submit on Review the plan. These investments stay unfinished.
- `writefundstoark`, `senddocumentstocliff`, disable, and reset.
- Story 888041 (a removed lineup fund still selected in a target-date band). If that error appears, record the open and switch favorites. Do not turn this release into that story.
- DEV, UAT, PRO, and any command center row other than 23, unless the first walk proves row 23 does not render this page.
- A maximum lineup size. The story does not state one.
- Model, plan-default, and designated-account pagers, except as an observation if they are visible.

## 3. Approach

| Type | Why it applies here | Where it is covered |
| --- | --- | --- |
| Positive (happy path) | The fix is "10 on first paint" plus a working second page. | TC-888043-001, 002, 007, 008 |
| Negative (invalid input, blocked save, error messages) | The old failure is a first paint of 5 that becomes 10 only after a click. | TC-888043-003 |
| Boundary (minimum three funds, maximum lengths, empty and full lists) | 3, 10, and 11 funds. Page size is 10. | TC-888043-004, 005, 006, 011 |
| Resume and save (same link, second open, favorites) | Leaving the page must not bring the 5-row bug back. | TC-888043-009, 010 |
| Regression (neighbouring screens that share the same controls) | Two favorites must not share one lineup. Save and continue must reach the next screen. | TC-888043-007, 010 |
| Data and API read checks (GET only) | The pager total should match the favorite payload. | TC-888043-012 |

## 4. Test data

| Need | Command Center code | How to create | Notes |
| --- | --- | --- | --- |
| A fresh investment per first-open test | 23 | IST Studio, Create a link | Plan type `401(k)`, managed account `None`. A link is spent once walked. |
| Favorite with more than 10 funds | 23 | Build a lineup of 12 funds and save it as a favorite | Proves a full first page and a remainder. Twelve is enough. The reporter's favorite had 26. That favorite is not recreated fund-for-fund. |
| Favorite with 11 funds | 23 | Save a second favorite | One fund on page 2. |
| Favorite with 10 funds | 23 | Save a third favorite | No second page. |
| Favorite with 3 funds | 23 | Save a fourth favorite | Lineup minimum. |
| Advisor | 23 | Leave the studio default | Swapnil Patil, `swapnil.patil@ascensus.com`. |

Rules: a unique proposal id per link (the studio does this). Mock data only. Tickers are confirmed against the eligible list for that investment before they are treated as added. `VFIAX`, `VTSAX`, and `VBTLX` are already known on code 23. Further tickers are recorded when they resolve, not before.

Favorite names used in this release, if the screen accepts them:

| Name | Funds | Purpose |
| --- | --- | --- |
| QA110-A12 | 12 | First page 10, second page 2. Main AC case. |
| QA110-B11 | 11 | Boundary, one fund on page 2. |
| QA110-C10 | 10 | Boundary, exactly one page. |
| QA110-D3 | 3 | Minimum lineup. |

If the screen rejects a name, the actual name is written in the case notes and in the README test-data table.

## 5. Entry criteria

- [x] Story is understood and acceptance criteria are written down in `story-888043.md`
- [x] The build is deployed to QA and the QA onboarding API answers (`/api/health` in the studio)
- [x] Open questions that block testing are answered, or the affected cases are marked Blocked

Q1 does not block. Row 23 is the planned row. Q2 and Q3 are answered in the analysis.

## 6. Exit criteria

- [ ] All planned cases are run or marked Blocked with a reason. Four are Not run: TC-888043-005, 006, 009, 011.
- [x] No open Severity 1 or 2 defect against the stories in scope, from the cases that were run
- [x] Observations and recommendations are written
- [x] ADO comments are drafted for the tester to post

## 7. Risks

| Risk | Impact | Mitigation |
| --- | --- | --- |
| First open of a link behaves differently from the second (see 888041) | A defect hides on re-test | Use a new link for each first-load of the favorite page |
| A short favorite hides a 5-versus-10 bug | False pass | Main case has 12 funds |
| Unqork screens change between builds | Cases drift | Re-walk the screen and update the case actuals, not the expected, when the UI differs |
| Save-favorite has not been walked here | Create cases blocked | Find the control on the first walk. If it is absent, say so and use a GET favorite that already has more than 10 funds for AC1 only |

## 8. Evidence rules

- Screenshot the favorite page on first paint, with the range label visible, before clicking a radio or a pager arrow.
- Screenshot page 2.
- Save files as `888043-<case>-<what>.png` in `evidence/`.
- Do not keep a shot that shows `token=`. Crop it or retake it.

## 9. Schedule

| Step | Date |
| --- | --- |
| Analysis | 2026-11-13 |
| Execution | 2026-11-13 |
| Report | 2026-11-13 |
