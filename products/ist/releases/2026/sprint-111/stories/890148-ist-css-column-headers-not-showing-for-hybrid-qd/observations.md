# Observations and recommendations - 2026 sprint 111 / 890148-ist-css-column-headers-not-showing-for-hybrid-qd

Everything here is from something that was run or read. Mark anything else as "unverified".

## 1. Defects

No confirmed header-visibility defect was observed at expanded browser width. Nothing here is filed automatically.

| Id | Story | Severity | Title | Steps (case id) | Expected | Actual | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |

Severity guide: 1 blocks the story or loses data, 2 wrong behaviour with no workaround, 3 wrong behaviour with a workaround, 4 cosmetic.

## 2. Observations

Things that are not failures of an acceptance criterion but that someone should know.

| Id | Story | Observation | Why it matters | Evidence |
| --- | --- | --- | --- | --- |
| O-1 | 890148 | At expanded browser width, the visible Plan Default headers (Target date default funds, Start year, End year) were legible; Fund Lineup and Model Portfolios headers were also visible. | Confirms header visibility for the observed Review flow. | `evidence/890148-003-review-wide.png` |
| O-2 | 890148 | Ticker was not shown in the Plan Default table; its applicability to this plan has not been confirmed. | Product clarification is needed before treating this as a defect. | `evidence/890148-003-review-wide.png` |
| O-3 | 890148 | A narrower browser capture made the Plan Default headings look crowded; they were legible at expanded width. | Avoid classifying a narrow-view capture as a missing-header defect. | `evidence/890148-002-cc42-review.png`; `evidence/890148-003-review-wide.png` |
| O-4 | 890148 | The exact Hybrid QDIA configuration was not exercised. | The plan-specific scenario remains unverified. | Existing QA setup unavailable |

## 3. Recommendations

| Id | Recommendation | Reason | Suggested owner | Effort guess |
| --- | --- | --- | --- | --- |
| R-1 | Confirm whether Ticker is expected in this plan's Plan Default table. | Ticker was not shown, but applicability is not established by the QA run. | Eric / product | S |
| R-2 | Verify the exact Hybrid QDIA configuration when matching existing QA data is available. | The exact plan-specific scenario was not exercised. | QA | S |

## 4. Test coverage gaps

What was not tested and why.

| Area | Why not covered | Risk of leaving it |
| --- | --- | --- |
| Exact Hybrid QDIA configuration | Matching existing QA data was unavailable; no new link was created. | Plan-specific behavior remains unverified. |

## 5. Automation candidates

| Case | Why it is a good candidate | Needs |
| --- | --- | --- |
| Review target-date table | Header labels and column presence are directly assertable from the rendered review data. | Add a focused UI assertion for the expected headers and their order. |

## 6. Questions raised

Is Ticker expected for the Plan Default table on the reviewed plan?

