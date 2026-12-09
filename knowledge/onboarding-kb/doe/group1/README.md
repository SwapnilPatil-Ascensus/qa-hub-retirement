# DOE Group 1 — Partner landings (QA)

Public Unqork landings. Same sponsor spine after advisor Finish. Welcome mail = **Template B**.

```mermaid
flowchart TB
  L[Partner landing + fees] --> A[Advisor firm + client]
  A --> T{Transfer existing IK?}
  T -->|No / Yes+seq| F[Advisor Finish]
  F --> M[Setup mail to sponsor]
  M --> Mimecast[Mimecast TTP unwrap]
  Mimecast --> OTP[Sponsor OTP via QA SQL]
  OTP --> S[Business + owners + eligibility]
  S --> Ack[Employer acknowledgment]
  Ack --> DS[DocuSign demo envelope]
  DS --> Hang[Hang tight / signing_complete]
  Hang --> W[Welcome Template B]
```

## Live atlas — Victory Individual(k) plan 550736 (advisor spine)

Full field pack + screenshots 01–08: [`FIELDS-VICTORY.md`](FIELDS-VICTORY.md) · folder `screenshots-victory/`.

| Field | Value |
| --- | --- |
| Plan | `550736` |
| Onboarding | `e4016ef0-473a-4401-a0a9-a13d745838d9` |
| Submission | `6b1365a60c394d744321875e` |
| Business | QA KB Iris Cove Press · ADDR-21 |
| EIN (QA reserved) | `72-8891320` |
| Path | Startup · fund **AOBLX** · Finish → You're all set |
| Offering | `AmundiDailyIk` (style rewrite → victory) |
| Status | Advisor done · **sponsor pending** · Not final |

Other G1 landings (Ameriprise, Pershing, JPM, State Farm): [`OTHER-PARTNERS.md`](OTHER-PARTNERS.md).

## Live atlas — Ascensus Daily Level Comp plan 550735 (2026-12-04/05)

Full field pack + screenshots 01–19: [`FIELDS-ASCENSUS-DAILY-LC.md`](FIELDS-ASCENSUS-DAILY-LC.md) · folder `screenshots-ascensus-daily-lc/`.

| Field | Value |
| --- | --- |
| Plan | `550735` |
| Onboarding | `57dd691c-0734-4eba-8395-80b10f39b4c1` |
| Submission | `6b13616e04a2a1493d31c099` |
| Business | QA KB Level Comp Press · ADDR-20 |
| EIN (QA reserved) | `72-8891318` |
| Path | Startup · solo owner · **no OTP** on Before you start |
| Offering | `AscensusDailyLCIk` |
| Envelope | `64fe279b-bc7e-8d86-80eb-c83e5cc40404` |
| Advisor path note | Finish after fund list → **You're all set** (no advisor fee/payment/DocuSign) |
| Fund | **AAARX** (Level Comp 50bps R-share lineup; VFIAX not available) |
| Funding | ACH `011000138`/`333555222` Checking · RK fee **Invoice me** |
| Welcome | Template B · up to **ten** business days |

Open: `.\products\doe\Open-QaApp.ps1 -Group 1 -App AscensusLC`.

## Live atlas — Ascensus Daily Fee Based plan 550734 (2026-12-04/05)

Full field pack + screenshots 01–30: [`FIELDS-ASCENSUS-DAILY-FB.md`](FIELDS-ASCENSUS-DAILY-FB.md) · folder `screenshots-ascensus-daily-fb/`.

| Field | Value |
| --- | --- |
| Plan | `550734` |
| Onboarding | `6557ac4f-c2da-42bf-844d-8150b4ebf17a` |
| Submission | `6b135c200422a96352e48532` |
| Business | QA KB Daily Fee Press · ADDR-19 |
| EIN (QA reserved) | `72-8891316` |
| Path | Startup · solo owner · **no OTP** on Before you start |
| Offering | `AscensusDailyFBIk` |
| Envelope | `587c2388-59f5-8fca-81c3-58f7a1c2043c` |
| Post-Welcome DB | `SaveDocumentToCliffSubmitted` · **7 docs** |

Open: `.\products\doe\Open-QaApp.ps1 -Group 1 -App AscensusFB`.

## Live atlas — Ascensus BF plan 550728 (2026-12-04)

| Field | Value |
| --- | --- |
| Plan | `550728` |
| Onboarding | `3502ba8b-2347-4ead-a77a-8bfe2930768e` |
| Submission | `6b13480d0422a96352e46889` |
| Business | QA KB Atlas Press |
| EIN (QA reserved) | `72-8891301` |
| Path | Startup (transfer = No) |
| Offering | `AscensusBalFwdIk` |
| DocuSign host | `apps-d.docusign.com` (demo) |
| Envelope (session) | `bbff2b07-bfcf-8eff-8179-83a7adcb04e6` |
| Post-sign state | **Final / Complete** · **4 docs** (Cliff caught up 12/4 evening) |

| # | Screen | File | What to notice |
| --- | --- | --- | --- |
| 1 | Advisor landing | `screenshots/01-landing-ascensus-bf.png` | Fees table; Start |
| 2 | Firm information | `screenshots/02-firm-information.png` | Firm name + dealer CRD |
| 3 | Client business | `screenshots/03-client-business.png` | Business legal name |
| 4 | Transfer question | `screenshots/04-transfer-question.png` | Startup = No |
| 5 | Advisor You're all set | `screenshots/05-advisor-youre-all-set.png` | Finish triggers plan id + sponsor mail |
| 6 | Sponsor ready | `screenshots/06-sponsor-ready.png` | Mail link after Mimecast |
| 7 | Before you start | `screenshots/07-before-you-start.png` | OTP gate (SQL → chat only) |
| 8 | Review business | `screenshots/08-review-business.png` | Confirm advisor-entered business |
| 9 | More about business | `screenshots/09-more-about-business.png` | Address, phone, EIN, entity |
| 10 | Prior plan | `screenshots/10-prior-plan.png` | Prior plan questions |
| 11 | Eligibility | `screenshots/11-eligibility.png` | Age / service / entry |
| 12 | Successor (optional) | `screenshots/12-successor-optional.png` | Can skip |
| 13 | Employer acknowledgment | `screenshots/13-employer-ack.png` | Launches DocuSign |
| 14 | Signing complete wait | `screenshots/14-signing-complete-hang-tight.png` | Keep window open |
| 15 | Welcome | `screenshots/15-welcome.png` | Template B copy + Musto video; optional feedback modal |

### DocuSign packet (Ascensus BF IK)

| PDF | Signatures |
| --- | --- |
| 3101 Adoption Agreement | 1 required Sign Here (page 5) |
| 10532 RPS Trust-Custodial Agreement | 2 required Sign Here (pages 9–10) |
| Recordkeeping Service Agreement — Ascensus BalFwd IK | 1 required Sign Here (page 5); Title optional |

Click every **Required - Sign Here** → **Finish** → confirm **Ready to Finish?** → Unqork returns with `event=signing_complete`.

### Field pack used (synthetic)

| Area | Values |
| --- | --- |
| Business | QA KB Atlas Press · LLC · Harrisburg PA 17110 · phone (714) 307-4266 |
| Plan name | QA KB Atlas Press IK Plan |
| Fiscal year end | 12/31 |
| Effective | 01/01/2026 |
| Eligibility age | 21 · months of service per screen defaults |
| Owners / contacts | Swapnil Patil (QA tester profile ADDR-17) |

## Partners in QA Hub

| App key | Product | Offering | Firm field |
| --- | --- | --- | --- |
| Ameriprise | Ameriprise Balance Forward | `AmeripriseBalFwdIk` | Locked Ameriprise |
| JPMorgan | J.P. Morgan Balance Forward | `JPMorganBalFwdIk` | Typed |
| Pershing | Pershing Balance Forward | `PershingBalFwdIk` | Typed + dealer CRD + account # |
| AscensusBF | Ascensus Balance Forward | `AscensusBalFwdIk` | Typed + dealer CRD |
| AscensusLC / AscensusFB | Daily Level Comp / Fee Based | daily variants | Per landing |
| StateFarm | State Farm | daily | 5 documents when Complete |
| Victory | Victory Individual(k) | partner landing | Per product |

Open with `.\products\doe\Open-QaApp.ps1 -Group 1 -App AscensusBF` (QA only).

## Fees seen on Ascensus BF landing (2026-12-04)

| Fee | Amount |
| --- | --- |
| One-time setup | $125 |
| 1st participant annual | $425 |
| Each additional | $150 |
| Asset-based | 0% |

Deep field-by-field sponsor order: `knowledge/team-ravens/02-doe-product/10-group1-onboarding-flow.md`.

## Complete rule

Group 1 finished plan: `OnboardingState.CurrentState = Final`, usually **4** documents (State Farm **5**). Plan id lives on `ArkPlanId`. Atlas plan 550728 reached **4 docs** at `SaveDocumentToCliffSubmitted` after Welcome; wait for Cliff/`Final` before calling the ledger Complete.
