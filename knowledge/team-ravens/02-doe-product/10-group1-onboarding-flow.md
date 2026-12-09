# Group 1 Balance Forward — how a plan moves

QA only (`retsupport-qax`). Walked on Ameriprise, plan `536668`, 2026-11-11. The same sponsor screens ran after the advisor clicked Finish. J.P. Morgan, Pershing, and Ascensus Balance Forward use the same Unqork app. The partner name, style, and Welcome template change. Group 2.2 Sales Portal is a different start and is not this diagram.

There is no backend code in this repo. The movement below is what the screens, the link, and the emails showed.

## Screen order

```mermaid
flowchart TD
  land["Advisor landing<br/>Get started with a partner Individual(k)"]
  firm["Advisor firm<br/>Ameriprise is locked<br/>J.P. Morgan, Pershing, and Ascensus are typed"]
  client["Client business<br/>sponsor, business, address, email, phone"]
  transfer{"Already transferring<br/>an Individual(k)?"}
  advDone["You're all set<br/>advisor Finish"]
  setupMail["Setup mail to the sponsor<br/>and a notice to the advisor"]
  ready["Sponsor: I'm ready to get started"]
  before["Before you start"]
  reviewBiz["Review business<br/>prefilled from the advisor"]
  moreBiz["EIN, NAICS, tax year end,<br/>establishment date, business type"]
  einDup{"EIN already<br/>in QA?"}
  priorPlan{"Ever had a non-IRA<br/>retirement plan?"}
  taxes{"Prior-year taxes filed?"}
  others{"Anyone else<br/>on the plan?"}
  rules["Eligibility<br/>age and service"]
  person["Owner: SSN, birth date, address"]
  successor["Successor administrator<br/>optional, can skip"]
  ack["Employer acknowledgment"]
  sign["DocuSign demo<br/>adopt signature and Finish"]
  done["You're all set"]
  welcome["Welcome mail<br/>client number, business, partner"]

  land --> firm --> client --> transfer
  transfer -->|No| advDone
  transfer -->|Yes| seq["Effective date and<br/>3-digit sequence"] --> advDone
  advDone --> setupMail --> ready --> before --> reviewBiz --> moreBiz --> einDup
  einDup -->|Yes| stop["Is this the right EIN?<br/>Go Back. Do not submit."]
  stop --> moreBiz
  einDup -->|No| priorPlan
  priorPlan -->|No| taxes
  priorPlan -->|Yes| seq2["Plan sequence shows"] --> taxes
  taxes --> others --> rules --> person --> successor --> ack --> sign --> done --> welcome
```

## What each step carries forward

```mermaid
flowchart LR
  advisor["Advisor types<br/>name, firm CRD, client business,<br/>address, email, phone,<br/>existing plan = No"]
  ids["Unqork stores<br/>onboarding id<br/>and 6-digit plan id"]
  link["Sponsor link<br/>product = partner key<br/>submission id in the path"]
  prefill["Sponsor business screen<br/>name, business, address,<br/>email, phone already filled"]
  sponsor["Sponsor adds<br/>EIN, NAICS, dates,<br/>business type, SSN, birth date"]
  envelope["DocuSign envelope<br/>business, address, EIN,<br/>plan name, sequence 001,<br/>client number, startup"]
  mail["Welcome mail<br/>Dear sponsor<br/>business IK Plan: client number<br/>contribution sentence names the partner"]

  advisor --> ids --> link --> prefill --> sponsor --> envelope --> mail
```

Ameriprise example: onboarding `1aa868dc-ce1c-495e-8da1-2e346abb46d0`, plan `536668`, business QA Muffin Shop, envelope `07392aa7-74a0-8aa4-8198-19b33cb30bba`. The return from DocuSign includes `event=signing_complete`, the onboarding id, and the envelope id. The Welcome mail then shows `QA Muffin Shop IK Plan: 536668`.

J.P. Morgan example: onboarding `57d756ad-1640-4dee-bc6a-5483a37f4342`, plan `536669`, business QA Harbor Books, envelope `5805215e-9663-85d7-8198-28ab6cb60b39`. The firm name is typed on that product. The Welcome mail shows `QA Harbor Books IK Plan: 536669` and names JP Morgan.

Pershing example: onboarding `58a017da-d97a-451a-942a-546e64db4193`, plan `536670`, business QA Lake Bakery, envelope `a8bf2799-d842-84e2-803b-2e64dcb80bee`. The firm name is typed, and dealer CRD is required. The participant screen requires at least one account number. The Welcome mail shows `QA Lake Bakery IK Plan: 536670` and names Pershing.

## When mail is sent

| Moment | Mail | Use it for |
| --- | --- | --- |
| Advisor Finish | `Set-up your Individual(k) plan` | Open the sponsor flow. Not the story. |
| Advisor Finish | `Individual(k) onboarding link sent to {business}` | Advisor notice. Not the story. |
| After DocuSign Finish | `Welcome to your Individual(k) plan` | Story 867081 for Ameriprise, J.P. Morgan, and Pershing. |
| After DocuSign Finish | `Welcome to your Individual(k) plan` | Story 867081 for Ascensus Balance Forward too (template B, confirmed by Erik 2026-11-12). |
| After DocuSign Finish (Group 2.2 only) | `Welcome to your Ascensus Individual(k) Plan` | Story 867081 for Ascensus IK Direct, template A. Not a Group 1 mail. |
| After DocuSign Finish | `Confirmation: {business} Individual(k) onboarding complete` | Plan-document notice. Not the story. |
| After DocuSign Finish | `Completed: Your documents are ready for download` | DocuSign copy. Not the story. |

## What changes by product

| Product | Offering key | Welcome subject | Contribution sentence |
| --- | --- | --- | --- |
| Ameriprise | `AmeripriseBalFwdIk` | `Welcome to your Individual(k) plan` | Names Ameriprise. Fax `218-855-6010` is present. |
| J.P. Morgan | `JPMorganBalFwdIk` | `Welcome to your Individual(k) plan` | Names JP Morgan. This is the sample file. |
| Pershing | `PershingBalFwdIk` | `Welcome to your Individual(k) plan` | Names Pershing. |
| Ascensus Balance Forward | `AscensusBalFwdIk` | `Welcome to your Individual(k) plan` (template B) | Says "your investment provider". Fax `218-855-6010` is present. No Next Steps and no delivery addresses. Erik confirmed this on 2026-11-12. Template A with Next Steps is Group 2.2 only. |

Fees seen on Ameriprise and Pershing: $125 setup, $375 first participant, $150 each extra participant, plus a 0% asset fee. J.P. Morgan landing (2026-11-11) shows $125 setup, $345 first participant, $150 each extra participant. Ascensus Balance Forward landing (2026-11-12) shows $125 setup, $425 first participant, $150 each extra participant, plus a 0% asset fee. Pershing and Ascensus also require a dealer CRD and at least one retirement account number. If the title or logo is the wrong partner, stop.
