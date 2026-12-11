# Run log — 901461

QA only. 2026-12-10. Agent did not open production.

| Time (ET) | Step | Result |
| --- | --- | --- |
| 09:38 | Pulled 901461 and children 901659, 904502, 904503, 904934, 904935. | Sources saved under `source/`. |
| morning | Walks A/B/C on plans 562224, 562228, 562229. | Match OBS. NonElective PASS. Safe Harbor No FAIL. |
| 11:39 | Later Safe Harbor No check. | Blank dates, or stuck to 01/01/2027. Held from ROLL TO PRO. |
| afternoon | Erik asked QA to review the Dual Doc issue again after the fix. | Retest started. |
| afternoon | Plan 562240 Match retest, Enhanced Match, same-session changes. | Match January 1, 2027 still works. Custom Match dates after 1/1/2027 stay on save. Safe Harbor No date choices appear after Yes. |
| afternoon | Fresh plan 562244 NonElective. | dualDocument Yes. First day of the plan year set 2026-01-01. Stopped before Submit. |
| afternoon | Fresh plan 562245 Safe Harbor No, discretionary match Yes then No. | December 17, 2026 shown. Custom dates accepted and Save stayed. Default date set dualDocument No. Stopped before Submit. |
| afternoon | Group 2.2 | Not walked at that point. Later walked after Sales Portal loaded without Unqork sign-in. |
| ~3:50 PM | BAML Individual(k) plan 562247. | Group date choices absent. dualDocument not set. Stopped on Employer Acknowledgement. |
| ~4:02 PM | Group 2.2 plan 562248 Match, then Safe Harbor No. | Match floor error visible. 01/08/2027 Save stayed. After Match, Safe Harbor No kept January 1, 2027 and rejected 12/23/2026. Stopped before Review Submit. |
| ~4:15 PM | Group 2.2 plan 562249 fresh Safe Harbor No. | First visit blank while business more-info was empty. After refill, December 17, 2026 shown. Custom date Save stayed. Default date set dualDocument No. Stopped before Review Submit. |
| ~4:38 PM | Group 2.2 plan 562250 fresh NonElective. | No 35-day sentence. December 17, 2026 shown. Custom 12/23/2026 Save stayed. Default date set dualDocument Yes. First day of the plan year set 2026-01-01. Stopped before Review Submit. |

Screenshots: `evidence/retest-2026-12-10/`. Morning evidence remains under `evidence/walk-a/`, `evidence/walk-b/`, `evidence/walk-c/`, and `evidence/bug-2026-12-10/`.
