# DOE Group 2.2 — Sales Portal (QA)

Entry: Sales Portal → **Dynamic:Ascensus**. Welcome mail = **Template A**.

```mermaid
flowchart TB
  SP[Sales Portal QA] --> Pick[IK/Group + Daily/BF + channel + fee]
  Pick --> Gen[Generate welcome email]
  Gen --> Mail[Set up your client's Individual(k) plan]
  Mail --> AdvLand[Advisor landing + dual OTP]
  AdvLand --> AdvInfo[Advisor Information + Dealer]
  AdvInfo --> Fund[Fund List]
  Fund --> Fees[Advisor Fees + RIA Payment]
  Fees --> AdvRev[Review advisor information]
  AdvRev --> Client[Client Information spine]
  Client --> Almost[Almost done → DocuSign advisor fees]
  Almost --> SpMail[Sponsor setup mail]
  SpMail --> Sp[Sponsor OTP + business]
  Sp --> DS[DocuSign plan docs]
  DS --> W[Welcome Template A]
```

## Live atlas — IK Daily Fee Based Startup (2026-12-04 evening)

| Field | Value |
| --- | --- |
| Onboarding | `229920da-7b0c-4f37-a572-e09f5a9ca817` |
| Submission | `6b134f7cedf0c0f7e50df519` |
| Sales Portal combo | Individual(k) · Daily · Advisor Sold · Fee Based · Startup |
| Business (sponsor) | QA KB Sales Portal Press |
| Address | 910 Bridge Avenue · Harrisburg PA 17110 |
| EIN | `72-8891315` (do not reuse) |
| Advisor | QA Advisor · CRD `7310482` · phone `(714) 307-4266` |
| Dealer | QA KB River Dealer · CRD `6249274` · ZIP+phone required |
| Fund | Hybrid 3(38) · Moderate default |
| Advisor fee | Asset-based `0.5`% |
| Progress | Advisor + client spines complete → DocuSign loader stalled ~98% (documented; do not reuse onboarding) |
| Secrets | Portal `token=` / OTPs / SSN never written to files |

Field atlas: [`FIELDS-IK-DAILY-FEE.md`](FIELDS-IK-DAILY-FEE.md) · Visual walk: [`WALKTHROUGH.md`](WALKTHROUGH.md)

| # | Screen | File |
| --- | --- | --- |
| 1 | Sales Portal landing | `screenshots/01-sales-portal-landing.png` |
| 1b | Portal filled | `screenshots/01b-sales-portal-filled.png` |
| 2 | Email sent successfully | `screenshots/02-sales-portal-email-sent.png` |
| 3 | Hang tight / redirect | `screenshots/03-hang-tight-redirect.png` |
| 4 | Advisor landing | `screenshots/04-advisor-landing.png` |
| 5 | Advisor information | `screenshots/05-advisor-information.png` |
| 5b–5c | Dealer information | `screenshots/05b-dealer-information.png`, `05c-dealer-information-complete.png` |
| 6–7 | Fund lineup + QDIA | `screenshots/06-fund-lineup.png`, `07-fund-lineup-qdia.png` |
| 8 | Advisor fees | `screenshots/08-advisor-fees.png`, `08-advisor-fees-filled.png` |
| 9 | RIA payment | `screenshots/09-ria-payment.png`, `09b-ria-payment-filled.png` |
| 10 | Advisor review | `screenshots/10-advisor-review-complete.png` |
| 11 | Client landing | `screenshots/11-client-landing.png` |
| 12 | Client business more info | `screenshots/12-client-business-more-info.png`, `12b-…` |
| 13 | Transferring existing plan | `screenshots/13-transferring-existing-plan.png` |
| 14 | Additional info gate | `screenshots/14-additional-info-gate.png` |
| 15–18 | Non-IRA / taxes / participants / eligibility | `screenshots/15`–`18` |
| 19–21 | Primary contact / successor / banking | `screenshots/19`–`21` |
| 22–24 | Client review / Almost done / Preparing docs | `screenshots/22`–`24` |

## How it differs from Group 1

| Topic | Group 1 | Group 2.2 |
| --- | --- | --- |
| Start | Public partner URL | Sales Portal |
| Welcome | Template B (fax, no Next Steps) | Template A (Next Steps, Fort Washington addresses) |
| Plan id column | `ArkPlanId` | `Onboarding.PlanId` |
| DB CurrentState when done | `Final` | Often blank with documents present |
| Advisor DocuSign | Not on G1 partner path the same way | Advisor Fee Options form before sponsor |

## Sales Portal field cascade

1. Plan type: Individual(k) / Group  
2. Partner: Ascensus (fixed on this module)  
3. Valuation: Daily / Balance Forward  
4. Channel: Advisor Sold / Direct Sold  
5. Comp (if Advisor Sold): Fee Based / Level Commission  
6. Installation: Startup / Transfer  
7. Advisor + sponsor business fields → **Generate welcome email**

## Traps learned this run

1. **Dealer ZIP + phone required** — missing ZIP leaves Dealer **InProgress** and blocks advisor Continue.
2. **Dealer CRD ≠ Advisor CRD**.
3. **RIA same-as-dealer** copies address but will leave ZIP empty if dealer ZIP was empty — type ZIP manually.
4. Advisor fee asset-based uses **percentage points** (`.5` = 50 bps), not basis points.
5. After advisor Review → client spine can Skip optional banking/successor.

## Open

`.\products\doe\Open-QaApp.ps1 -Group 2.2 -App SalesPortal`

If Unqork Employee Login / Google SSO appears, stop and ask Swapnil.
