# G2.2 IK Daily Fee — visual walkthrough

Plan **550730**. Look at each PNG while listening. DocuSign after shot 24 did not finish in QA (loader hung ~98%).

```mermaid
flowchart LR
  A[01 Portal] --> B[04 Advisor land]
  B --> C[05 Advisor + Dealer]
  C --> D[06 Fund Hybrid]
  D --> E[08 Fees .5%]
  E --> F[10 Adv review]
  F --> G[11 Client land]
  G --> H[12–21 Client spine]
  H --> I[23 Almost done]
  I --> J[24 Doc prep]
```

| Shot | What to notice |
| --- | --- |
| ![portal](screenshots/01-sales-portal-landing.png) | Sales Portal landing — pick IK / Daily / Advisor / Fee / Startup |
| ![filled](screenshots/01b-sales-portal-filled.png) | Portal filled before Generate welcome email |
| ![sent](screenshots/02-sales-portal-email-sent.png) | Email sent successfully |
| ![hang](screenshots/03-hang-tight-redirect.png) | Hang tight redirect into Unqork |
| ![land](screenshots/04-advisor-landing.png) | Advisor landing before dual OTP |
| ![adv](screenshots/05-advisor-information.png) | Advisor information |
| ![dealer](screenshots/05c-dealer-information-complete.png) | Dealer — ZIP + phone required; CRD ≠ advisor |
| ![fund](screenshots/06-fund-lineup.png) | Fund lineup Hybrid tab |
| ![qdia](screenshots/07-fund-lineup-qdia.png) | Hybrid 3(38) confirmation + QDIA age table |
| ![fees](screenshots/08-advisor-fees-filled.png) | Asset-based `.5`% |
| ![ria](screenshots/09b-ria-payment-filled.png) | RIA payment contact |
| ![advrev](screenshots/10-advisor-review-complete.png) | All advisor sections Completed |
| ![client](screenshots/11-client-landing.png) | Client information intro |
| ![more](screenshots/12b-client-business-more-filled.png) | Optional EIN / NAICS / LLC |
| ![xfer](screenshots/13-transferring-existing-plan.png) | Startup → No |
| ![gate](screenshots/14-additional-info-gate.png) | Additional info Yes walks full spine |
| ![elig](screenshots/18-participant-eligibility.png) | Age 21 / service 12 months defaults |
| ![bank](screenshots/21-banking-contributions.png) | Banking optional — Skip OK |
| ![crev](screenshots/22-review-client.png) | Client review |
| ![almost](screenshots/23-almost-done-docusign.png) | Almost done → Let's do it |
| ![prep](screenshots/24-preparing-documents.png) | Preparing documents loader |

Fields: [FIELDS-IK-DAILY-FEE.md](FIELDS-IK-DAILY-FEE.md) · Hub: [README](README.md)
