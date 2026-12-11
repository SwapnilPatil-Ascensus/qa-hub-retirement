# Held — do not roll 901461 to PRO on 2026-12-10

Safe Harbor No is blank or stuck to 01/01/2027. Erik Youdal is working on the fix. Retest with `901461-retest-after-fix.html`.

# ROLL TO PRO — 901461 Dual Document Issue — 2026-12-10

Noon production checkout. Swapnil runs production. The agent stays on QA.

Open the HTML report tab **ROLL TO PRO** and use the checklist there.

## Before you start

- Production only, one plan at a time.
- Use new business names and new EINs.
- Do not store portal tokens or one-time codes in files.
- Stop before Submit unless the document check needs a generated plan document.

## Create criteria

Group Startup, tax year end **12/31**, auto-enrollment **No**, eligibility completed.

| Case | Safe Harbor | Type | Business name pattern |
| --- | --- | --- | --- |
| 1 | Yes | Basic Match | `PRO SWP 1210 DualDoc Match` |
| 2 | Yes | NonElective 3% | `PRO SWP 1210 DualDoc NE` |
| 3 | No | none | `PRO SWP 1210 DualDoc NoSH` |

## QA result to compare

| Case | QA | Watch in production |
| --- | --- | --- |
| Match screen and January 1, 2027 | PASS on 562224 | Same sentence and default date |
| Match date before 1/1/2027 | OBS on 562224 | Blocked in QA, error text not visible |
| Match date 1/1/2027, dualDocument No | PASS on 562224 | dualDocument No |
| NonElective screen, default 7 days out | PASS on 562228 | December 17, 2026 if checked on 12/10 |
| NonElective date before 1/1/2027, dualDocument Yes | PASS on 562228 | dualDocument Yes |
| First day of the plan year | PASS on 562228 | planEffectiveDateNew 1/1/2026 |
| Safe Harbor No screen | FAIL on 562229 | Date choices missing in QA |
| Enhanced Match 4/5/6 | NOT RUN | Same as Basic Match if checked |
| Group 2.2 | NOT RUN | Needs sign-in in QA; check in production if that product is in the release |

## Exact steps

Follow `MANUAL-STEPS-PROD-READY.md` for each case.

1. Create the Match plan and complete Case 1.
2. Create the NonElective plan and complete Case 2, including First day of the plan year.
3. Create the Safe Harbor No plan and complete Case 3.
4. If a generated document is available, confirm the NonElective dual-document plan is not a Traditional 401(k) dated 2027.
5. Mark each checklist row Pass, Fail, or Blocked.

## Sign-off

PO / stakeholder OK only after the three cases are recorded. QA task 904935 stays In Progress until Swapnil updates TFS.
