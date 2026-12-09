# Test plan - 2026 sprint 111 / 889482-ist-edit-button-from-review-page-is-erroring-out

Environment: **QA only**. Application under test: IST (Investment Selection Tool, Unqork) reached through a link from the QA onboarding API. See `docs/MASTER-TEST-PLAN.md` for the standing plan. This file is the release-specific slice of it.

## 1. Objective

Determine whether Review-page Edit buttons route to their corresponding IST sections without an error, including the reported Fixed fund list / Pick One model experience. The assigned QA task defines nine experience combinations; verify one representative command-center row from each.

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| 889482 / 892383 | Review-page Edit destinations across nine combinations; navigation back to Review; browser Back/Forward; reopening the same link. |

### Out of scope

PRO or any non-QA host, TFS changes, Submit on Review, unrelated business validations, and exhaustive testing of every command-center row. This is a QA-only UI routing test.

## 3. Approach

| Type | Why it applies here | Where it is covered |
| --- | --- | --- |
| Positive (happy path) | Each listed representative experience reaches Review and each visible Edit button returns to its corresponding section without an error. | TC-889482-001–009 |
| Negative (invalid input, blocked save, error messages) | Browser Back/Forward around an Edit route must not produce an error page or unexplained loss of saved state. | TC-889482-010 |
| Boundary (minimum three funds, maximum lengths, empty and full lists) | Exercise the nine task-defined combinations spanning Fixed, PickOne, Custom, and NotAllowed experiences. | TC-889482-001–009 |
| Resume and save (same link, second open, favorites) | Reopen the same focused QA link after the first walk; verify saved state resumes and can return to Review. | TC-889482-011 |
| Regression (neighbouring screens that share the same controls) | Re-test the reported Pick One Model Portfolio Edit route and other available Review Edit sections. | TC-889482-003, TC-889482-010–011 |
| Data and API read checks (GET only) | Confirm each newly created investment matched the intended command-center code and flags. | TC-889482-001–009 |

## 4. Test data

| Need | Command Center code | How to create | Notes |
| --- | --- | --- | --- |
| Fixed / Custom / NotAllowed models | 105 | IST Studio, Create a link | Alternates supplied by task 892383: none |
| Fixed / Custom / Fixed models | 196 | IST Studio, Create a link | Alternate: 197 |
| Fixed / Fixed Target / PickOne models | 42 | IST Studio, Create a link | Alternate: 249; this is the reported failure shape |
| PickOne / Custom / Custom models | 307 | IST Studio, Create a link | Alternates: 308, 309, 47, 55 |
| Fixed / Fixed Individual / PickOne models | 107 | IST Studio, Create a link | Alternate: 112 |
| Fixed / Fixed Target / Custom models | 38 | IST Studio, Create a link | Alternates: 81, 82, 83, 246 |
| Custom / Custom / NotAllowed models | 241 | IST Studio, Create a link | Alternates: 243, 274, 215, 90 |
| PickOne / Fixed Managed / NotAllowed models | 200 | IST Studio, Create a link | Alternates: 201, 204, 205 |
| PickOne / Fixed Target Date / Fixed models | 14 | IST Studio, Create a link | Alternates: 297, 218, 219 |
| Fresh first-open link per matrix case | As listed above | IST Studio, Create a link | Each link is spent once walked; only TC-889482-011 intentionally reopens the same link. |

Rules: verify the GET's `commandCenterCode` and flags before walking. If a link cannot be created for a reason unrelated to this feature, record it and try a supplied alternate from the same combination. A unique proposal id is generated for each link. Advisor is Swapnil Patil. Do not copy portal tokens to files.

## 5. Entry criteria

- [x] Story is understood and acceptance criteria are written down in `story-889482.md`
- [ ] The build is deployed to QA and the QA onboarding API answers (`/api/health` in the studio)
- [ ] Open questions that block testing are answered, or the affected cases are marked Blocked

## 6. Exit criteria

- [ ] All planned cases are run or marked Blocked with a reason
- [ ] No open Severity 1 or 2 defect against the stories in scope
- [ ] Observations and recommendations are written
- [ ] ADO comments are drafted for the tester to post

Execution was concluded at the user's request with partial coverage. See `test-cases.md`; the unchecked matrix cases mean this is not a full-matrix sign-off.

## 7. Risks

| Risk | Impact | Mitigation |
| --- | --- | --- |
| First open of a link behaves differently from the second (see 888041) | A defect hides on re-test | Use a new link for each first-open case |
| Command-center IDs can fail during create for unrelated reasons | Combination may be missed | Use a listed alternate for that same combination and record the create failure. |
| Unqork screens change between builds | Cases drift | Record actual labels and destinations; compare against the live screen, not a guessed route. |

## 8. Evidence rules

- Screenshot every Expected that matters, with the URL step visible.
- Save network captures only when the story is about data. Redact the `token`.
- Name files `<story>-<case>-<what>.png` in `evidence/`.

## 9. Schedule

| Step | Date |
| --- | --- |
| Analysis | 2026-11-18 |
| Execution | 2026-11-18; partial, concluded at user's request |
| Report | 2026-11-18; partial results recorded |

