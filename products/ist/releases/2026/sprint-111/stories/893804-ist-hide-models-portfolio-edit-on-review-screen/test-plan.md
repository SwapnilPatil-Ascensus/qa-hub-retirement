# Test plan - 2026 sprint 111 / 893804-ist-hide-models-portfolio-edit-on-review-screen

Environment: **QA only**. Application under test: IST (Investment Selection Tool, Unqork) reached through a link from the QA onboarding API. See `docs/MASTER-TEST-PLAN.md` for the standing plan. This file is the release-specific slice of it.

## 1. Objective

Decide whether the Review screen hides the Edit button on Model Portfolios exactly when `skipModelsCustomML = yes`, and leaves everything else alone.

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| 893804 / task 894170 | The five scenarios for Command Center 160. The flag value on the landing step. Model steps present or absent in the stepper. Edit on every Review section. Back, Forward, refresh and reopen. A non-skip baseline (CC 23). |

### Out of scope

- Submit on Review the plan. No investment was submitted.
- PRO. Never opened.
- Hiding the whole Models block, backend validation, and edit flows on other screens. The story lists these as out of scope.
- The pre-fix behaviour. QA already carries the fix.

## 3. Approach

| Type | Why it applies here | Where it is covered |
| --- | --- | --- |
| Positive (happy path) | Scenarios 1 to 3 hide Edit | TC-001, 002, 003, 008 |
| Negative (the other branch) | Scenarios 4 and 5 show Edit | TC-004, 005 |
| Boundary | Exactly 1,000,000 | TC-012 |
| Resume and save | Edit round trip, refresh, reopen | TC-009, 010 |
| Back and Forward | The story is about a screen people reach by going back and forth | TC-011 |
| Regression | Other sections and a non-skip row | TC-006, 007, 013 |
| Data and API read checks (GET only) | Confirm `commandCenterCode` on each investment | All created investments returned CC 160 or the row expected |

## 4. Test data

| Need | Command Center code | How to create | Notes |
| --- | --- | --- | --- |
| Startup under and over 1,000,000 | 160 | `POST /onboarding/api/investments` on `internal-api-qa.ascensus.com`, `installationType = Startup`, `estimatedAssets` 500000 and 2000000 | The studio does not send `estimatedAssets`. The same payload was posted straight to the QA host. |
| Takeover under, over and at 1,000,000 | 160 | Same call, `installationType = Transfer`, **`planType = 401(k)`** | Without a plan type the Takeover fails at Non-Liquid Assets (O-1). |
| Non-skip baseline | 23 | IST Studio, Create a link | Flag is `no`. |
| Pick-one list | 161 | IST Studio | Studio returns a blank `commandCenterCode`. A pre-existing investment was used. |

Rules: a unique proposal id per link. Advisor is Swapnil Patil. Mock data only. Funds used: VFIAX, VTSAX, VBTLX, because funds with minimum rules open a waiver window.

## 5. Entry criteria

- [x] Acceptance criteria are written in `story-893804.md`
- [x] The build is deployed to QA. Task 894168 "Promote to Dev2 and QA" is Done. `/api/health` answered 200
- [x] Open questions that block testing are answered, or the affected cases are marked

## 6. Exit criteria

- [ ] All planned cases are run or marked Blocked with a reason. TC-005 has one step Not run.
- [x] No open Severity 1 or 2 defect against the story
- [x] Observations and recommendations are written
- [x] ADO comment is drafted for the tester to post

## 7. Risks

| Risk | Impact | Mitigation |
| --- | --- | --- |
| First open of a link behaves differently from the second (see 888041) | A defect hides on re-test | A new link for every first-open case |
| Fund search modal does not filter in automation | A walk stops at the fund lineup | Retry, or finish by hand |
| QA data for the ML rows differs from the workbook (O-3) | A scenario hits the wrong experience | Read the flags from the walk and say so |

## 8. Evidence rules

- Screenshot every Expected that matters.
- No screenshot shows a token.
- Files are named in order in `evidence/`.

## 9. Schedule

| Step | Date |
| --- | --- |
| Analysis | 2026-11-19 |
| Execution | 2026-11-19 |
| Report | 2026-11-19 |
