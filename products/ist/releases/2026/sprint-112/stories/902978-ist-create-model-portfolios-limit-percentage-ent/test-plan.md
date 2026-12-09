# Test plan - 2026 sprint 112 / 902978-ist-create-model-portfolios-limit-percentage-ent

Environment: **QA only**. Application under test: IST (Investment Selection Tool, Unqork) reached through a link from the QA onboarding API. See `docs/MASTER-TEST-PLAN.md` for the standing plan. This file is the release-specific slice of it.

## 1. Objective

_One or two sentences. What decision does this testing support?_

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| | |

### Out of scope

_Say what you are deliberately not testing and why. For example: Submit on Review the plan, PRO, other products._

## 3. Approach

| Type | Why it applies here | Where it is covered |
| --- | --- | --- |
| Positive (happy path) | | |
| Negative (invalid input, blocked save, error messages) | | |
| Boundary (minimum three funds, maximum lengths, empty and full lists) | | |
| Resume and save (same link, second open, favorites) | | |
| Regression (neighbouring screens that share the same controls) | | |
| Data and API read checks (GET only) | | |

## 4. Test data

| Need | Command Center code | How to create | Notes |
| --- | --- | --- | --- |
| A fresh investment per first-open test | 23 unless the story needs another | IST Studio, Create a link | A link is spent once walked. Make a new one for every first-open case |

Rules: a unique proposal id per link (the studio does this). Advisor is Swapnil Patil. Mock data only.

## 5. Entry criteria

- [ ] Story is understood and acceptance criteria are written down in `stories/<id>-analysis.md`
- [ ] The build is deployed to QA and the QA onboarding API answers (`/api/health` in the studio)
- [ ] Open questions that block testing are answered, or the affected cases are marked Blocked

## 6. Exit criteria

- [ ] All planned cases are run or marked Blocked with a reason
- [ ] No open Severity 1 or 2 defect against the stories in scope
- [ ] Observations and recommendations are written
- [ ] ADO comments are drafted for the tester to post

## 7. Risks

| Risk | Impact | Mitigation |
| --- | --- | --- |
| First open of a link behaves differently from the second (see 888041) | A defect hides on re-test | Use a new link for each first-open case |
| Unqork screens change between builds | Cases drift | Re-walk the screen and update `docs/IST-SCREEN-REFERENCE.md` |
| | | |

## 8. Evidence rules

- Screenshot every Expected that matters, with the URL step visible.
- Save network captures only when the story is about data. Redact the `token`.
- Name files `<story>-<case>-<what>.png` in `evidence/`.

## 9. Schedule

| Step | Date |
| --- | --- |
| Analysis | |
| Execution | |
| Report | |

