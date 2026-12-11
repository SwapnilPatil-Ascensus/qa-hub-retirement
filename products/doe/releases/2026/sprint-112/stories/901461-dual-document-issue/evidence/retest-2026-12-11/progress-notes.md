# Dec 11 progress notes (no secrets)

Plan 563325, onboarding 0209d2f0-15af-4083-9f06-517cef0712db, submission 6b1c378aedf0c0f7e5126d69. BAML Group. Tax year end 12/31. priorSimple never sponsored.

## Regular combinations

- Basic Match: 35-day sentence, earliest 1/1/2027, January 1, 2027 and Choose a different date. Date 12/23/2026 stays. Before-2027 error not visible. Date 01/08/2027 stored, Save and continue stayed. January 1, 2027 advanced. dualDocument No. First day of the plan year set planEffectiveDateNew 2027-01-01.
- Enhanced Match 4%, 5%, and 6%: same 35-day screen. Enhanced Match 4% date 12/19/2026 stayed, error not visible.
- Safe Harbor No, discretionary match Yes, after Match: December 18, 2026 and Choose a different date, not stuck to January 1, 2027. Custom 12/23/2026 accepted and stayed. Default December 18 advanced. dualDocument No. First day set planEffectiveDateNew 2026-01-01.
- NonElective 3% after Safe Harbor No: December 18, 2026, no 35-day sentence. Custom 12/23/2026 stayed. Default December 18 advanced. dualDocument Yes. First day set planEffectiveDateNew 2026-01-01.
- NonElective 4%: December 18, 2026, no 35-day sentence.
- Safe Harbor No, discretionary match calculation No: December 18 advanced. dualDocument stayed Yes. First day left planEffectiveDateNew 2027-01-01.
- Safe Harbor No, discretionary match Yes, after NonElective: December 18 advanced. dualDocument stayed Yes. First day left planEffectiveDateNew 2027-01-01. Timing modal appeared.
- NonElective 5%: December 18, 2026, no 35-day sentence. Timing modal appeared. Default December 18 advanced. dualDocument Yes. First day left planEffectiveDateNew 2027-01-01.
- NonElective 6%: December 18, 2026, no 35-day sentence. Default December 18 advanced. dualDocument Yes. Recordkeeping effective date shortcut set planEffectiveDateNew 2026-12-18. dualDocument remained Yes.
- Return to Basic Match after NonElective: 35-day sentence returned. January 1, 2027 was unchecked. Saving January 1, 2027 set dualDocument No and finalEffectiveDate 2027-01-01. First day set planEffectiveDateNew 2027-01-01.

## SIMPLE / priorSimple regression (plan 563327)

- Business QA SWP 1211 DualDoc Simple, EIN 72-8891409, address 145 Dual Doc Way. Onboarding 2845154e-7d81-40e8-95aa-3061bf2c5e98, submission 6b1c40ac0422a96352e8f205.
- priorSimple stored as: Yes, a SIMPLE IRA is being terminated to be replaced with this safe harbor (confirmed in submission preOnboardingData / onboardingData).
- Contacts, payroll Bi-Weekly 12/18/2026 + 01/01/2027, banking fee+contrib completed, eligibility 21 / 3 months / Immediate / waiver No.
- Employees manual add was flaky (HCE options slow to load; form reset on Add); navigated forward to eligibility then Contribution Elections without a saved employee.
- Contribution Elections observation (Ian hard-stop expectation): with priorSimple = replace-with-SH, `safeHarborContribution` still offered both Yes and No, and selecting No was accepted in the UI (No opted into discretionary-match path). This does not match Ian’s note that SH is required and the client cannot opt out.
- After a CDP select attempt polluted select values to `?`, Contribution Elections became invalid/hidden; page reload surfaced an Unqork Error dialog. Portal re-init also showed Error. Session recovery needed before finishing Effective Date / DocuSign on this plan.
- Effective Date hard-stop / dual-document interaction for this priorSimple path: not yet observed (blocked after Contribution Elections form corruption / session error).
- Off-calendar tax year end window (Ian 10/2–11/25 / Erik less-than-3-months more-than-35-days): not walked yet.
