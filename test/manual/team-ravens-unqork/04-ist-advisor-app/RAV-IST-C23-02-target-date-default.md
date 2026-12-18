# RAV-IST-C23-02 — IST CC23 — plan default target date series

| Field | Value |
| --- | --- |
| **Suite (local)** | `04-ist-advisor-app` |
| **TFS case id** | _pending_ |
| **Command center** | **23** Custom |
| **Related defect watch** | `errorDisplayTargetDateSeries` if Save does nothing |
| **Last run** | _not run_ |

## Reference

Same investment setup as [RAV-IST-C23-01](RAV-IST-C23-01-fund-lineup-models.md). Prod/QA research: `products/ist/releases/2026/sprint-112/stories/prod-issue-target-date-save-blocked-errorDisplay/`.

## Steps

1. **Action:** On **Plan default** (`istplandefaultcustomopenarc`), choose **target date series**.  
   **Expected:** Target date grid (`istplandefaultcustomtargetdate`) loads.

2. **Action:** Fill trigger age / series per UI labels.  
   **Expected:** Values stick in cells.

3. **Action:** **Save and continue**.  
   **Expected:** Advances to next screen. If nothing happens, open devtools/network — record **`errorDisplayTargetDateSeries`** and fail with screenshot.

4. **Action:** Continue toward Review; **stop before Submit**.

## Pass criteria

Target date grid saves and navigation continues (or defect filed with evidence).