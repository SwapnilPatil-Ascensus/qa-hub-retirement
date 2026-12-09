# Steps: 887607 Add employee popup retest (BAML Group), 2026-12-03

Synthetic data only. No card. No real SSN, account or password written to files. OTP read only in the browser (not saved).

1. Opened `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group` in the Cursor integrated browser. It loaded (the 08:43 to 08:46 hang did not repeat).
2. Sponsor sign-in: entered the email OTP one digit per box, then the phone OTP one digit per box. Typing the full code in one box was rejected ("6 digit OTP is expected").
3. Referral: Skip. Welcome, transfer, IRA (No), related-group questions answered.
4. Your Business: name "QA SWP 1203 BAML Group AddEmp", ADDR-10 (77 Summit Road, Pittsburgh, PA 15219), EIN 72-8891061, NAICS 541511, LLC, establishment 06/01/2015, tax year end 12/31. Saved.
5. Contacts: primary contact pre-filled. Payroll contact required, added (Swapnil Patil, test data). Limited trustee required, added ("Test Trustee", test data). Saved.
6. Payroll: Monthly, pay dates 12/15/2026 and 01/15/2027. Saved.
7. Banking: fee account 011000138 / 333555222 (Checking), contributions "same as fees". Saved.
8. Business review: Continue.
9. Employees: Add employees, Enter manually.
10. Add employee modal: Test Employee1203, SSN 900-12-3456, DOB 04/12/1985, 123 Test Ave, Pittsburgh, PA 15219, swapnil.patil+emp1203@ascensus.com, Active, DOH 01/05/2024, Non-Key, Non-HCE. Add employee clicked once. Row saved (`Employee1203, Test XXX-XX-XXXX 04/12/1985`).
11. Stopped before the final Submit. Plan design, effective date, review and signature not walked.
12. LogRocket (smallbusinessonboarding-qa): found session `6-01a23c3b-fdd1-7332-9e58-f7505ea4ab11` (9:08:14 AM, baml User). Checked the email OTP step (masked), the Add employee modal (all filled fields hatched) and the saved row (hatched). No cleartext.
13. Captured four LR screenshots into `images/`. Live modal screenshot not available (the page could not be reopened after navigation).
