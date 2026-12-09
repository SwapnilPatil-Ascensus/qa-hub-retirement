# LogRocket retest — Group 2 — 2026-12-01

Story **879035** · Task **887607**. Retest record for Group 2 QA masking.

| Field | Value |
| --- | --- |
| Primary (done) | **BAML Individual(k)** — UI + LR Pass |
| Deferred | ShareBuilder Group Add employee — needs test card at Payment |
| Partial | ShareBuilder SoloK partner-site — purchase Success; welcome/LR pending |
| Entry (QA only) | `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik` → Unqork `retsupport-qax` |
| Never | Dev (`retsupport-devx`) · PRO (`secure.ascensus.com` / `retsupport.unqork.io`) |
| QA project | `smallbusinessonboarding-qa` |
| Tester | Swapnil Patil |
| OTP | Always SQL `Get-QaOtp.ps1` |

## BAML IK result

| Item | Value |
| --- | --- |
| Business | QA SWP 1201 BAML IK |
| Onboarding | `1542e31d-0165-4c9f-aa6b-0bd22effca0c` |
| Submission | `6b0ef8f2d4b965d5fd69c513` |
| LR (Tab 2) | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23271-9c90-7fc6-a92c-271590f55f36/0/2e258f7e-8946-4bbf-9756-819172682ad3 |
| Verdict | **Pass** — owner/spouse SSN·DOB·address, bank, feedback Masked |
| Pack | [`deliverables/`](deliverables/) |

## Evidence folders

| Folder | Use |
| --- | --- |
| `evidence/BAML-IK/` | Primary — UI walk + LR Pass shots |
| `evidence/Solo/` | SoloK partner-site purchase |
| `evidence/ShareBuilder-Group-AddEmployee/` | Empty — deferred |

## Status

| Step | Status |
| --- | --- |
| BAML IK DOE walk | Done |
| BAML IK LogRocket scrub | **Pass** |
| Deliverables | **Done** |
| ShareBuilder Group Add employee | Deferred |
| SoloK welcome / LR | Pending |
