# Test cases - 904412

QA Review task 905608. Results from the 2026-12-10 QA walk. Submit was not clicked.

| Case | Scenario | Expected | Result |
| --- | --- | --- | --- |
| TC-904412-001 | Open the reported QA investment and reach the model flow | Investment opens on QA | Pass |
| TC-904412-002 | Favorite preview lists saved model portfolios | Model names and percentages are visible | Pass |
| TC-904412-003 | Reuse the favorite and choose I would like to make edits | Editing path opens | Pass |
| TC-904412-004 | Open Create model portfolios without changing allocations | Favorite allocations are populated | Pass |
| TC-904412-005 | Save and Continue with no further model changes | Models and percentages stay on the current investment | Fail |
| TC-904412-006 | Choose Model portfolio and Single model as default | Select model as default lists the saved models | Fail |
| TC-904412-007 | Click Back to Create model portfolios | Allocations and 100% totals are retained | Fail |
| TC-904412-008 | Reopen the same investment after the wipe | Model portfolios are still on the investment | Fail |
| TC-904412-009 | Apply the same favorite again | Favorite still shows its model allocations | Pass |
| TC-904412-010 | Confirm the reused investment keeps its models without overwriting the favorite | Current investment keeps the models; favorite stays unchanged | Fail |
| TC-904412-011 | Use this favorite with no changes and open Review | Review displays the expected models | Not run |
| TC-904412-012 | Inspect save and reload network data | Save keeps models; reload returns the same allocations | Fail |

## Comments

- TC-904412-004 passed on the fresh reuse after the model page showed the favorite percentages. The first paint of that page showed no rows; reload showed the allocations.
- TC-904412-005 failed because Save and Continue stored `models` and `modelNames` as empty arrays.
- TC-904412-006 failed because `modelSetNames` was empty, so Select model as default had no model names.
- TC-904412-007 failed because Back reloaded the blank saved models.
- TC-904412-008 failed from the reported investment, which already had empty models when it was opened again. A separate reopen after the fresh walk was not repeated.
- TC-904412-010 failed because the current investment did not keep the model allocations. The favorite still showed them on the next apply.
- TC-904412-011 was not run. Review was not opened, and Submit was not clicked.
