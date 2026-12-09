# Group 2.2 + Sales Portal LogRocket retest — 2026-11-22

Story **879035** · Task **887608**. QA only. Do not update TFS.

## Combinations under test

| Id | Combination | Status |
| --- | --- | --- |
| **G22-A** | Ascensus IK Direct BF · Sales Portal · Startup · owner-only · no successor · template A Welcome | **Pass — packaged** |

Offering key: `Dynamic:Ascensus`. Valuation **Balance Forward** (Daily is a different product).

## Verdict rule (Paul / team)

- Masked / hatched / blank = Pass for typed PII.
- Feedback Additional Comments cleartext = **observation only** (does not fail).

## G22-A run record

| Field | Value |
| --- | --- |
| Sales Portal | Ascensus · Individual(k) · Balance Forward · Direct Sold · Startup |
| Sponsor | Swapnil Patil / swapnil.patil@ascensus.com |
| Start mail | `Set up your Individual(k) plan` · 2026-11-22 ~1:41 PM |
| OnboardingId | `a7459d20-6dfc-485e-a2a5-5a7ff18286b6` |
| Submission | `6b034dff3e90cd5be4fef3a1` |
| PlanId | **542650** (`Dynamic:Ascensus`) |
| Email OTP | Passed via `Get-QaOtp` (type 3) |
| Phone OTP | Passed via `Get-QaOtp` (type 1) — always pull from SQL |
| DocuSign | 4 Sign Here · Finish · `event=signing_complete` |
| You're all set | Yes · feedback Easy + comment · Close |
| Welcome | **Template A** confirmed · `Welcome to your Ascensus Individual(k) Plan` · 3:29 PM · client line `542650 QA SWP 1122 Ascensus G22 Startup` · Next Steps + both FW addresses · investment provider · no fax |
| LogRocket | [6-01a204e8-a6aa-747b-b150-2296e17e2002](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a204e8-a6aa-747b-b150-2296e17e2002/0) · Ascensus User · 3:18 PM · ~11:08 |
| Evidence | `evidence/Group22-Ascensus-IK-Direct-BF-Startup-SalesPortal/` · `…-LogRocket/` · `…-Welcome/` |
| Meeting pack | `../../meeting-2026-11-23/` (legend · stand-up · coverage matrix) |

## Field scrub (summary)

| Area | Result |
| --- | --- |
| Business / EIN / NAICS / dates | Masked (lorem / hatch) — Pass |
| Contact name / DOB / address | Masked — Pass |
| SSN (typed) | Empty in replay — note |
| Feedback Additional Comments | Cleartext — observation only |

## Entry

QA Sales Portal (Unqork). Sponsor sign-in: email OTP + phone OTP — both from `Get-QaOtp.ps1` (types 3 and 1). Cell `241159` only if SQL empty.

## Deliverables

`deliverables/` — HTML / PDF / DOCX + `comment-887608-group22-PASTE.md` for Swapnil to paste.
