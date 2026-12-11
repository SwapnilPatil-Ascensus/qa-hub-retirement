# Observations — 901461 Dual Document Issue

QA only. Retest date 2026-12-10 after Erik Youdal's fix. Paths: Group 2 BAML Group Startup, BAML Individual(k) regression, and Group 2.2 Group Plan Direct Sold Startup. Plans left **Not final**. Review Submit was not clicked. Employer Acknowledgement Continue was not clicked on the Individual(k) walk.

## Verdict

**OBS / not ready for ROLL TO PRO.** The Safe Harbor No blank date and the stuck 01/01/2027 date are fixed on Group 2 for a first visit and for the Group 2 same-session change. Default December 17, 2026 can be saved, and `dualDocument` is No.

Continue gaps remain:

1. Safe Harbor No accepts a custom date, including 12/23/2026 and 12/18/2026, but Save and continue stays on the recordkeeping screen. Group 2.2 NonElective does the same for 12/23/2026.
2. Match accepts 01/08/2027 and 02/01/2027, and Save and continue stays on the recordkeeping screen. January 1, 2027 still continues.

Match still blocks a date before 1/1/2027. The expected error message is not visible on Group 2. On Group 2.2 the error is visible: "The recordkeeping effective date cannot be before January 1, 2027".

Fresh NonElective plan 562244 still sets `dualDocument` = Yes, and First day of the plan year sets `planEffectiveDateNew` = 2026-01-01. Fresh Group 2.2 NonElective plan 562250 does the same.

On reused plan 562240, changing back from Safe Harbor No to NonElective left `dualDocument` = No, and First day of the plan year set 2027-01-01. The fresh NonElective plan did not repeat that result.

On Group 2.2 plan 562248, changing Basic Match to Safe Harbor No left January 1, 2027 selected, and 12/23/2026 was rejected with the January 1, 2027 floor. Fresh Group 2.2 Safe Harbor No plan 562249 first showed blank date choices while business more-info was empty. After those fields were saved, December 17, 2026 and Choose a different date appeared. Default save set `dualDocument` = No.

BAML Individual(k) plan 562247 does not show the group Safe Harbor or recordkeeping date choices. `dualDocument` is not present on submission data. Hidden `dualDocument` on acknowledgement is empty. `recordkeepingEffectiveDate` is 12/10/2026 and the date input stays hidden. `planEffectiveDateNew` is 01/01/2026. The group date screens did not surface on this shared-code path.

## Retest findings

| ID | Result | What we saw |
| --- | --- | --- |
| R1 | PASS | Plan 562240, Basic Match. 35-day sentence shown. Choices January 1, 2027 and Choose a different date. |
| R2 | OBS | Same plan. 12/18/2026 stays on the screen. Error text is not visible. |
| R3 | PASS | January 1, 2027 set `dualDocument` = No and `planEffectiveDateNew` = 2027-01-01. |
| R4 | FAIL | 01/08/2027 and 02/01/2027 are stored. Save and continue stays. |
| R5 | PASS | Enhanced Match 4%, 5%, and 6% each show the 35-day sentence and January 1, 2027. |
| R6 | PASS | Same-session change from Safe Harbor Yes to No shows December 17, 2026. Not blank. Not stuck to 01/01/2027. |
| R7 | OBS | 12/23/2026 and 12/18/2026 are accepted on Safe Harbor No. Save and continue stays. |
| R8 | PASS | Default December 17, 2026 on Safe Harbor No sets `dualDocument` = No for discretionary match Yes and No. |
| R9 | PASS | Fresh plan 562244 NonElective: no 35-day sentence, December 17, 2026, `dualDocument` = Yes, First day of the plan year `planEffectiveDateNew` = 2026-01-01. |
| R10 | PASS | Fresh plan 562245 Safe Harbor No first arrival shows December 17, 2026 and Choose a different date. |
| R11 | OBS | Plan 562240 change back to NonElective left `dualDocument` = No. Fresh plan 562244 set Yes. |
| R12 | OBS | Group 2.2 group plans 562248, 562249, and 562250 walked. Match floor works and the error is visible. Custom date Save stays. Match to Safe Harbor No stays on January 1, 2027. |
| R13 | PASS | BAML Individual(k) plan 562247. Group date choices stay hidden. `dualDocument` is not set. Stopped on Employer Acknowledgement. |
| R14 | FAIL | Plan 562248 after Match to Safe Harbor No keeps January 1, 2027 and rejects 12/23/2026. |
| R15 | OBS | Plan 562249 fresh Safe Harbor No shows December 17, 2026 after business more-info is saved. Custom 12/23/2026 is accepted and Save stays. Default date sets `dualDocument` = No. |
| R16 | OBS | Plan 562250 NonElective default December 17, 2026 sets `dualDocument` = Yes and First day of the plan year sets 2026-01-01. Custom 12/23/2026 is accepted and Save stays. |
| R17 | FAIL | Plan 562248 Match date 01/08/2027 is accepted. Save and continue stays. |

## Plans

| Plan | Business | Walk | Onboarding | Submission |
| --- | --- | --- | --- | --- |
| 562240 | QA SWP 1210 DualDoc Match2 | A — Match, Enhanced Match, same-session changes | `03ea575b-26a1-4652-8bce-a2cb6b3c7cb7` | `6b1aecba04a2a1493d35613f` |
| 562244 | QA SWP 1210 DualDoc NE2 | B — fresh NonElective | `4293accb-e3ed-44d0-86e3-43705aeb57fb` | `6b1af43e0422a96352e82a18` |
| 562245 | QA SWP 1210 DualDoc NoSH2 | C — fresh Safe Harbor No | `1aac4c45-d8ca-4486-9652-314025848d8a` | `6b1b072d0c394d744325350b` |
| 562247 | QA SWP 1210 DualDoc IK | D — BAML Individual(k) regression | `45643ca1-ccb6-456b-8b4d-481825e34d68` | `6b1b0feeedf0c0f7e511ce35` |
| 562248 | QA SWP 1210 DualDoc G22 Match | E — Group 2.2 Match, then Safe Harbor No | `0c28b183-8e77-4b37-a27b-247622a0837d` | `6b1b120f0422a96352e8469d` |
| 562249 | QA SWP 1210 DualDoc G22 NoSH | F — Group 2.2 fresh Safe Harbor No | `c9ef9f32-a918-4cc7-9417-0bb94b46cda0` | `6b1b15aeedf0c0f7e511d600` |
| 562250 | QA SWP 1210 DualDoc G22 NE | G — Group 2.2 fresh NonElective | `903c3f98-7309-4060-ae8b-06a7244fa0bf` | `6b1b1a8404a2a1493d358e20` |

Do not reuse these plans. Morning findings stay in `archive/` with the previous report.
