# LogRocket retest — Group 2.2 + Sales Portal — 2026-12-01

Story **879035** · Task **887608**. QA only. Do not update TFS.

Full Sales Portal matrix this pass (not Startup-only):

| Id | Combination | Status |
| --- | --- | --- |
| **G22-A** | Ascensus IK · Direct Sold · Balance Forward · **Startup** · owner + spouse · template A Welcome | **Pass** · plan **549362** · LR Masked |
| **G22-B** | Ascensus IK · Direct Sold · Balance Forward · **Transfer** · template A Welcome | **Pass** · plan **549363** · LR Masked |
| **G22-C** | Ascensus IK · Direct Sold · **Daily** · **Startup** · Banking · Welcome | **Pass** · plan **549364** · LR Masked |

Offering key: `Dynamic:Ascensus`. Entry: QA Sales Portal on `retsupport-qax`.

## Verdict rule

- Masked / hatched / blank / Lorem = Pass for typed PII.
- Feedback Additional Comments cleartext or Lorem = observation OK (does not fail).

## Synthetic data (do not reuse)

| Combo | Business | EIN | Address |
| --- | --- | --- | --- |
| G22-A | QA SWP 1201 Ascensus G22 BF Startup | 72-8892101 | 77 Cedar Walk, Harrisburg, PA 17110 |
| G22-B | QA SWP 1201 Ascensus G22 BF Transfer | 72-8892102 | 88 Maple Court, Fort Washington, PA 19034 |
| G22-C | QA SWP 1201 Ascensus G22 Daily Startup | 72-8892103 | 99 Birch Road, Columbus, OH 43215 |

Sponsor: Swapnil Patil · swapnil.patil@ascensus.com · (714) 307-4266. OTP always via `Get-QaOtp.ps1` (SQL).

## Evidence folders

Per combo: `…-SalesPortal/`, `…-LogRocket/`, `…-Welcome/`.

## Deliverables

Always full `deliverables/` when done (HTML/DOCX/test plan/paste/images + LR links).
