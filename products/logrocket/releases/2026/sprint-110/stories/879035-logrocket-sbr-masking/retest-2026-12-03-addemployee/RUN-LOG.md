# Run log - Add employee popup retest - 2026-12-03

## Update (later, same day): walk completed, LR checked

The BAML Group link loaded after the portal fix (the user said "looks like its working now"). The earlier BLOCKED record below is kept for history.

- Onboarding `56220d75-1658-4c6a-8f35-0f0d500312a6` (BAMLDailyGroup, created ~9:07 AM ET). Business "QA SWP 1203 BAML Group AddEmp", address ADDR-10 (77 Summit Road, Pittsburgh, PA 15219).
- Steps walked: email OTP (typed per box), phone OTP, referral (Skip), welcome, transfer, IRA (No), related-group questions, Your Business (EIN 72-8891061, NAICS 541511, LLC, establishment 06/01/2015, tax year end 12/31), Contacts (primary pre-filled; payroll contact and limited trustee added, both required), Payroll (Monthly, 12/15/2026 and 01/15/2027), Banking (fee account 011000138 / 333555222 Checking; contributions "same as fees"), Business review (Continue), Employees (Enter manually).
- Add employee modal reached and filled with synthetic data: name Test Employee1203, SSN 900-12-3456 (area 900), DOB 04/12/1985, 123 Test Ave, Pittsburgh PA 15219, work email swapnil.patil+emp1203@ascensus.com, status Active, DOH 01/05/2024, Non-Key, Non-HCE. Clicked Add employee once. The row saved as `Employee1203, Test XXX-XX-XXXX 04/12/1985`.
- Did NOT click the final Submit. Plan design, effective date, review and signature not walked (not part of the Add employee retest).
- Other popups (Edit, Delete, Upload new file) and feedback were not run in this pass.

### LogRocket (smallbusinessonboarding-qa)
- Session `6-01a23c3b-fdd1-7332-9e58-f7505ea4ab11` (baml User, 12/3/2026 9:08:14 AM, Electron, 11:36 long).
- Email OTP step: masked (Lorem placeholder in the box). Pass.
- Add employee modal (replay 11:05): every filled field is hatched (first, middle, last, SSN, DOB, address 1 and 2, city, state, ZIP, work email). SSN box shows only the app mask `XXX-XX-XXXX`. Pass. No cleartext.
- Saved employee row (replay 11:29): status, name, SSN and DOB all hatched. Pass. No cleartext.
- Not verifiable from our side: the LR Network tab request bodies (not checked in this pass).
- Live Unqork page: could not reopen the employees page after navigating away in the same tab ("Requested workflow is not part of the application"), so there is no live screenshot of the modal. Live read-backs were taken by DOM read (values and saved row text) and are in the RUN-LOG above.

### Verdict
Add employee modal and saved row: LR Masked (Pass) for the fields checked. No cleartext found in the replay. Developer note: none.

---

## Earlier record (BLOCKED, kept for history)

Story 879035 / task 887607 (Group 2). Goal: retest the Add employee modal (Fail 22 Nov, plan 542649) via `secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group`, no card.

## Result: Not tested. Do not report Pass or Fail.

| Time (ET) | Browser | Step | Outcome |
| --- | --- | --- | --- |
| ~8:43 | Cursor browser | BAML Group initialize | "Hang tight" spinner, never moves, no Unqork redirect, no error text. Waited about 60 s |
| ~8:44 | Cursor browser | Reload, same link | Same spinner (about 60 s) |
| ~8:45 | Cursor browser | Control: BAML IK initialize (passed 12-01) | Same spinner, so not Group-specific |
| ~8:46 | Edge (tester's) | BAML Group initialize | Same spinner (about 45 s) |

- Page loads `onboardingHub/negotiate` (HTTP 200) and then waits; nothing after it.
- Read-only SQL on `Msvc_Onboarding`: no new Onboarding row after any of the four tries (latest BAML Group row is from 12-02 ~11:13 AM ET). So the portal is not creating the onboarding. This differs from 12-02 (row created, then Unqork SSO error).
- Stopped after four tries at the same step. Nothing was typed. No sign-in prompt, no 53003.
- Seen in DB, not used: a ShareBuilderDailyGroup onboarding, plan 549996, created 12-02 ~9:28 PM ET by someone else. No link for it, not ours.

## Next
Ask the portal / QA platform owners why `baml/initialize` hangs after `negotiate` (SignalR hub). When it returns an onboarding, walk sponsor, OTP (Get-QaOtp.ps1), business, bank (fixture), Add employee modal, other popups, feedback; then review LogRocket.
