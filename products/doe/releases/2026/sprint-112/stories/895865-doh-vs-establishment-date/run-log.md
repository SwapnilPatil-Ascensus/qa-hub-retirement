# Run log — 895865 / 901235

| When | Run | Product | Installation | E / H under test | Plan | Onboarding id | Result | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-12-07 ~08:40 | G22-IK-01 | G2.2 Sales Portal | Startup (IK CoPilot fee-based) | — | 551240 | `a2a0b225-3b46-4387-91b3-3b34c6982fec` | Blocked / N/A | Path had no Employment Information hire-date screen. Do not reuse. |
| 2026-12-07 ~09:00 | G22-GRP-01 | G2.2 Essentials Group (Direct Sold, None fiduciary) | Startup | E=`12/02/2026` · H&lt;E=`12/01` · H=E=`12/02` · H&gt;E=`12/03` | **551242** | `451930dd-e398-468a-9f32-0f1426c52a4e` | **Pass** | Submission `6b16bb2a0422a96352e571e3`. Business `QA SWP 1207 DOH Group`. EIN `72-8891322`. ADDR `991 Hire Date Way, Harrisburg PA 17110`. Evidence `evidence/qa-g22-group/`. Stopped on Employees (no Review Submit). Not final — do not reuse. |
| 2026-12-07 ~13:45 | G2-BAML-01 | Group 2 BAML Group Startup | Startup | E=`12/02/2026` · H&lt;E=`12/01` · H=E=`12/02` · H&gt;E=`12/03` | **551283** | `81c1589f-3a29-46f1-9bf3-987d5c5acab9` | **Pass** | Submission `6b16fee3edf0c0f7e50f4c92`. Business `QA Hub DOH G2 BAML LLC`. EIN `72-8891330`. ADDR `100 Merrill Way, Charlotte NC 28202`. Evidence `evidence/qa-g2-baml/`. Stopped on Employees (no Review Submit). Not final — do not reuse. |

## Session notes

- 2026-12-07: Story pack created. Victory KB atlas not resumed.
- 2026-12-07 ~08:40: Opened G2.2 Sales Portal QA (`retsupport-qax`). Redirected to Unqork login. **Stopped for Swapnil SSO / Unqork Employee Login.**
- 2026-12-07: After login, IK CoPilot Startup path skipped hire-date screen → switched to Essentials Group Direct Sold Startup.
- 2026-12-07: Completed Business more info (E saved), Contacts, Payroll, Banking skip, Business Review → Employees.
- 2026-12-07: Employment Information validation: H&lt;E error exact message; H=E and H&gt;E no hire-date error. Console: `businessEstablishmentDate` / `hiddenEstablishmentDate` = `2026-12-02` aligned with UI.
- 2026-12-07 ~13:45: Group 2 BAML Group Startup — transferring=No, IRA never sponsored, related groups No/No/Non-union → Business E=`12/02/2026` → skipped Contacts/Payroll/Banking → Employees DOH matrix PASS. Model `hiddenEstablishmentDate`=`2026-12-02`.
- 2026-12-07: G2.2 Raymond James + One Digital 3(38) Advisor Sold still pending Outlook/start-mail handoff.
