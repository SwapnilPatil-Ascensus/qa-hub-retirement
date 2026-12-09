# Field atlas — Group 1 Ascensus Direct Level Comp Individual(k) (QA)

Offering key: `AscensusDailyLCIk` · Open: `.\products\doe\Open-QaApp.ps1 -Group 1 -App AscensusLC`

Walked 2026-12-04 evening → 2026-12-05 early AM (KB overnight). Startup path (transfer = **No**). Landing title: **Daily Level Comp 50 Individual(k)** — advisor SLA ~5 business days assuming a **Common Remitter Agreement** is in place; sponsor Welcome shows **up to ten business days**.

## Run identity

| Field | Value |
| --- | --- |
| Plan id | **550735** |
| Onboarding | `57dd691c-0734-4eba-8395-80b10f39b4c1` |
| Submission | `6b13616e04a2a1493d31c099` |
| Offering | `AscensusDailyLCIk` |
| Business (sponsor) | QA KB Level Comp Press |
| Plan name (Adoption Agreement) | QA KB Level Comp Press IK Plan |
| Path | Startup (existing IK transfer = No) · solo owner |
| ADDR | ADDR-20 · 970 Level Comp Way · Harrisburg PA 17110 |
| Sponsor EIN | `72-8891318` (reserved) |
| Dealer / payment EIN | `72-8891319` (reserved) |
| Envelope | `64fe279b-bc7e-8d86-80eb-c83e5cc40404` |
| Effective date | `01/01/2026` |
| DB | **Final / Complete** · 5 docs (Get-QaPlanStates 2026-12-05) |

## Landing fees (seen live)

| Fee | Amount |
| --- | --- |
| One-time setup | $125 |
| 1st participant annual | $425 |
| Each additional | $150 |
| Participant asset-based | **0.07%** |

Landing FAQ also lists **payment method for your fees** (same as Daily FB).

## End-to-end flow

```mermaid
flowchart TB
  L[Landing CRD / name / email] --> F[Firm Information · Branch + Rep ID]
  F --> D[Dealer info CRD]
  D --> C[Client business]
  C --> T{Transfer existing IK?}
  T -->|No| FL[Fund list AAARX + default]
  FL --> AS[Finish → You're all set]
  AS --> Mail[Setup mail to sponsor]
  Mail --> BYS[Before you start · no OTP]
  BYS --> Biz[Business Information]
  Biz --> Part[Participant Details · About you]
  Part --> Skip[Skip successor]
  Skip --> FundIntro[Funding intro]
  FundIntro --> ACH[Contribution ACH]
  ACH --> Rk{Invoice me / Pay from assets}
  Rk -->|Invoice| Almost[Almost done → Let's do it]
  Almost --> Ack[Employer Acknowledgment]
  Ack --> DS[Sponsor DocuSign packet]
  DS --> Hang[Hang tight / signing_complete]
  Hang --> W[Welcome Template B · ~10 biz days]
```

Sponsor stepper UI labels: **Business Information** → **Participant Details** → **Funding** → **Acknowledgement & Signature**.

## Values used (synthetic) — advisor firm

| Screen | Fields |
| --- | --- |
| Landing | Advisor CRD `6249274` · Swapnil Patil · swapnil.patil@ascensus.com |
| Firm | Business **QA KB Level Comp Advisors** · Branch `001` · Rep ID `1001` · CRD `6249274` · 970 Level Comp Way · Harrisburg PA 17110 · (714) 307-4266 |
| Dealer | Dealer CRD `7310482` · EIN `72-8891319` · 971 Dealer Way |
| Client | Swapnil Patil · **QA KB Level Comp Press** · same ADDR-20 · same email/phone |
| Transfer | **No** |
| Fund list | Ticker mode · add **AAARX** (American Century Strat Allc: Agrsv R) · default AAARX. Level Comp lineup is **Ascensus Level Compensation 50bps** R-shares — **VFIAX not in list** |
| Tell us more (advisor) | Est `01/15/2018` · Tax YE `12/31` · EIN `72-8891318` · NAICS `511130` · LLC |

## Values used — sponsor spine

| Screen | Fields |
| --- | --- |
| Before you start | **No OTP** · Continue |
| About yourself | SSN `900-66-7799` · DOB `05/12/1983` (store ISO `1983-05-12`) · email prefilled · **same as business address** |
| Successor | **Skip** |
| Contribution ACH | Routing `011000138` · Account `333555222` · **Checking** · bank resolves **BANK OF AMERICA, N.A.** |
| RK fee payment | **Invoice me** |
| Acknowledgment | Check authorized representative → Continue |

## Sponsor DocuSign packet (Daily Level Comp)

| PDF | Required Sign Here |
| --- | --- |
| 3101 Adoption Agreement | 1 (page 5) |
| 10531 401(a) Custodial Agreement | 2 (page 10 — Employer + Trustee) |
| Recordkeeping Service Agreement - AscensusDailyLCIK | 1 (page 6) |
| ACH Authorization Form for Plan Contributions | 1 (page 2) |

Click every **Required - Sign Here** → **Finish** → **Ready to Finish?** → Unqork returns with `event=signing_complete`. Feedback modal: Cancel.

Plan id on Adoption Agreement: **550735**. Envelope: `64fe279b-bc7e-8d86-80eb-c83e5cc40404`.

## Differences vs Ascensus Daily Fee Based

| Topic | Daily Fee Based | Daily Level Comp |
| --- | --- | --- |
| Offering | `AscensusDailyFBIk` | `AscensusDailyLCIk` |
| Landing title | Direct Fee Based | **Daily Level Comp 50** + Common Remitter note |
| Firm form | Dealer CRD block | **Branch number + Rep ID** required, then dealer CRD page |
| Fund lineup | Includes VFIAX etc. | **Ascensus Level Compensation 50bps** R-share list (no VFIAX) |
| After fund list | Fee collection / payment / **advisor DocuSign** | **Finish → You're all set** (no advisor fee/payment/DocuSign) |
| Sponsor DocuSign | Fee Options + ACH Advisor + 3101 + ACH Contrib + 10531 + RK DailyFB | **3101 + 10531 + RK AscensusDailyLCIK + ACH Contrib** (no Fee Options / ACH Advisor) |
| Welcome SLA copy | Template B | Template B · **up to ten** business days |

## Screenshots

Folder: `screenshots-ascensus-daily-lc/`

| # | File | Screen |
| --- | --- | --- |
| 01 | `01-landing.png` | Landing Get started + fees |
| 02 | `02-firm-info.png` | Firm Information · Branch + Rep |
| 03 | `03-dealer-info.png` | Dealer info |
| 04 | `04-client-business.png` | Client business |
| 05 | `05-transfer-question.png` | Transfer existing IK? No |
| 06 | `06-fund-list-aaarx.png` | Fund list AAARX |
| 07 | `07-advisor-all-set.png` | You're all set / Finish |
| 08 | `08-sponsor-before-you-start.png` | Sponsor Before you start · no OTP |
| 09 | `09-sponsor-about-yourself.png` | Tell us more about yourself |
| 10 | `10-sponsor-successor-skip.png` | Successor optional · Skip |
| 11 | `11-sponsor-funding-intro.png` | Funding intro |
| 12 | `12-sponsor-bank-funding.png` | Contribution ACH filled |
| 13 | `13-sponsor-rk-fee.png` | RK fee · Invoice me |
| 14 | `14-sponsor-almost-done.png` | Almost done → Let's do it |
| 15 | `15-sponsor-ack.png` | Employer Acknowledgment |
| 16 | `16-docusign-review-continue.png` | DocuSign Review and continue |
| 17 | `17-docusign-signing.png` | Signing tags |
| 18 | `18-sponsor-welcome-feedback.png` | Feedback modal on Welcome |
| 19 | `19-sponsor-welcome.png` | Welcome Template B |

## Automation notes (QA)

- Angular `ui-select` for State / dealer: use `uiSelect.select('PA')` style helpers.
- Masked EIN/SSN/DOB: prefer React `setExternalSubmissionValue` (string EIN, not nested object).
- Prior-plan / establishment date: if Continue blocked by fgTesting maxdate / “Invalid date”, reset establishment to `01/15/2018` + ISO then Continue.
- Fund search on LC: `$select.activate()` + search ticker (not VFIAX).
- Mimecast TTP on Get started mail: unwrap once; **never store `authString`**.
- Preferred ACH: Bank of America routing `011000138` + account `333555222` (Checking).
