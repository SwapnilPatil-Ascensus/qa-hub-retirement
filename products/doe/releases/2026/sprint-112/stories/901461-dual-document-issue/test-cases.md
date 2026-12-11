# Test cases — 901461 Dual Document Issue / QA 904935

Story: [901461](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901461) · QA: [904935](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/904935)  
Scope: Group 2 and Group 2.2 **group** 401(k) Startup plans. PYE **12/31**. Today **2026-12-10** is inside the 35-day window before plan year end.

## Story 904935 cases (must run)

| ID | Setup | Expected |
| --- | --- | --- |
| TC-901461-001 | Group · PYE 12/31 · Safe Harbor **Yes** · **Match** (Basic Match) | Recordkeeping screen shows the circled 35-day sentence. Default date = **first of the year** (January 1, 2027). |
| TC-901461-002 | Same as 001 · Choose a different date **earlier than 1/1/2027** | Error. Date before 1/1/2027 is blocked. |
| TC-901461-003 | Same as 001 · Valid date on/after 1/1/2027 | `dualDocument` = **No** |
| TC-901461-004 | Group · PYE 12/31 · Safe Harbor **Yes** · **nonElective** | Circled 35-day sentence **absent**. Default date = **7 days from today** (2026-12-17). |
| TC-901461-005 | Same as 004 · Date **before 1/1/2027** (e.g. default or 12/17/2026) | `dualDocument` = **Yes** |
| TC-901461-006 | Group · PYE 12/31 · Safe Harbor **No** | Screen looks like 004 (no 35-day sentence). After a date is selected, `dualDocument` = **No** |

## Extra coverage

| ID | Setup | Expected |
| --- | --- | --- |
| TC-901461-007 | Safe Harbor Yes · Enhanced Match 4% | Same 35-day rule as Basic Match (Ian 2026-12-07) |
| TC-901461-008 | Safe Harbor Yes · Enhanced Match 5% | Same as 007 |
| TC-901461-009 | Safe Harbor Yes · Enhanced Match 6% | Same as 007 |
| TC-901461-010 | Match path · date 1/1/2027 (default) | Allowed; `dualDocument` = No |
| TC-901461-011 | Original defect: SH Yes + RK date 10/2–12/31 | `planEffectiveDateNew` should stay **1/1/2026** (not 1/1/2027). On Match path in the 35-day window, dates before 1/1/2027 should now be blocked, so this original dual-document window may no longer be reachable for Match. |
| TC-901461-012 | Group 2 BAML Group · same three 904935 walks | Same rules if the Recordkeeping screen is on that product |
| TC-901461-013 | Individual(k) Group 2.2 | Out of scope (story says group 401(k) only) — N/A if screen differs |
| TC-901461-014 | Match path · date after 1/1/2027 (e.g. 01/08/2027 as on Dev screenshot) | Allowed |

## Results — 2026-12-10 morning QA, BAML Group

| ID | Plan | Result | Actual |
| --- | --- | --- | --- |
| TC-901461-001 | 562224 | PASS | 35-day sentence shown. Default date January 1, 2027. |
| TC-901461-002 | 562224 | OBS | 12/18/2026 and 12/28/2026 did not continue. Expected error message was not visible. |
| TC-901461-003 | 562224 | PASS | January 1, 2027 set `dualDocument` = No. |
| TC-901461-004 | 562228 | PASS | 35-day sentence absent. Default date December 17, 2026. |
| TC-901461-005 | 562228 | PASS | December 17, 2026 set `dualDocument` = Yes. |
| TC-901461-006 | 562229 | FAIL | Date choices did not appear. `dualDocument` was not set. Save showed the business-information warning. |
| TC-901461-007 | — | NOT RUN | Enhanced Match 4%. |
| TC-901461-008 | — | NOT RUN | Enhanced Match 5%. |
| TC-901461-009 | — | NOT RUN | Enhanced Match 6%. |
| TC-901461-010 | 562224 | PASS | January 1, 2027 allowed. `dualDocument` = No. |
| TC-901461-011 | 562228 | PASS | First day of the plan year set `planEffectiveDateNew` = 2026-01-01. Match path cannot choose a date before 1/1/2027. |
| TC-901461-012 | 562224 / 562228 / 562229 | FAIL | BAML Group walked. Match and NonElective mostly pass. Safe Harbor No fails. |
| TC-901461-013 | — | N/A | Individual(k) is out of scope. |
| TC-901461-014 | — | NOT RUN | Match date after 1/1/2027. |
| G2.2 group | — | NOT RUN | Sales Portal needs Unqork sign-in. |

## Results — 2026-12-10 retest after fix, BAML Group

| ID | Plan | Result | Actual |
| --- | --- | --- | --- |
| TC-901461-001 | 562240 | PASS | 35-day sentence shown. Default date January 1, 2027. |
| TC-901461-002 | 562240 | OBS | 12/18/2026 did not continue. Expected error message was not visible. |
| TC-901461-003 | 562240 | PASS | January 1, 2027 set `dualDocument` = No. |
| TC-901461-004 | 562244 | PASS | 35-day sentence absent. Default date December 17, 2026. |
| TC-901461-005 | 562244 | PASS | December 17, 2026 set `dualDocument` = Yes. |
| TC-901461-006 | 562245 | OBS | Date choices appear. Default December 17, 2026 sets `dualDocument` = No. Custom dates are accepted, and Save and continue stays. |
| TC-901461-007 | 562240 | PASS | Enhanced Match 4% shows the 35-day sentence and January 1, 2027. |
| TC-901461-008 | 562240 | PASS | Enhanced Match 5% shows the 35-day sentence and January 1, 2027. |
| TC-901461-009 | 562240 | PASS | Enhanced Match 6% shows the 35-day sentence and January 1, 2027. |
| TC-901461-010 | 562240 | PASS | January 1, 2027 allowed. `dualDocument` = No. |
| TC-901461-011 | 562244 | PASS | First day of the plan year set `planEffectiveDateNew` = 2026-01-01. |
| TC-901461-012 | 562240 / 562244 / 562245 | OBS | BAML Group retested. Original Safe Harbor No blank/stuck defect is fixed. Custom date continue stays open. |
| TC-901461-013 | 562247 | PASS | Regression requested because Individual(k) shares code. Group date choices stayed hidden. `dualDocument` was not set. |
| TC-901461-014 | 562240 | FAIL | 01/08/2027 and 02/01/2027 can be selected and stored. Save and continue stays on the recordkeeping screen. |
| G2.2 group | — | NOT RUN | Replaced by the Group 2.2 results below. |

## Results — 2026-12-10 Group 2.2 and BAML Individual(k)

| ID | Plan | Result | Actual |
| --- | --- | --- | --- |
| TC-901461-001 | 562248 | PASS | 35-day sentence shown. Default date January 1, 2027. |
| TC-901461-002 | 562248 | PASS | 12/23/2026 stayed. Visible error: The recordkeeping effective date cannot be before January 1, 2027. |
| TC-901461-003 | 562248 | PASS | January 1, 2027 set `dualDocument` = No. |
| TC-901461-004 | 562250 | PASS | 35-day sentence absent. Default date December 17, 2026. |
| TC-901461-005 | 562250 | PASS | December 17, 2026 set `dualDocument` = Yes. Custom 12/23/2026 was accepted and Save stayed, so that date did not set the flag. |
| TC-901461-006 | 562249 | OBS | After business more-info was saved, December 17, 2026 appeared. Default date set `dualDocument` = No. Custom 12/23/2026 was accepted and Save stayed. |
| TC-901461-006 | 562248 | FAIL | After Match, Safe Harbor No kept January 1, 2027. 12/23/2026 was rejected with the January 1, 2027 floor. |
| TC-901461-011 | 562250 | PASS | First day of the plan year set `planEffectiveDateNew` = 2026-01-01. |
| TC-901461-013 | 562247 | PASS | BAML Individual(k) regression. Group date screen absent. Hidden `dualDocument` empty. |
| TC-901461-014 | 562248 | FAIL | 01/08/2027 accepted and stored. Save and continue stayed. |
| G2.2 group | 562248 / 562249 / 562250 | OBS | Regular Group 2.2 Dual Document walks completed. Story stays off ROLL TO PRO. |

## Results — 2026-12-11 after promotion (905858 / 905757)

Demo plan **563325** BAML Group. Default NonElective / NoSH date on this day = **December 18, 2026**.

| ID | Plan | Result | Actual |
| --- | --- | --- | --- |
| TC-901461-001 | 563325 | PASS | 35-day sentence. Earliest / default January 1, 2027. |
| TC-901461-002 | 563325 | OBS | Before-2027 blocked. Error still not visible on Group 2. |
| TC-901461-003 | 563325 | PASS | January 1, 2027 → dualDocument No. |
| TC-901461-004 | 563325 | PASS | NonElective 3/4/5/6: no 35-day sentence; default December 18, 2026. |
| TC-901461-005 | 563325 | PASS | NonElective December 18 → dualDocument Yes. |
| TC-901461-006 | 563325 | PASS | Safe Harbor No after Match: not stuck to 01/01/2027; December 18 advances; dualDocument No. |
| TC-901461-007 / 008 / 009 | 563325 | PASS | Enhanced Match 4/5/6 same 35-day floor as Basic Match. |
| TC-901461-011 | 563325 | PASS / OBS | First day after Match → 2027-01-01. After fresh NoSH path → 2026-01-01. After NE then NoSH reuse → can leave 2027-01-01 / stale dualDocument Yes. |
| TC-901461-014 | 563325 | PASS | Custom Match 01/08/2027 stored and **Save and continue advanced** (905757 fix). Custom NoSH / NE 12/23/2026 also advanced. |
| SIMPLE priorSimple | 563327 | OBS | Replace-with-SH stored correctly. Contribution Elections still allowed Safe Harbor **No** (Ian expected required / no opt-out). Effective Date not finished — session error. |
| PRO checkout | — | NOT RUN | Swapnil manual PRO ~3 PM 2026-12-11. See MANUAL-STEPS-PROD-READY.md + ROLL TO PRO tab. |

## dualDocument original rule (story AC)

After **10/1**, if `safeHarborContribution` = Yes **and** `recordkeepingEffectiveDateStartup` is between **10/2 and 12/31** of the same year, `dualDocument` = Yes. Defect: `planEffectiveDateNew` was set to **1/1/2027** instead of **1/1/2026**, which produced a Traditional 401(k) (not Safe Harbor) document dated 2027.
