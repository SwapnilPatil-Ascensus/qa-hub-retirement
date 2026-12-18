# RAV-G22-COMBO-07-grp-rj-adv-fb-startup — Group · Raymond James · Advisor Sold · Fee Based · Startup

| Field | Value |
| --- | --- |
| **Area** | DOE Group 2.2 Sales Portal |
| **Portal** | https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 |
| **Selection** | Group, partner Raymond James, Advisor Sold, Fee Based, Startup |
| **Priority** | P1 combination |
| **Last run** | _not run_ |

## Preconditions

- Execute shared step **Sales Portal QA sign-in** (TFS) or sign in per team vault.
- Unique business name and EIN for this combination.

## Test data

Use synthetic persona: advisor CRD 6249274, dealer CRD 7310482, phone (714) 307-4266, ACH 011000138 / 333555222.

## Steps

1. **Action:** Set portal cascade to: **Group, partner Raymond James, Advisor Sold, Fee Based, Startup**.  
   **Expected:** Dependent fields enable; no validation error.

2. **Action:** Fill advisor and sponsor business required fields; **Generate welcome email**.  
   **Expected:** UI confirms email sent.

3. **Action:** Verify Outlook message subject/body matches plan type + installation.  
   **Expected:** Copy differs from other combinations in matrix.

4. **Action:** Open advisor link from mail; stop after **advisor landing** loads (dual OTP) unless doing full disposable walk.  
   **Expected:** RJ dealer naming; unique business QA SWP {date} G22 FeeForm RJ.

## Pass criteria

Portal cascade accepted; email matches combination; advisor entry reachable.

## Expected vs actual (on run)

| Step | Expected | Actual | Pass |
| --- | --- | --- | --- |
| 1 | Cascade saves | | |
| 2 | Email sent | | |
| 3 | Mail copy | | |
| 4 | Advisor landing | | |
