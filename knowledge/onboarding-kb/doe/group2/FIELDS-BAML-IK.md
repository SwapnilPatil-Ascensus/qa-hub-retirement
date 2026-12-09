# BAML Individual(k) — Field atlas (QA)

Live walk: onboarding `3efff8bb-a141-421c-a5cc-3740c47adb05` · submission `6b134ae0edf0c0f7e50dec85` · 2026-12-04.

Hosts: `secure-qa.ascensus.com` → `retsupport-qax.unqork.io` (`style=baml`). Never PRO.

```mermaid
flowchart LR
  L[Landing] --> D[IK Disclosure PDF]
  D --> E[Email OTP]
  E --> P[Phone OTP]
  P --> R[Referral]
  R --> B[Business Information]
  B --> PD[Plan Details]
  PD --> F[Funding + Banking]
  F --> RV[Review]
  RV --> AD[Almost Done]
  AD --> EA[Employer Ack]
  EA --> DS[DocuSign]
  DS --> W[Welcome]
```

## Entry

| Item | Value |
| --- | --- |
| Open | `Open-QaApp.ps1 -Group 2 -App BamlIk` or secure-qa `.../baml/initialize?plandesigntype=ik` |
| Plan design | IK / Solo(k) |
| Brand | Merrill dark theme |

## OTP

`.\products\doe\Get-QaOtp.ps1 -OnboardingId <guid>` — email type **3**, phone type **1**. Codes stay in chat only.

## Disclosure gate

Open **Individual (k) Plan Disclosure** (CRS on `olui2.fs.ml.com`) then check acknowledge. Continue stays blocked until PDF opened.

## Sample QA data used

| Field | Value |
| --- | --- |
| Business name / display | QA KB Merrill Press |
| Address | 850 Merrill Way · Harrisburg PA 17110 (ADDR-18) |
| Email | swapnil.patil@ascensus.com |
| Phone | 7143074266 |
| EIN | 72-8891302 (unique per run) |
| NAICS | 511130 |
| Entity | LLC |
| Established | 01/15/2018 |
| Tax year end | 12/31 |
| Taxes filed prior year | Yes |
| Transfer existing IK | No |
| Prior non-IRA plan | No |
| Fee routing | 011000138 (Bank of America N.A.) |
| Fee / contribution account | 333555222 · Checking |
| Same bank for contributions | Yes |

## Screen → fields

### 1 Landing
- CTA: **Get started**

### 2 IK Plan Disclosure modal
- Open PDF link (required)
- Acknowledge checkbox
- Continue

### 3–5 OTP
- Email 6-digit boxes (maxlength 1 each — fill per digit)
- Phone send: Text / Call me
- Phone OTP same pattern

### 6 Sales Referral Source
- Referral source dropdown / option list

### 7 Before you start
- Owners / authorized-signer style checkbox

### 8–9 Business Information
- Legal name, display name (required)
- Address (street, city, state, ZIP)
- Business email, phone
- EIN, NAICS, business type
- Establishment date, tax year end

### 10 Transfer question
- Transferring existing qualified plan? **No / Yes**

### 11 Non-IRA prior plan
- Ever had non-IRA based retirement plan? **No / Yes**

### 12 Business taxes
- Taxes filed for prior tax year?
- Tax extension (conditional)

### 13–17 Plan Details
- Fund lineup (read-only Merrill set)
- Additional participant? 
- Eligibility age / service (defaults 21 / 12 mo)
- Plan contact (self)

### 18 Funding intro
- Monthly recurring contribution? amounts as shown

### 19 Banking — fees
| Control | Notes |
| --- | --- |
| `achAccountABAFee` | Routing; bank address auto-fills |
| `achAccountNumberFee` | Password-masked account |
| `achAccountTypeFee` | Checking / Savings radios |

### 20 Banking — contributions
| Control | Notes |
| --- | --- |
| `fundingBankSame` | Copies fee bank; disables contrib fields |
| `achAccountABAContribution` / `achAccountAcctNumberContribution` | Same pattern |
| `achAccountTypeContribution` | Checking / Savings |
| ACH auth / e-sign copy | May stay `ng-hide` when same-bank path works |

Angular tip: use `ngModel.$setViewValue` + `$apply` for password account fields; plain `browser_type` can look empty in a11y tree.

### 21 Review
- Expandable: Business Information · Plan Details · Funding Information
- Edit returns to section; **Continue** → Almost Done

### 22 Almost Done
- Copy about acknowledgement + DocuSign Advisor Fee Options
- CTA: **Let’s do it**

### 23 Employer Acknowledgement
- Certify accuracy / advisors language
- Recordkeeping effective date / eligibility waiver date (display)
- Fidelity bond notice + Learn more
- `employerAcknowledgement` checkbox (authorized representative)
- **Continue** → document loader

### 24 Documentation process loader
- “Preparing the documents” percent spinner
- Do not refresh; waits for DocuSign envelope

### DocuSign → Welcome
- Demo envelope; Finish may need CDP navigate to `signing_complete`
- Welcome / hang-tight after complete

## Automation pitfalls

1. Disclosure / CRS PDF must be opened before checkbox enables Continue.
2. OTP inputs are single-digit — fill each box.
3. Angular selects need `selectedIndex` + `triggerHandler('change')`.
4. Banking account fields are `type=password`; confirm value via CDP before Save.
5. Fee Save advances to contribution bank; same-bank checkbox then Save → Review.
6. Loader can sit at low % for 1–3 minutes in QAX.
