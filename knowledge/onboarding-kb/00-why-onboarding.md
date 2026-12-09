# Why these applications exist

Retirement plans need two big things before participants can save money:

1. **A plan record** — who the sponsor is, which product, fees, documents, signatures.
2. **An investment lineup** — which funds, models, and defaults participants get.

DOE (Digital Onboarding Experience) covers the first. IST (Investment Selection Tool) covers the second. They meet when a plan is far enough along that investments can be chosen and later written toward ARK / recordkeeping systems.

```mermaid
flowchart LR
  Sale[Sale / CRM / Partner] --> DOE[DOE onboard the plan]
  Sale --> IST[IST choose investments]
  DOE --> Docs[DocuSign + Cliff docs]
  IST --> Lineup[Fund lineup + models + defaults]
  Docs --> Install[Plan installation]
  Lineup --> Install
  Install --> ARK[ARK / recordkeeping]
```

## Who uses what

| Person | Uses | Goal |
| --- | --- | --- |
| Advisor / partner | Partner Dashboard, IST portal link, Sales Portal | Create the IST record or DOE onboarding and finish advisor steps |
| Sponsor | DOE invite link + OTP | Confirm business details and sign documents |
| QA | QA Hub, Swagger, SQL OTP, Unqork QA | Prove the screens and data work without touching PRO |
| Ops / release | TrakIT, SharePoint, Team White / Team Ravens notes | Ship and check out production (Swapnil only for PRO) |

## Two creation paths for IST (important)

Partners create IST plans on the **Partner Dashboard** (`Create New IST Record For Plan`).

QA usually creates the same investment with:

- **QA Hub → IST → Create & Links** (preferred now), or
- Swagger / onboarding API

Both use the **command center workbook** as the legal combination baseline. Dropdowns on the dashboard are not the full rule set by themselves.

## DOE groups in one sentence each

- **Group 1** — public partner landings (Ameriprise, JP Morgan, Pershing, Ascensus, State Farm, …). Welcome email Template B.
- **Group 2** — BAML and ShareBuilder paths on secure-qa / partner-site.
- **Group 2.2** — authenticated Sales Portal, `Dynamic:Ascensus`. Welcome email Template A.

## What "good" looks like in QA

- IST: portal link opens, screens match the command center flags, Review looks right, **no Submit** unless asked.
- DOE: plan reaches Final / Complete with documents, Welcome mail matches the right template, SQL and Cliff agree.

---

**Learn path:** [← LEARN home](LEARN.md) · **Next →** [Words / glossary](01-glossary-and-language.md)
