# Manual steps — 901461 Dual Document Issue

QA recreate steps and the production checkout Swapnil runs at noon on 2026-12-10. The agent does not open production.

## Scope

- Group 2 and Group 2.2 **group** 401(k) Startup plans.
- Plan year end / tax year end **12/31**.
- Today is inside the 35 days before plan year end.
- Stop before Review Submit unless a document check is required. Document output is the original defect surface.

## Shared setup

1. Start a Group Startup plan. Use a new business name, a new EIN, and a new address.
2. Tax year end **12/31**. Establishment date before the plan start.
3. Complete Business, including payroll contact and limited trustee.
4. Complete Eligibility: age 21, service 3 months, entry Immediate, current employees eligible Yes. Do not skip Eligibility.
5. Auto-enrollment **No**.
6. Set the Safe Harbor choice for the case.
7. Profit sharing Salary Proportionate (Pro Rata). First year compensation Plan Year Comp. Vesting Immediate.
8. Plan options: loans Yes, hardship Yes, in-service No.
9. Continue from Plan Design Review to Effective Date.
10. On Review, do not click Submit unless the checkout needs the generated document.

## Case 1 — Safe Harbor Yes, Match

1. Safe Harbor **Yes**. Type **Basic Match**.
2. Open **Choose the recordkeeping effective date**.
3. Confirm the sentence: “Because your plan year ends within 35 days, the earliest you can elect for a safe harbor match contribution is the first day of the following plan year, as indicated.”
4. Confirm the default choice is **January 1, 2027**.
5. Choose a different date and enter a date earlier than 1/1/2027, for example 12/28/2026. Save and continue.
6. Expected: the date is rejected and an error is shown. QA on 2026-12-10: the date was rejected, and no error message was visible.
7. Select **January 1, 2027**. Confirm `dualDocument` = **No**.
8. On **Choose the plan effective date**, select Recordkeeping effective date. Plan effective date should be 2027-01-01.

Repeat the screen check for Enhanced Match 4%, 5%, and 6% when time allows. Those types were not run in QA on 2026-12-10.

## Case 2 — Safe Harbor Yes, NonElective

1. Safe Harbor **Yes**. Type **NonElective 3%**.
2. Confirm the 35-day sentence is absent.
3. Confirm the default date is 7 days from the checkout date. On 2026-12-10 that date is **December 17, 2026**.
4. Select a date before 1/1/2027. A “Safe harbor timing rules for new plans” modal may appear. Close it and continue.
5. Confirm `dualDocument` = **Yes**.
6. Select **First day of the plan year**. Confirm `planEffectiveDateNew` is **1/1/2026**, not 1/1/2027.
7. If documents are generated, confirm the plan is Safe Harbor and the plan effective date is not a 2027 Traditional 401(k) document.

## Case 3 — Safe Harbor No

1. Safe Harbor **No**.
2. Expected: the same recordkeeping screen as Case 2, with no 35-day sentence and a default date 7 days from today.
3. After a date is selected, expected `dualDocument` = **No**.
4. QA on 2026-12-10, plan 562229: date choices did not appear. Save and continue showed “We need more information to help you decide an effective date for the plan. Please complete the business information section and then revisit the effective date.” Record the production result the same way if the screen is empty.

## What to record

- Plan id, business name, Safe Harbor choice, and the dates shown.
- Whether the 35-day sentence is visible.
- Whether a date before 1/1/2027 is blocked, and whether an error message is visible.
- `dualDocument` after the date selection.
- `planEffectiveDateNew` after First day of the plan year on the NonElective path.
- Screenshot of each recordkeeping screen and of any error or warning.
