# Words partners and teams use

Short definitions for weekend listening. Full IST detail lives in `products/ist/Docs/IST-GLOSSARY.md`. Screenshots and field atlases live under `doe/` and `ist/`.

```mermaid
mindmap
  root((Onboarding words))
    Plan shape
      Individual k
      Group
      Daily vs Balance Forward
    People
      Advisor
      Dealer
      Sponsor
      Participant
    Money
      Fee Based
      Level Commission
      QDIA
      bps
    Systems
      Unqork
      DocuSign
      ARK
      Msvc_Onboarding
```

## Shared

| Word | Means |
| --- | --- |
| **QA Hub** | Local site (`qahub.localhost`) that holds DOE, IST, LogRocket, docs, and link creation |
| **ARK** | Recordkeeping system that gets the live plan |
| **Cliff / CLIFF** | Document management (signed PDFs land here) |
| **Unqork** | Low-code UI host for DOE and IST screens |
| **TrakIT** | Release ticket tracker |
| **Synthetic data** | Fake people / EINs for QA. Unique EIN every time |
| **Not final** | Plan stopped before sponsor finished — **never reuse** that onboarding |
| **Hang tight** | Redirect interstitial while Unqork loads the next workflow |
| **Preparing the documents** | DocGen before DocuSign; can take several minutes — do not navigate away |

## Plan shapes

| Term | Plain meaning |
| --- | --- |
| **Individual(k) / IK** | Owner-only (and spouse) retirement plan — no common-law employees as participants |
| **Group plan** | Broader employer plan with employees |
| **Daily valuation** | Account values update daily |
| **Balance Forward (BF)** | Periodic / balance-forward valuation product shape |
| **Startup** | Brand-new plan |
| **Transfer / Takeover** | Existing qualified plan moving to Ascensus |

## People & firms

| Term | Plain meaning |
| --- | --- |
| **Advisor** | Financial professional guiding the sale |
| **Dealer / broker-dealer** | Firm on fee/payment path; CRD must ≠ advisor CRD on G2.2 CoPilot |
| **RIA** | Registered Investment Advisor — payment contact for asset-based fees |
| **Sponsor** | Business that owns the plan; signs DocuSign and gets Welcome mail |
| **Participant** | Person with an account (owner/spouse on IK) |
| **CRD** | FINRA Central Registration Depository number |

## Fees & investments

| Term | Plain meaning |
| --- | --- |
| **Fee Based** | Advisor compensation as a fee (often % of assets) — G1 atlas plan **550734** (`AscensusDailyFBIk`) |
| **Level Commission / Level Comp** | Commission-based compensation path — G1 atlas plan **550735** (`AscensusDailyLCIk`); fund lineup is **Ascensus Level Compensation 50bps** R-shares (e.g. **AAARX**; no VFIAX) |
| **CRA / Common Remitter Agreement** | Agreement that lets Level Comp landing promise ~5 business days on the advisor side; sponsor Welcome still shows up to **ten** days |
| **Asset-based fee** | Annual % of plan assets (UI uses **percentage points**: `.5` = 50 **bps**) |
| **bps / basis points** | 1% = 100 bps |
| **Pro rata** | Fees taken proportionally from accounts |
| **QDIA** | Default investment by age band when participant does not choose |
| **Hybrid / Passive / American Funds** | Fund lineup families on fee-based CoPilot |
| **3(21) / 3(38)** | Fiduciary service types |
| **Model** | Risk sleeve (Income → Aggressive) used as plan-level default |
| **AFCA** | Administrative Fee Credit Account (IST) |
| **Forfeiture account** | Holds unvested portion after separation (IST) |

## IST

| Word | Means |
| --- | --- |
| **Command center (CC)** | Rule row that decides which IST screens appear |
| **Fixed / Pick One / Custom** | How much the advisor can choose |
| **NotAllowed** | That feature is off for this shape |
| **Portal link** | Token URL. No advisor password. Reopening resumes the session |
| **Proposal id** | 12-digit sales id. Never reuse |
| **ML** | Merrill Lynch / Bank of America fiduciary product family |

Stop before **Submit** on IST Review unless Swapnil asks.

## DOE product groups

```mermaid
flowchart TB
  subgraph G1[Group 1]
    P[Partner landing URL] --> Adv1[Advisor] --> Sp1[Sponsor OTP + sign]
  end
  subgraph G2[Group 2]
    B[BAML / ShareBuilder] --> Dual[Dual OTP] --> Sp2[Sponsor path]
  end
  subgraph G22[Group 2.2]
    S[Sales Portal] --> Mail[Advisor welcome] --> Adv2[Advisor + client] --> SpMail[Sponsor setup mail]
  end
```

| Group | How it starts | Welcome template |
| --- | --- | --- |
| **1** | Public partner URL (`partner=` + `product=`) | **B** (fax line, no Next Steps) |
| **2** | BAML portal or ShareBuilder partner-site | Partner-specific |
| **2.2** | Sales Portal → Generate welcome email | **A** (Next Steps, Fort Washington) |
| **OTP** | Sponsor one-time code from SQL — chat only, never files |
| **DocuSign demo** | QA signing host (`apps-d.docusign.com`) |

## Still ask Julie / product (unconfirmed)

FFR long form, satellite-funds screen behavior, Hybrid QDIA plain wording, favorites hard limit.

---

**Learn path:** [← Why onboarding](00-why-onboarding.md) · [LEARN home](LEARN.md) · **Next →** [How to use QA Hub](02-how-to-use-qa-hub.md)
