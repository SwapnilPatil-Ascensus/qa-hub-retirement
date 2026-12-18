# RAV-IST-REV-01 — IST Review screen and download (no Submit)

| Field | Value |
| --- | --- |
| **Suite (local)** | `04-ist-advisor-app` |
| **TFS case id** | _pending_ |
| **Route** | `istreview` |
| **Stop** | **Do not Submit** |
| **Last run** | _not run_ |

## Reference screenshots

![Review — full pass example](../_shared/reference-screens/ist/ist-review-reference.png)

![Review — models hidden shape (CC example)](../_shared/reference-screens/ist/ist-review-no-models-reference.png)

Shape depends on command center — CC23 Custom typically shows **Fund Lineup**, **Models**, **Plan Default** cards.

## Steps

1. **Action:** Complete prerequisites (RAV-IST-C23-01 minimum) to reach **Review the plan**.  
   **Expected:** `istreview` loads; cards visible per shape.

2. **Action:** Expand **Fund Lineup**, **Model Portfolios**, **Plan Default** sections.  
   **Expected:** Values match earlier screens; no empty “None” regressions.

3. **Action:** Click **Download a copy**; open PDF.  
   **Expected:** PDF matches on-screen Review content (spot-check totals/names).

4. **Action:** **Do not** click final **Submit** / submission route.

## Pass criteria

Review cards + PDF download work; submission not performed.