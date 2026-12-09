# Glossary

> Terms used across this module. Business terms follow the existing KB; framework terms are defined here.

## Business and platform

| Term | Meaning |
|------|---------|
| **DOE** | Digital Onboarding Experience — Unqork front end plus Team White APIs for setting up retirement plans |
| **Individual(k) / IK** | Single-owner 401(k) plan product (also written Solo(k)) |
| **Group plan** | Multi-employee 401(k) plan product |
| **Offering key** | Platform identifier of a partner product (for example `AmundiDailyIk`); drives landing copy, fees and flow |
| **Group 1 / 2 / 2.2** | Release groups of partners: Group 1 = eight IK partners; Group 2 = BAML and ShareBuilder; Group 2.2 = Sales Portal and further partner products |
| **Advisor / Sponsor** | Advisor sells the plan and starts the onboarding; sponsor is the business owner who completes and signs |
| **Onboarding ID** | Platform identifier of one onboarding; the join key between UI, API and logs |
| **Blob** | The saved JSON data set for an onboarding (advisor blob, sponsor blob), stored with sensitive fields masked |
| **CQRS write/read model** | Onboarding data is written to one model and projected to a read model, so reads can lag writes (eventual consistency) |
| **Hard stop** | A blocking condition (for example duplicate EIN) that moves the onboarding to Follow up |
| **OTP** | One-time passcode used to sign the sponsor in |
| **CRD** | Central Registration Depository number of an advisor or dealer |
| **Rep ID / Agent number** | Representative identifier (Victory, Level Comp) / State Farm agent identifier |
| **PAS** | Package/document assembly system that builds the plan documents |
| **ARK** | Core recordkeeping platform where the plan is established |
| **Cliff** | Document repository |
| **Chorus** | Work-item/operations system receiving a work item per onboarding |
| **DCA** | Partner dashboard and document-replication area (repo `DCA`) |
| **Kong / SecureAuth** | API gateway / identity provider (realm 288) issuing tokens for the Kong route |
| **DocuSign / Sertifi** | E-signature vendors used by different flows |
| **Saga / MassTransit / RabbitMQ** | Messaging stack that drives asynchronous workflow steps |
| **Hangfire** | Background job scheduler (expiration, reminders, replication) |
| **Unqork** | No-code platform that hosts the DOE screens (Ravens team) |
| **Ravens / White / Archers** | Teams: Ravens = supports the DOE UI/Unqork; White = APIs/platform; Archers = owner of the "TeamArchersSatellite" SharePoint site that holds QA notes, offering-key analysis and risk pages |
| **TFS** | Team Foundation Server (on-premises); the org's work-item and test-plan system |
| **BAML** | Bank of America Merrill Lynch (Merrill Edge entry) |
| **IST** | Investment Selection Tool (Group 2.2 related) |

## Framework terms

| Term | Meaning |
|------|---------|
| **Scenario** | Test data object for one onboarding (built by `OnboardingScenarioBuilder`) |
| **Flow** | A journey class that drives the UI with a scenario (`AdvisorFlow`) |
| **Page / Component** | Screen class / reusable Unqork control wrapper |
| **Ledger (`SubmissionLedger`)** | Append-only record of values entered in the UI, used as the expected side of the comparison |
| **Field map** | JSON mapping from UI keys to saved-data paths, with transforms and rules |
| **Transform** | Normalisation applied to both sides before comparing (trim, digits-only, date format, mask) |
| **Submitted-vs-saved** | Comparison of the ledger with data fetched from the read API |
| **Eventually** | Polling helper for eventually consistent reads |
| **Preflight** | Environment-readiness suite that gates a run |
| **Evidence bundle** | Trace, screenshot, ledger, comparison report, API log and test log for one test |
| **Quarantine** | Temporary category for a flaky test with owner and expiry |
| **Known issue** | Attribute marking a failure caused by an already-logged product defect until an expiry date |
| **Manual twin** | The manual case (`TC-…`) that an automated test mirrors |
| **ADR** | Architecture Decision Record |
| **Spike** | Time-boxed investigation that produces a decision, not production code |
| **EnvironmentGuard** | Safety component that refuses to run against non-QA hosts |

## Confidence tags

| Tag | Meaning |
|-----|---------|
| `[Doc]` | Stated in a KB page or release note |
| `[Seen]` | Observed live in QA during exploration |
| `[Guess]` | Inference; verify before relying on it |
| `[Research]` | From an external reference |
| `[NEED_INPUT]` | A person must answer |
