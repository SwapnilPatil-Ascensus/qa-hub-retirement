# DOE product documentation (Team Ravens)

Concept-level, diagram-first documentation of the **Digital Onboarding Experience**, built from SharePoint pages plus hands-on QA exploration (2026-11-05).

```mermaid
flowchart LR
    A[1 Sales] --> B[2 Plan Initiation<br/>advisor / sponsor info]
    B --> C[3 Plan Design<br/>funds, eligibility, fees]
    C --> D[4 Completion & Activation<br/>sign, ARK, PAS docs]
    classDef g1 fill:#e3f2fd,stroke:#1565c0;
    class B,C,D g1;
```

| # | Document | Use it for |
| - | --- | --- |
| 01 | [What is DOE](01-what-is-doe.md) | business concept, groups, stages |
| 02 | [QA links and partner matrix](02-qa-links-and-partner-matrix.md) | which URL = which partner/product |
| 03 | [Workflows and diagrams](03-workflows-and-diagrams.md) | landscape, sequences, saga states |
| 04 | [Page-by-page walkthrough](04-page-by-page-walkthrough.md) | screenshots and field lists |
| 05 | [Test strategy and coverage](05-test-strategy-and-coverage.md) | what to test, matrix, risks |
| 06 | [Exploration log](06-exploration-log.md) | findings, limitations, questions |
| - | [QA tester profile](qa-tester-profile.md) | name, email, and phone for QA runs |
| - | [IST and Sales Portal workflow](08-ist-workflow.md) | screen order for IST and Group 2.2 Sales Portal |
| - | [Ameriprise email sequence](09-group1-ameriprise-email-sequence.md) | advisor screens, sponsor screens, and which mail is the Welcome |
| - | [Group 1 onboarding flow](10-group1-onboarding-flow.md) | screen order and how the plan id reaches the Welcome mail |
| - | [Product links (source)](DOE-Product-Links-source.md) | SharePoint product-link page, credentials removed |
| - | [`ravens-site-docs/`](ravens-site-docs/) | Ravens site pages |

Deeper technical references (Team White): [`../../team-white/`](../../team-white/README.md). Unqork: [`../../unqork/`](../../unqork/README.md).

Coverage at a glance (QA only):
| Area | Status |
| --- | --- |
| Group 1 landing pages (8 partners) | explored (all 8 + preview + dashboard) |
| Group 1 advisor flow | partial (Firm Information, Dealer) |
| Group 2 BAML IK / Group | landing reached |
| Group 2 ShareBuilder simulator | landing reached |
| Group 2.2 Sales Portal | Ascensus IK Direct Balance Forward submitted 2026-11-12. Plan 536878, QA Oak Supply. Welcome at 11:25 AM matches template A. |
| Sponsor flow, DocuSign | Ameriprise 536668, J.P. Morgan 536669, and Pershing 536670 signed on QA DocuSign demo, 2026-11-11. Each Welcome mail matches template B. Ascensus plan 536671 signed 2026-11-11. Its Welcome mail (7:14 PM) matches Erik's Group 1 sample. Ascensus retry plan 536869 signed 2026-11-12. Its Welcome mail (9:12 AM) matches it too. Erik approved Group 1 on 2026-11-12. Group 2.2 plan 536878 signed the same day. |
