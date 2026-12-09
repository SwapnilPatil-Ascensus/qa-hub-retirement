# Observations — 895865

## 2026-12-07 (G2.2 Group execution)

1. **G2.2 Essentials Group Startup Pass** on plan **551242** (`QA SWP 1207 DOH Group`). E=`12/02/2026`. H&lt;E / H=E / H&gt;E all behaved per rule. Exact error copy unchanged.
2. **IK CoPilot Daily Fee Based Startup (551240)** never showed Employment Information Date of hire — not a valid path for this story. Use Essentials Group (or another IK product that has the hire-date field).
3. Early hash-jump to Employees left `hiddenEstablishmentDate` empty until Business more info was saved via the normal Continue path. Validation needs that hidden field populated.
4. Parent epic is **Group 2.2**, but AC still requires **Group 2** Startup — **Pass** on BAML Group plan **551283** (see afternoon note).
5. Dev Testing shots remain useful baselines on DEVX; QA shots are under `evidence/qa-g22-group/`.

## 2026-12-07 afternoon (Group 2 BAML)

1. **BAML Group Startup Pass** on plan **551283** (`QA Hub DOH G2 BAML LLC`, EIN `72-8891330`). Same E=`12/02/2026` matrix as Essentials: H&lt;E error; H=E / H&gt;E allowed. Evidence `evidence/qa-g2-baml/`.
2. Pre-onboarding for Startup: Transferring = No; never sponsored SIMPLE IRA; controlled group No; other plan No; Non-union.
3. `hiddenEstablishmentDate` / `businessEstablishmentDate` in Angular submission = `2026-12-02` while DOM hidden input can still look empty — trust submission scope for alignment check.
4. **Still open:** G2.2 Raymond James + One Digital 3(38) Advisor Sold (Outlook start-mail). Sales Portal RJ form was filled earlier (`evidence/qa-g22-rj/00-sales-portal-filled-rj.png`).

## 2026-12-07 (planning)

1. Parent epic is **Group 2.2**, but AC text says **all Group 2 and Group 2.2**. Plan covers both; Swapnil limited this pass to **Startup only**.
2. Dev Testing screenshots are on **`retsupport-devx`**, not QAX. QA must re-prove on QA hosts after promotion **901232** (Done in TFS).
3. Error message text still says “cannot be **before**” even when the old bug blocked **equal**. After the fix, equal should not show that message; before still should.
4. Prior Bug **840868** addressed Group Plans / Employee Upload equal-hire. Confirm with Swapnil whether upload is in or out for 895865.
5. No TFS attachments on the work items themselves; images lived in the **901230 discussion** HTML. Saved under `evidence/dev-testing/`.
