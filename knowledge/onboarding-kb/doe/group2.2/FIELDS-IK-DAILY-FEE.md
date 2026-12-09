# Field atlas — Group 2.2 IK Daily Fee Based Startup (QA)

Live walk **2026-12-04 evening**. Secrets (portal `token=`, OTP codes) never written here.

| Key | Value |
| --- | --- |
| Onboarding | `229920da-7b0c-4f37-a572-e09f5a9ca817` |
| Submission | `6b134f7cedf0c0f7e50df519` |
| Sales Portal combo | Individual(k) · Daily · Advisor Sold · Fee Based · Startup |
| Business | QA KB Sales Portal Press |
| Sponsor EIN | `72-8891315` (unique — do not reuse) |
| Address | 910 Bridge Avenue · Harrisburg PA 17110 |
| Advisor | QA Advisor · CRD `7310482` · phone `(714) 307-4266` |
| Dealer | QA KB River Dealer · CRD `6249274` (must ≠ advisor CRD) · phone `(714) 307-4266` · ZIP required |
| Fund lineup | Hybrid 3(38) · plan default Moderate · QDIA age bands as of 1/1/2026 |
| Advisor fees | Asset-based · annual fee `0.5`% (= 50 bps) · deducted pro-rata quarterly in arrears |
| RIA payment | Same-as-dealer OR typed: name + address + ZIP `17110` |

```mermaid
flowchart TB
  SP[Sales Portal Dynamic:Ascensus] --> Mail[Advisor welcome email]
  Mail --> OTP[Email OTP + Phone OTP]
  OTP --> Adv[Advisor Info + Dealer]
  Adv --> Fund[Fund List Hybrid]
  Fund --> Fees[Advisor Fees + RIA Payment]
  Fees --> AdvRev[Review advisor information]
  AdvRev --> ClientLand[Client landing]
  ClientLand --> Biz[Your Business + optional more info]
  Biz --> Xfer[Transferring existing plan? No]
  Xfer --> Extra[Additional info Yes/No]
  Extra --> NonIRA[Non-IRA prior plan]
  NonIRA --> Taxes[Prior-year taxes]
  Taxes --> More[Participants / eligibility / banking…]
  More --> ClientRev[Review client]
  ClientRev --> Finish[Advisor Review / Finish]
  Finish --> SpMail[Sponsor setup mail]
  SpMail --> DS[DocuSign]
  DS --> Welcome[Welcome Template A]
```

## Advisor spine — field notes

### Dealer Information (trap)
ZIP and phone are required. Missing ZIP leaves section **InProgress** and disables Continue on advisor review. Dealer CRD cannot equal advisor CRD.

### Fund List
Tabs: Hybrid / Passive / American Funds (fee-based spine) plus 25BPS / 50BPS variants on other products. After Hybrid select → confirmation “You’ve selected the Hybrid 3(38) fund lineup” + QDIA age table → Save and continue.

### Advisor Fees
| Option | Value |
| --- | --- |
| Direct bill | Invoice client |
| Flat amount | Dollar from plan assets |
| Asset-based | Percentage points (not bps). Placeholder `.5` |

RIA Payment Contact: checkbox copies dealer; if dealer ZIP was empty, uncheck and type ZIP.

## Client spine — field notes

### Your Business (advisor fills for client)
Prefilled from Sales Portal: first/last, business name/display, email. Required: address (no PO Box), city, state, ZIP, phone.

Optional “Tell us more” panel (appears after first Save): establishment date, tax year end, EIN, NAICS, business type — or **Skip**.

### Transferring existing plan
Startup → **No**. Transfer → Yes + effective date / sequence.

### Additional information gate
Yes walks Non-IRA → Taxes → Participants → Eligibility → Primary contact → Participant details → Successor → Banking → Review. No short-circuits toward You’re all set / Review.

## Almost done → DocuSign (trap)

After client Review, step 3 shows **Almost done!** → *Let's do it* → `documentation-process` IK loader (“Preparing the documents”).

Observed overnight: loader can climb to ~98% and stall for many minutes. Navigating away mid-prep (e.g. back to `groupikalmostdone`) can raise **Requested workflow is not part of the application**. Leave the loader alone; if it never finishes, mark the plan Not final and start a new onboarding — do not reuse.

## Screenshots

See `screenshots/` `01`–`24` in this folder.
