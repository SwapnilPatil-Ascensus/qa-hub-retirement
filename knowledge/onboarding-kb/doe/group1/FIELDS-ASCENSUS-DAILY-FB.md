# Field atlas — Group 1 Ascensus Direct Fee Based Individual(k) (QA)

Offering key: `AscensusDailyFBIk` · Open: `.\products\doe\Open-QaApp.ps1 -Group 1 -App AscensusFB`

Walked 2026-12-04 evening → 2026-12-05 early AM (KB overnight). Startup path (transfer = **No**). Advisor signs DocuSign **before** sponsor mail (unlike Balance Forward). Sponsor completes Funding + second DocuSign packet → Welcome.

## Run identity

| Field | Value |
| --- | --- |
| Plan id | **550734** |
| Onboarding | `6557ac4f-c2da-42bf-844d-8150b4ebf17a` |
| Submission | `6b135c200422a96352e48532` |
| Envelope | `587c2388-59f5-8fca-81c3-58f7a1c2043c` |
| Offering | `AscensusDailyFBIk` |
| Business (sponsor) | QA KB Daily Fee Press |
| Path | Startup (existing IK transfer = No) · solo owner |
| ADDR | ADDR-19 · 960 Fee Way · Harrisburg PA 17110 |
| Sponsor EIN | `72-8891316` |
| Dealer / payment EIN | `72-8891317` |
| DB after Welcome | **Final / Complete** · **7 docs** |

## Landing fees (seen live)

| Fee | Amount |
| --- | --- |
| One-time setup | $125 |
| 1st participant annual | $425 |
| Each additional | $150 |
| Participant asset-based | **0.07%** (BF landing shows 0%) |

FAQ also lists **payment method for your fees** (Fee Based–specific).

## End-to-end flow

```mermaid
flowchart TB
  L[Landing CRD / name / email] --> F[Firm Information + Dealer block]
  F --> C[Client business]
  C --> T{Transfer existing IK?}
  T -->|No| FL[Create fund list + default fund]
  FL --> Fid{Advisor 3(38)?}
  Fid -->|No| Fee[Fee collection % / flat / invoice]
  Fee --> Pay[ACH or mail check + bank]
  Pay --> PC[Payment contact + firm EIN]
  PC --> AD[Almost done → advisor DocuSign]
  AD --> AS[You're all set / Finish]
  AS --> Mail[Setup mail to sponsor]
  Mail --> BYS[Before you start · no OTP on Daily FB]
  BYS --> Rev[Review business]
  Rev --> More[Tell us more · EIN / NAICS / entity]
  More --> Prior{Prior non-IRA plan?}
  Prior -->|No| Tax{Prior-year taxes filed?}
  Tax -->|Yes| Intro[Participants intro]
  Intro --> Else{Anyone else participate?}
  Else -->|No| Elig[Eligibility age/service]
  Elig --> You[About yourself · SSN / DOB]
  You --> Succ[Successor · Skip]
  Succ --> FundIntro[Funding intro]
  FundIntro --> Bank[Contribution ACH]
  Bank --> RkFee{Invoice me / Pay from assets}
  RkFee -->|Invoice| Almost[Almost done → Let's do it]
  Almost --> Ack[Employer acknowledgment]
  Ack --> DS[Sponsor DocuSign packet]
  DS --> Hang[Hang tight / signing_complete]
  Hang --> Wel[Welcome + Musto video]
```

## Advisor stepper (ADFB pages)

Unqork page names (preview nav): `ADFB Advisor Business Information` → `ADFB Review your firm information` → `ADFB Advisor Provide your client's information` → `ADFB Advisor Advisor Existing plan` → `ADFB Plans Fund List` → `ADFB Advisor Serving` → `ADFB Advisor Fee Collection` → `ADFB Payment Method` → `ADFB Payment Contact Info` → `ADFB Almost Done` → `ADFB Docusign Advisor` → `ADFB All Set`.

## Sponsor stepper (ADFB pages)

`ADFB Starting Checklist` → `ADFB Review Business Details` → `ADFB Tell Us More` → `newPlanDetails…` / prior plan → `ADFB New Plan Taxes` → `messageOne…` → `ADFB addParticipants` → `ADFB reviewEligibilityRules` → `ADFB aboutYouSponsor` → `planSuccessorShortcut…` → `ADFB Awesome Thank You` → `ADFB provideBankInfo` → `ADFB recordkeepingFeePaymentElection` → `ADFB Almost done` → `ADFB Acknowledgement and Signature` → `ADFB Docusign` → Welcome.

Sponsor stepper UI labels: **Business Information** → **Participant Details** → **Funding** → **Acknowledgement & Signature**.

## Values used (synthetic)

| Screen | Fields |
| --- | --- |
| Landing | Advisor CRD `6249274` · Swapnil Patil · swapnil.patil@ascensus.com |
| Firm | Business **QA KB Daily Fee Advisors** · 960 Fee Way · Harrisburg PA 17110 · (714) 307-4266 · CRD `6249274` |
| Dealer | CRD **`7310482`** (≠ advisor) · **QA KB Daily Fee Dealer** · 961 Dealer Way · Harrisburg PA 17110 · phone (714) 307-4266 |
| Client | Swapnil Patil · **QA KB Daily Fee Press** · 960 Fee Way · Harrisburg PA 17110 · same email/phone |
| Transfer | **No** |
| Fund list | Search mode **Ticker** · add **VFIAX** · Default fund = VFIAX |
| 3(38) | **No** |
| Fee collection | **Asset-based** · Annual Fee **`.5`** (= 50 bps) |
| Payment | **ACH** · routing `011000138` · account `333555222` · Checking |
| Payment contact | Same as firm (copies **dealer** address/name) · Advisor firm EIN `72-8891317` |
| Tell us more | Est `01/15/2018` · Tax year end `12/31` · EIN `72-8891316` · NAICS `511130` · LLC |
| Prior plan | **No** |
| Prior-year taxes filed | **Yes** |
| Other participants | **No** |
| Eligibility | Age **21** · Service **12 months** (preselected) |
| About yourself | DOB `05/12/1983` · SSN area-900 synthetic · address same as business |
| Successor | **Skipped** |
| Funding bank | Routing `011000138` · Account `333555222` · **Checking** |
| RK fee payment | **Invoice me** |

## Screenshots

Folder: `screenshots-ascensus-daily-fb/`

| # | File | Screen |
| --- | --- | --- |
| 01 | `01-landing-ascensus-daily-fb.png` | Landing + fees |
| 02 | `02-firm-information.png` | Advisor firm |
| 02b | `02b-dealer-information.png` | Dealer CRD block |
| 03 | `03-client-business.png` | Client business |
| 04 | `04-transfer-question.png` | Transfer Y/N |
| 05 | `05-fund-list.png` / `05b-fund-list-vfiax.png` | Fund list empty → VFIAX |
| 06 | `06-fiduciary-338.png` | 3(38) question |
| 07 | `07-fee-collection.png` | Fee collection options |
| 08 | `08-ach-payment.png` | ACH vs mail check |
| 09 | `09-payment-contact.png` | Payment contact |
| 10 | `10-almost-done.png` | Almost done → DocuSign |
| 11 | `11-docusign-start.png` | Advisor DocuSign start |
| 12 | `12-advisor-youre-all-set.png` | Advisor You're all set |
| 13 | `13-sponsor-ready.png` | Sponsor ready / mail link |
| 14 | `14-before-you-start.png` | Before you start (no OTP) |
| 15 | `15-review-business.png` | Review business |
| 16 | `16-prior-plan-question.png` | Prior non-IRA plan |
| 17 | `17-prior-tax-year-filed.png` | Prior-year taxes filed |
| 18 | `18-participants-intro.png` | Participants section intro |
| 19 | `19-additional-participants.png` | Anyone else participate? |
| 20 | `20-eligibility-rules.png` | Age / service |
| 21 | `21-about-yourself.png` | About yourself |
| 22 | `22-successor-optional.png` | Successor (optional) |
| 23 | `23-funding-intro.png` | Funding intro |
| 24 | `24-bank-funding.png` | Contribution ACH |
| 25 | `25-rk-fee-payment.png` | Recordkeeping fee election |
| 26 | `26-almost-done-sponsor.png` | Sponsor Almost done |
| 27 | `27-employer-ack.png` | Employer acknowledgment |
| 28 | `28-docusign-review-continue.png` | DocuSign Review and continue |
| 29 | `29-hang-tight-signing-complete.png` | Hang tight after signing |
| 30 | `30-welcome.png` | Welcome + Musto video |

## Sponsor DocuSign packet (Daily Fee Based)

| PDF | Required Sign Here |
| --- | --- |
| Individual(k) Advisor Fee Options and Elections | 1 (page 2) |
| ACH Authorization Form for Advisor Fees | (may already be signed from advisor path) |
| 3101 Adoption Agreement | 1 (page 5) |
| ACH Authorization Form for Plan Contributions | 1 (page 2) |
| 10531 401(a) Custodial Agreement | 2 (page 10) |
| Recordkeeping Service Agreement — AscensusDailyFBIK | 1 (page 7) |

Click every **Required - Sign Here** → **Finish** → **Ready to Finish?** → Unqork returns with `event=signing_complete`. Feedback modal: Cancel.

Plan id on Adoption Agreement: **550734**. Plan name: **QA KB Daily Fee Press IK Plan**. Effective `01/01/2026`.

## Differences vs Ascensus Balance Forward

| Topic | Balance Forward | Daily Fee Based |
| --- | --- | --- |
| Stepper | Firm → Plan → Signature (no Fee Options) | Firm → Plan Details → **Fee Options** → Signature |
| Investments | Not on advisor path | **Create a fund list** + default fund required |
| Advisor fees | N/A on advisor spine | 3(38), collection method, ACH/check, payment contact + EIN |
| Advisor DocuSign | Usually after sponsor path / different packet | **Advisor signs before You're all set** |
| Sponsor OTP on Before you start | Yes (SQL → chat only) | **No OTP** on Daily FB |
| Sponsor Funding | Not in BF stepper the same way | **Funding** step: contribution ACH + RK fee election |
| Participant fee on landing | 0% | **0.07%** |
| DocuSign packet | 3101 + 10532 + RK BalFwd | Fee Options + ACH Advisor + 3101 + ACH Contributions + 10531 + RK DailyFB |

## QA fixtures / gotchas

- Preferred ACH: Bank of America routing `011000138` + account `333555222` (Checking) — see `qa-tester-profile.md`.
- Dealer CRD must differ from advisor CRD.
- Unique sponsor EIN per run; do not reuse Not final onboardings.
- Angular/React EIN + SSN masks fight `browser_type`; use native setter / Inputmask `setValue` / React `setExternalSubmissionValue`, then Continue.
- Payment contact “same as firm” copies **dealer** block, not advisor firm.
- Fee `%` entry: `.5` = 50 bps.
