# Paste comment — Task 887607 (Group 2 BAML retest)

Not posted by the agent. Parent **879035** stays open. Paste into TFS task **887607**.

---

## Summary

Retest completed 20 November 2026 in QA project **smallbusinessonboarding-qa**. BAML Individual(k) was run end to end on a **restart** after an earlier DocuSign prepare hang. Acceptance: **masked / blank / hatched = Pass**; **cleartext = Fail**.

**Fail:** Feedback Additional Comments is cleartext on the completed BAML restart (same defect as Group 1 G1-A).

**Pass (reviewed):** Owner page fields masked; Funding routing/account inputs masked (including after typed QA bank fixture on restart); phone OTP choice shows last-four only (product question Q5).

ShareBuilder / Group 2.2 is **not** in this comment (parked for next pass / task 887608).

Full HTML record: `retest-2026-11-20/deliverables/Retest-2026-11-20-Group1-Group2-LogRocket.html`

## Plans

| Attempt | Plan | Onboarding | Result | LogRocket |
| --- | --- | --- | --- | --- |
| Abandoned (OTP) | 542643 | `3b7225a0-5976-41e9-88f3-f96e3ca97602` | Do not continue | — |
| Resume hang | 542644 | `f84cebef-48d4-45cf-a84a-9794f2c45d70` | Funding OK; DocuSign “Preparing the documents” hung. Do not continue | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb35-ed98-77c3-9836-d6c22c400525/0 and https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb64-46a3-790b-adb7-904b44edfde9/0 |
| **Restart e2e** | **542646** | **`f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4`** | You're all set + DocuSign signed. DB blank / 3 docs at close of day (not Final like Group 1) | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb92-f651-7385-836d-9ea736122cec/0 |

OTP: phone ending 4266 + `Get-QaOtp.ps1` / Msvc_Onboarding OTP table. Codes not saved in story docs. Bank fixture: tester routing list + ShareBuilder QA test account (Checking).

## Findings (Group 2 BAML)

- **Fail:** Feedback Additional Comments cleartext (restart session ~30:31).
- **Pass:** Funding contributions routing/account masked after type (Lorem + hatch).
- **Pass:** Owner page masked (earlier session).
- **Note:** Phone OTP destination shows `***-***-4266` (last four). Confirm with Matt (Q5).
- DocuSign prepare hung once on resume (542644); fresh initialize completed.

## Evidence location

`retest-2026-11-20/evidence/LR-session-6-01a1fb92-f651/`, `LR-session-6-01a1fb35-ed98/`, `LR-session-6-01a1fb64-46a3/`, and `G2-A-baml-ik/`. No OTP, token, SSN value, or account number transcribed in comments.
