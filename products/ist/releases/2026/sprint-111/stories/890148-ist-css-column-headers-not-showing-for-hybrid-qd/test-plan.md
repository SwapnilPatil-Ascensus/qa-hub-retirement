# Test plan - 2026 sprint 111 / 890148-ist-css-column-headers-not-showing-for-hybrid-qd

Environment: **QA only**. Application under test: IST (Investment Selection Tool, Unqork) reached through a link from the QA onboarding API. See `docs/MASTER-TEST-PLAN.md` for the standing plan. This file is the release-specific slice of it.

## 1. Objective

Verify the Review-screen target-date table headers against the supplied design and inspect the other tables on one already-created QA link. Use no new links, change no selections, and do not submit.

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| 890148 / 892392 | Target-date table headers and alignment on Review; a small regression check of other tables visible on the same Review screens. |

### Out of scope

Hybrid QDIA data creation, new links, other product shapes, Use Favorite screen (tracked separately by 891374), unrelated business validations, and Submit. No changes will be made to TFS.

## 3. Approach

| Type | Why it applies here | Where it is covered |
| --- | --- | --- |
| Positive (happy path) | The target-date table should show all four design headers and aligned data. | TC-890148-001 |
| Negative (invalid input, blocked save, error messages) | Not applicable to this static rendering issue. | Documented as not applicable |
| Boundary (minimum three funds, maximum lengths, empty and full lists) | Values are not changed; not relevant to header visibility. | Not applicable |
| Resume and save (same link, second open, favorites) | Reopen one existing link and continue through its saved choices to inspect Review. | TC-890148-002 |
| Regression (neighbouring screens that share the same controls) | Verify target-date and other table headers on one existing Review screen. | TC-890148-002 |
| Data and API read checks (GET only) | Record the existing command-center code and investment id only; no API writes. | TC-890148-001, -002 |

## 4. Test data

| Need | Command Center code | How to create | Notes |
| --- | --- | --- | --- |
| Hybrid QDIA target case | 189 | Reuse existing link only | No saved run for 189 was present; do not create a replacement. |
| Regression | 42 | Reuse the existing run from story 889482 | Reopen and continue to Review; no selection changes. |

Rules: No investment is created. Do not copy portal tokens to the record.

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
| Analysis | 2026-11-18 |
| Execution | 2026-11-18 |
| Report | 2026-11-18 |

