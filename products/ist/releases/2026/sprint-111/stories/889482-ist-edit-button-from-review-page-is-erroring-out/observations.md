# Observations and recommendations - 2026 sprint 111 / 889482-ist-edit-button-from-review-page-is-erroring-out

Everything here is from something that was run or read. Mark anything else as "unverified".

## 1. Defects (candidates for the tester to file)

The agent drafts. The tester files in TFS. Nothing here is filed automatically.

| Id | Story | Severity | Title | Steps (case id) | Expected | Actual | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| None confirmed | 889482 | N/A | No Edit-route defect observed in executed cases | TC-889482-001, -002, -003, -006, -007, -010 | All visible Edit routes open their corresponding sections without an error | No failure observed in the exercised routes | Evidence listed in `test-cases.md` |

Severity guide: 1 blocks the story or loses data, 2 wrong behaviour with no workaround, 3 wrong behaviour with a workaround, 4 cosmetic.

## 2. Observations

Things that are not failures of an acceptance criterion but that someone should know.

| Id | Story | Observation | Why it matters | Evidence |
| --- | --- | --- | --- | --- |
| O-1 | 889482 | CC 307 returned blank experience flags and no fund list; supplied alternates CC 308, 309, 47, and 55 showed PENDING FILE. | Intended PickOne / Custom / Custom combination could not be reached; TC-889482-004 is blocked by data availability. | TC-889482-004; no screenshot |
| O-2 | 889482 | The CC 38 custom model editor showed missing model columns and 0% allocations. Choosing No to include models allowed the flow to reach Review; the Model Portfolios Edit route opened without an error. | Setup-screen behavior is separate from the Edit-route result and may merit a data/configuration check. | `evidence/889482-006-custom-model-setup.png` |
| O-3 | 889482 | On CC 42, browser Back returned to the account page and browser Forward returned to Review after loading; no error appeared and selections remained present. | Browser history differs from the IST Back/Forward controls, but did not break the flow in this run. | TC-889482-010; no screenshot |

## 3. Recommendations

| Id | Recommendation | Reason | Suggested owner | Effort guess |
| --- | --- | --- | --- | --- |
| R-1 | If full-matrix sign-off is required, rerun TC-004, TC-005, TC-008, TC-009, and TC-011 when valid data/time is available. | Those cases remain unverified; this report is partial coverage. | QA | M |

## 4. Test coverage gaps

What was not tested and why.

| Area | Why not covered | Risk of leaving it |
| --- | --- | --- |
| PickOne / Custom / Custom (CC 307) | Blank flags/no fund list; alternatives reported PENDING FILE. | The corresponding Edit route remains unverified. |
| Fixed / Fixed individual / PickOne (CC 107) | Cash Balance allocation screen was not completed, so Review was not reached. | The corresponding Edit routes remain unverified. |
| CC 200 and CC 14 combinations | Not run after the user's request to conclude the QA effort. | Those experience combinations remain unverified. |
| Same-link resume | TC-889482-011 was not run. | Resume behavior remains unverified. |

## 5. Automation candidates

| Case | Why it is a good candidate | Needs |
| --- | --- | --- |
| Review Edit routes | Stable and easy to assert at the UI level; the exercised routes behaved as expected. | A lightweight UI regression test covering each supported Review Edit destination. |

## 6. Questions raised

Carried to the release README, section 7.

