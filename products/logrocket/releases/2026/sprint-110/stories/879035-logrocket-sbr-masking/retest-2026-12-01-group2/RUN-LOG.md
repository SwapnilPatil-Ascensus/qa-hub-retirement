# Run log — Group 2 — 2026-12-01

## Focus

1. ~~ShareBuilder Group Add employee~~ — **blocked** (Safe Harbor purchase needs credit card; no test card). Docs note: SoloK Plus is the no-card path.
2. **BAML Individual(k)** via Product Links QA — `secure-qa` → `retsupport-qax` (not Dev / not PRO).
3. **ShareBuilder SoloK Plus** via QA partner-site simulator (no card).

Source: SharePoint DOE Product Links · local `Docs\DOE-LINKS-DEV-QA-PRO.md` · `Open-QaApp.ps1 -Group 2`.

## ShareBuilder Group attempt (stopped)

| Field | Value |
| --- | --- |
| Business | QA SWP 1201 SB Group AddEmp |
| Entry | https://portal-p1.sharebuilder401k.com/Company/WithEmployees |
| Stopped at | Payment Information ($495 setup) — no test card |
| Note | Wrong product for no-card path; SoloK Plus avoids CC |
| Add employee retest | **Deferred** |

## ShareBuilder SoloK Plus (QA)

| Field | Value |
| --- | --- |
| Entry | https://retsupport-qax.unqork.io/app/partner-site |
| Host check | **retsupport-qax** |
| Business | QA SWP 1201 SB SoloK |
| Plan type | Individual(k) · transfer No · Safe Harbor No |
| Purchase | **Success** · submission `6b0ef7defad1b764c064047b` |
| Partner Redirect URL | empty after OK — waiting welcome email / onboarding link |
| Plan / LR | _(pending)_ |

Evidence: `evidence/Solo/00-partner-site-filled-QA.png`, `01-purchase-success-QA.png`.

## BAML IK — abandoned first attempt

| Field | Value |
| --- | --- |
| Onboarding id | `672145a7-1e09-42e9-87f5-b4b243c5b208` |
| Stopped | Phone SMS OTP (before SQL OTP rule clarified) |
| Note | Abandoned; do not use for LR verdicts |

## BAML IK restart (QA) — OTP from SQL — **COMPLETE**

| Field | Value |
| --- | --- |
| Entry | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik |
| Host | secure-qa → **retsupport-qax** |
| Onboarding id | `1542e31d-0165-4c9f-aa6b-0bd22effca0c` |
| Submission | `6b0ef8f2d4b965d5fd69c513` |
| Business | QA SWP 1201 BAML IK · EIN 72-8891043 · NAICS 541511 |
| OTP source | `Get-QaOtp.ps1` / `Msvc_Onboarding` on `RDRE1-QDBBEC02,5100` (not email/SMS) |
| Restarted | ~11:42 AM EST 1 Dec 2026 |
| UI | **Complete** — DocuSign signed · You're All Set · feedback Easy + comment |
| LR list name | **baml User** (not business name) |
| LogRocket Tab 2 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23271-9c90-7fc6-a92c-271590f55f36/0/2e258f7e-8946-4bbf-9756-819172682ad3 |
| LR scrub | **Pass** — owner/spouse SSN·DOB·address, bank routing/account, feedback = Masked (Lorem/hatch) |
| Deliverables | `deliverables/` full pack + paste `comment-887607-retest-2026-12-01-PASTE.md` |

### LR evidence files

- `09-LR-owner-SSN-DOB-address-MASKED.png`
- `12-LR-spouse-SSN-DOB-address-MASKED.png`
- `10-LR-bank-routing-account-MASKED.png`
- `11-LR-feedback-comments-MASKED.png`

## Blockers (remaining)

- ShareBuilder Group Add employee: no QA test card.
- SoloK: waiting Ascensus Set-up / redirect link after purchase Success.
