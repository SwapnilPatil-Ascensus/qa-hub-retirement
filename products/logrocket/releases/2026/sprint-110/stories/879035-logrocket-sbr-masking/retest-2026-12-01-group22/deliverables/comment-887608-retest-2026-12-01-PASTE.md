# Paste comment — Task 887608 (Group 2.2 + Sales Portal retest 1 Dec 2026)

Not posted by the agent. Parent **879035** stays open. Paste into TFS task **887608**.

---

## Summary

Group 2.2 Sales Portal LogRocket retest completed **1 December 2026** in QA project **smallbusinessonboarding-qa** (`retsupport-qax`, style Ascensus, offering `Dynamic:Ascensus`).

**Full matrix run (not Startup-only):**

| Id | Flow | Plan | UI | Welcome | LR |
| --- | --- | --- | --- | --- | --- |
| G22-A | Ascensus IK Direct BF **Startup** (+ spouse Jane) | **549362** | Pass | Template A · 1:24 PM | Pass (Masked) |
| G22-B | Ascensus IK Direct BF **Transfer** (+ spouse Jane) | **549363** | Pass | Template A · 1:39 PM | Pass (Masked) |
| G22-C | Ascensus IK Direct **Daily Startup** (+ spouse Jane + Banking) | **549364** | Pass | Welcome · 2:05 PM (beneficiary + Musto video; no Next Steps/FW block) | Pass (Masked) |

OTP from QA SQL (`Get-QaOtp.ps1`), not email/SMS. Daily Banking used approved QA Bank of America fixture (routing/account not written here).

**LogRocket overall: Pass.** EIN/NAICS, owner SSN, address/Traditional account, and Daily banking routing/account show Masked (Lorem / hatch / XXX). No cleartext PII on scrubbed screens.

One Electron session covers all three flows:  
https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a232cb-ad63-7e77-b1df-81b738074535/0

## Package

`releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/retest-2026-12-01-group22/deliverables/`

Next: IST (889913).
