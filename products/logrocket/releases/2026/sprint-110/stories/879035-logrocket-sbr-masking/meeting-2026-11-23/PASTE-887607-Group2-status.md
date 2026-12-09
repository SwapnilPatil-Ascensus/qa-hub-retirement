# Paste into TFS task 887607 — Group 2 (LogRocket masking)

LogRocket masking retest — Group 2 (BAML + ShareBuilder). QA project **smallbusinessonboarding-qa**. Meeting update 23 Nov 2026.

## Status table

| Item | Status | Notes |
| --- | --- | --- |
| Prior defects (breakdown / date picker / read-only first-last name, etc.) | **Fixed — retested OK** | Marked fixed; QA verified working in this pass |
| Feedback Additional Comments (cleartext) | **Acceptable (observation)** | Same as Group 1; does not fail the combo per team |
| Fund / funding information visible in replay | **Acceptable** | Operational / product display — OK |
| BAML / ShareBuilder Solo — typed PII samples | **Pass** | Masked / hatched (funding routing/account masked on BAML) |
| ShareBuilder Group WithEmployees — **Add employee** popup | **New Fail — team looking into it** | Plan **542649** · LR ~1:11:37 · SSN / DOB / address / email **cleartext** in modal (popup not fully covered). Session: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a20433-433c-72df-9c01-756c7ddca054/0?t=1795371094166.2 |
| Network tab (Request Body cleartext) | **Open — Aashay / Matt** | Same Unqork Network ask as Group 1; Aashay to verify with Matt |

## Bottom line

Prior UI defects fixed. New open UI defect: **Add employee popup cleartext** (ShareBuilder Group). Network still open with Matt/Aashay. Feedback + fund/funding visibility = acceptable.

Attach screenshots from local folder `meeting-2026-11-23/tfs-attach/887607-Group2/` (see ATTACH-887607-Group2.md).
