Group 2.2 / Sales Portal LogRocket masking retest — 2026-11-22 (QA only)

**Overall G22-A: Pass** for typed PII (business name/address, EIN/NAICS/dates, contact name/DOB/address — masked or hatched). SSN typed but empty in replay — developer note (same Ascensus BF pattern as Group 1). Feedback Additional Comments cleartext is an **observation only** (same as G1/BAML/ShareBuilder; Paul: acceptable — does not fail the combo).

**Entry:** QA Sales Portal → Ascensus Individual(k) · Balance Forward · Direct Sold · Startup (`Dynamic:Ascensus`).

**Combination**
1. **G22-A** — Ascensus IK Direct BF Startup · owner-only · no successor · template A Welcome expected
   - Business: QA SWP 1122 Ascensus G22 Startup
   - Plan **542650** · Complete / DocuSign `signing_complete`
   - Onboarding `a7459d20-6dfc-485e-a2a5-5a7ff18286b6`
   - Submission `6b034dff3e90cd5be4fef3a1`

**LogRocket:** https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a204e8-a6aa-747b-b150-2296e17e2002/0 (Ascensus User · 3:18 PM EST · ~11:08)

**Welcome:** Template A confirmed (3:29 PM) — Next Steps + both Fort Washington addresses · investment provider · no fax.

Package: `retest-2026-11-22-group22/deliverables/` (HTML / PDF / DOCX). OTP via `Get-QaOtp.ps1` types 3 + 1 (codes not in docs).
