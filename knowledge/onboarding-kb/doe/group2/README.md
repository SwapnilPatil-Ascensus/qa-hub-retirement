# DOE Group 2 — BAML & ShareBuilder (QA)

```mermaid
flowchart TB
  Init[secure-qa BAML initialize] --> Hang[Hang tight portal]
  Hang --> Land[Merrill SoloK landing]
  Land --> Disc[IK Plan Disclosure PDF + checkbox]
  Disc --> EmailOTP[Email OTP from SQL]
  EmailOTP --> PhoneSend[Text / Call me]
  PhoneSend --> PhoneOTP[Phone OTP from SQL]
  PhoneOTP --> Ref[Sales Referral Source]
  Ref --> Before[Before you start owners checkbox]
  Before --> Biz[Your Business address + EIN]
  Biz --> Xfer[Transfer existing IK?]
  Xfer -->|No| NonIRA[Ever had non-IRA plan?]
  NonIRA -->|No| Taxes[Business Taxes]
  Taxes --> Plan[Plan Details]
  Plan --> Fund[Funding + Banking fees then contributions]
  Fund --> Review[Review]
  Review --> Almost[Almost Done]
  Almost --> Ack[Employer Acknowledgement]
  Ack --> Prep[Preparing documents loader]
  Prep --> DS[DocuSign demo]
  DS --> AllSet[You're all set]
  SB[partner-site ShareBuilder] --> Solo[SoloK Plus purchase]
  Solo --> Sponsor[Similar sponsor spine]
```

## Live atlas — BAML IK **complete** (2026-12-04)

| Field | Value |
| --- | --- |
| Plan | **550729** (`BAMLDailyIKNoAdv`) |
| Onboarding | `3efff8bb-a141-421c-a5cc-3740c47adb05` |
| Submission | `6b134ae0edf0c0f7e50dec85` |
| Entry | `secure-qa.ascensus.com/.../baml/initialize?plandesigntype=ik` |
| Plan design | IK / Solo(k) |
| Business | QA KB Merrill Press |
| Address | ADDR-18 · 850 Merrill Way · Harrisburg PA 17110 |
| EIN | `72-8891302` |
| NAICS | `511130` |
| Entity | LLC · established 01/15/2018 · tax year end 12/31 |
| Transfer / prior non-IRA | No / No |
| Banking | Routing `011000138` · Acct `333555222` · Checking · same for contributions |
| DB after You're all set | Not final · **3 docs** (await Final) |
| Field atlas | [`FIELDS-BAML-IK.md`](FIELDS-BAML-IK.md) |

| # | Screen | File |
| --- | --- | --- |
| 1 | Merrill landing + Get started | `screenshots/01-baml-ik-landing.png` |
| 2 | IK Plan Disclosure modal | `screenshots/02-baml-ik-disclosure.png` |
| 3 | Email OTP | `screenshots/03-baml-ik-email-otp.png` |
| 4 | Phone send method | `screenshots/04-baml-ik-phone-send.png` |
| 5 | Phone OTP | `screenshots/05-baml-ik-phone-otp.png` |
| 6 | Sales Referral Source | `screenshots/06-baml-ik-referral.png` |
| 7 | Before you start | `screenshots/07-baml-ik-before-you-start.png` |
| 8 | Provide business information | `screenshots/08-baml-ik-business-info.png` |
| 8b | Contact strip | `screenshots/08b-baml-ik-business-contact.png` |
| 9 | Tell us more (EIN/NAICS/type) | `screenshots/09-baml-ik-tell-us-more.png` |
| 10 | Transfer existing IK | `screenshots/10-baml-ik-transfer-question.png` |
| 11 | Non-IRA prior plan | `screenshots/11-baml-ik-non-ira.png` |
| 12 | Business taxes filed? | `screenshots/12-baml-ik-business-taxes.png` |
| 13 | Plan Details intro | `screenshots/13-baml-ik-plan-details-intro.png` |
| 14 | Fund lineup (read-only Merrill set) | `screenshots/14-baml-ik-fund-lineup.png` |
| 15 | Additional participant? | `screenshots/15-baml-ik-additional-participant.png` |
| 16 | Eligibility (21 / 12 mo defaults) | `screenshots/16-baml-ik-eligibility.png` |
| 17 | Plan contact (self) | `screenshots/17-baml-ik-plan-contact.png` |
| 18 | Funding intro | `screenshots/18-baml-ik-funding-intro.png` |
| 19 | Banking — fees | `screenshots/19-baml-ik-banking.png` |
| 20 | Banking — contributions (same as fees) | `screenshots/20-baml-ik-banking-contribution.png` |
| 21 | Review | `screenshots/21-baml-ik-review.png` |
| 21b | Review expanded (business) | `screenshots/21b-baml-ik-review-expanded.png` |
| 22 | Almost Done | `screenshots/22-baml-ik-almost-done.png` |
| 23 | Employer Acknowledgement | `screenshots/23-baml-ik-employer-ack.png` |
| 24 | Preparing the documents | `screenshots/24-baml-ik-doc-prep.png` |
| 25 | DocuSign thank you redirect | `screenshots/25-baml-ik-docusign-thank-you.png` |
| 26 | Feedback modal on You're all set | `screenshots/26-baml-ik-youre-all-set-feedback.png` |
| 27 | You're all set | `screenshots/27-baml-ik-youre-all-set.png` |

### OTP habit (chat only)

`.\products\doe\Get-QaOtp.ps1 -OnboardingId <guid>` — email type id **3**, phone/SMS type id **1**. Never write codes into markdown.

### Disclosure gate

Must open **Individual (k) Plan Disclosure** PDF (CRS on `olui2.fs.ml.com`) then check acknowledge before Continue works.

### Banking notes

1. Fee bank Save → contribution bank step.
2. Check **Use the same bank account information as for fees**.
3. Account fields are `type=password`; set via Angular `ngModel` if a11y looks empty.
4. DocuSign: Continue → Start → Sign tabs → Finish → `event=signing_complete`.

### Stepper (Merrill IK)

1 Business Information → 2 Plan Details → 3 Funding → 4 Confirm & Sign  
(Confirm expands: Review → Almost Done → Employer Ack → Doc prep → DocuSign → You're all set)

## Entry points

| App | Open | Notes |
| --- | --- | --- |
| BamlIk | `Open-QaApp.ps1 -Group 2 -App BamlIk` | Individual(k) — atlas done |
| BamlGroup | `Open-QaApp.ps1 -Group 2 -App BamlGroup` | Group; many Not-final plans in ledger — do not resume |
| ShareBuilder | `Open-QaApp.ps1 -Group 2 -App ShareBuilder` | Purchase simulator → SoloK Plus |

Hosts stay on `secure-qa.ascensus.com` / `retsupport-qax` only.

## Complete rule

Prefer `Get-QaPlanStates.ps1` before calling Complete. Do **not** reuse Not final onboardings.
