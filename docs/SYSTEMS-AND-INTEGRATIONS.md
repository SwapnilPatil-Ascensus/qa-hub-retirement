# Systems, APIs, Sagas & Databases (Retirement Onboarding Ecosystem)

> Consolidated from Team White SharePoint (`knowledge/team-white/`), Team Ravens notes (`knowledge/team-ravens/`), DOE/IST QA investigations, and KT sessions. **QA/DEV only for agents.**

---

## 1. End-to-End Platform Architecture

```
  [Entry Channels]                     [Experience Layer]             [Gateway & APIs]
  ├─ DOE G1 (8 Partner Landings) ───┐
  ├─ DOE G2 (BAML / ShareBuilder) ──┼─▶ Unqork (retsupport-qax) ───▶ Kong API Gateway
  ├─ DOE G2.2 (Sales Portal) ───────┤                                  ├─ Onboarding.Api
  └─ IST (Test BOSS / Studio API) ──┘                                  ├─ Sales.Api
                                                                       ├─ Onboarding.Workflow.Api
                                                                       └─ Onboarding.Messaging.Api
                                                                             │
        ┌────────────────────────────────────────────────────────────────────┘
        ▼
  [Messaging & Sagas] (RabbitMQ + MassTransit)
    ├─ InitializePlanDesign ──────▶ Onboarding.Setup.Plan ──▶ ARK (Sybase bps_test) [Plan ID]
    ├─ UpdateBusinessInformation ─▶ Salesforce Connected App (OAuth2) [Opportunity/Contacts]
    ├─ InitializePlanEstablishment▶ ARK Plan Defaults + PAS Init
    ├─ InitializePlanDocuments ───▶ PAS DocGen ──▶ DocuSign Envelope ──▶ Sponsor & Advisor Sign
    └─ InitiatePlanInstallation ──▶ Cliff EDMS (DocumentManagement.Cliff) + Chorus (SS&C) + SF Close
                                         │
                                         ▼
                                   DCA (Edb..DcPlan) + Hangfire DCA Sync Job + Welcome Email
```

---

## 2. Databases ("DBs") & Sensitive Data Encryption

### A. Primary Onboarding SQL Server (`Msvc_Onboarding`)
- **QA Server:** `RDRE1-QDBBEC02,5100` (Windows Auth `RSD\swpatil` works via `Get-QaSql.ps1` / `Get-QaPlanStates.ps1`)
- **DEV Server:** `RDRE1-DDBBE01,2895` (Separate FreshService catalog `469` ticket)
- **PRO Server:** Read-only access pending request (Swapnil only; never queried by agents).

| Table | What it stores | Product Scope | Notes for QA |
| --- | --- | --- | --- |
| `dbo.Onboarding` | Core onboarding record (`Id`, `PlanType`, `PlanId`, `ProductOfferingKey`, `InsertedDateTime`, `UpdatedDateTime`, `IsCancelled`, `IsTestPlan`) | DOE (all groups) | Group 2.2 (`Dynamic:Ascensus`) stores `PlanId` here while leaving `OnboardingState.ArkPlanId` blank |
| `dbo.OnboardingState` | Group 1 state machine (`OnboardingId`, `ArkPlanId`, `CurrentState`, `CliffDocumenId`) | DOE Group 1 | Complete = `CurrentState = 'Final'` and `>= 4` docs (`>= 5` for State Farm) |
| `dbo.CommandState` | Group 2 / MassTransit Saga states (`CurrentState`, `StepHistoryJson`) | DOE Group 2 & modern sagas | Used by Retry endpoint when a saga step fails |
| `dbo.CommandSharedData` | Shared saga context (`CliffDocumenId`, etc.) | DOE Group 2 | Stores Cliff Doc ID for Group 2 DCA integration |
| `dbo.Document` | Generated/indexed document rows (`OnboardingId`, type, status) | DOE | Finished plans typically have 4–8+ rows depending on product/amendments |
| `dbo.OTP` & `dbo.[User]` | One-time verification codes (`LastOtpCodeIssued`, `OtpCodeTypeId`, attempts, block status) | DOE Group 2 / 2.2 | 6-digit codes, 5-min expiry, 5 failed attempts = 30-min block. Read via `Get-QaOtp.ps1` (chat only!) |
| `dbo.DataWriteModel` | CQRS write snippets submitted during flow (**sensitive fields MASKED**) | IST (`investments` data) | Empty for DOE Group 1/2 |
| `dbo.DataReadModel` | CQRS merged data JSON (**sensitive fields MASKED**) | IST | Empty for DOE Group 1/2 |
| `dbo.DataSecureModel` | Key/value pairs **encrypted at rest** via EF `[EncryptProperty]` (`EncryptionHelper`) | DOE / Onboarding | Raw PII stored encrypted so downstream integrations can decrypt securely |
| `investments.CommandCenter` | 314-row IST combination matrix | IST | Exported to `products/ist/IstStudio/App_Data/command-center.json` |
| `investments.CommandCenterUpdates` | Change audit rows for Command Center | IST | Referenced in Onboarding.Api |
| `investments.Funds` | Eligible fund catalog & tickers | IST | Queried by `quicksearch` |
| `investments.AdvisorFavorites` | Saved advisor lineups (up to ~10 per CC code) | IST | Accessed via `GET /investments/{id}/favorites` |

### B. Legacy Recordkeeping & Portal Databases
- **ARK / Sybase (`bps_test` QA / `bps_dev` DEV):** Core recordkeeping system where `Onboarding.Setup.Plan` creates the 6-digit `PlanId`, `InitializeRKSystem`, `InitializeRKPlanDefaults`, and `EstablishPlan`. Verified in ARK web UI (`ark-qa.ascensus.com`) or Sybase.
- **DCA EDB (`Edb..DcPlan`, `EnterpriseDocument`, `PlanFile`, `PlanFileCategory`):** Digital Client Access database (`Select PlatformInternalPlanId_vc AS ARKPlanId, * FROM Edb..DcPlan`). A Hangfire/PDX job pulls Adoption Agreement / RCMA PDFs from Cliff (`DOCUMENT_MANAGEMENT`) into EDB so plans & docs appear on DCA (`PlanDocuments.cshtml`).

---

## 3. Microservices, APIs & Gateways

| Service | Purpose | QA Swagger / Endpoint |
| --- | --- | --- |
| **Kong Gateway** | API gateway, IP whitelisting, routing, SecureAuth token plugins | Routes `/onboarding/*` and `/sales/*` |
| **Onboarding.Api** | Main BFF for Unqork (DOE submissions, OTP `/security/{id}/otps`, IST `/investments`, DCA document sync) | `internal-api-qa.ascensus.com/onboarding/api/swagger/index.html` |
| **Sales.Api** | Backend for Group 2.2 Sales Portal (`Dynamic:Ascensus`, welcome email trigger) | `internal-api-qa.ascensus.com/sales/api/swagger/index.html` |
| **Onboarding.Workflow.Api** | Legacy/workflow step orchestration | `internal-api-qa.ascensus.com/onboarding/workflow/api/swagger/index.html` |
| **Onboarding.Messaging.Api** | MassTransit RabbitMQ host, **Saga Retry endpoint**, PAS expected-docs config (`PasExpectedDocuments:Requirements`, `DocumentMapping:DocumentTypes`) | `internal-api-qa.ascensus.com/onboarding/messaging/api/swagger/index.html` |
| **Onboarding.Setup.Plan** | Calls ARK & PAS (`GeneratePASDocuments`, `VerifyingDocumentsStatus`, `ProcessPASDocumentsData`); exposes **Plan Creation Status Dashboard** | `internal-api-qa.ascensus.com/onboarding/setup/plan/PlanSetup/PlanCreationStatus` |
| **DocumentManagement.Cliff** | Wrapper over Cliff SOAP `AxServicesInterface.asmx` (`DOCUMENT_MANAGEMENT` application) | `internal-api-qa.ascensus.com/documentmanagement/cliff/swagger/index.html` |
| **Batch.Onboarding.MerrillLynchAccountSetup** | Tracks active BAML plans (`IKA241XA.PAIFLEIP.txt` outbound) | `internal-api-qa.ascensus.com/batch/onboarding/merrilllynchaccountsetup/swagger/index.html` |

---

## 4. MassTransit Sagas, States & Failure Troubleshooting

| Saga | Sequence & Purpose | Key Pending / Normal States | Failure States & Notes |
| --- | --- | --- | --- |
| `InitializePlanDesign` | Saves Unqork/Purchase design data & creates Plan ID in ARK | `SavePlanDesignDataSubmitted` -> `PlanIdCreationPending` -> `CreatePlanInArkSubmitted` | `SavePlanDesignDataFailed`, `CreatePlanInArkFailed` (both idempotent & retryable) |
| `UpdateBusinessInformation` | Validates & creates/updates Opportunity + Contacts in Salesforce | `ValidateOpportunityAndContactDataSubmitted` -> `CreateOpportunityInSalesforceSubmitted` | `AwaitingCompleteOpportunityAndContactData` (Final), `CreateOpportunityInSalesforceFailed` |
| `InitiatePlanTransfer` | Transfers prior plan docs to Cliff & creates Chorus work item | `SendDocumentsToCliffSubmitted` -> `CreateChorusWorkItemSubmitted` -> `SendPriorPlanDocsToChorusSubmitted` | `*Failed` (retryable; non-idempotent) |
| `InitiateStartupPlan` | Creates Chorus work item assigning installation coordinator | `AssignInstallationCoordinatorSubmitted` | `AssignInstallationCoordinatorFailed` |
| `InitializePlanEstablishment` | Establishes plan in ARK (RK System, Defaults, Establish) & PAS | `EstablishPlanSubmitted` | `InitializeRKSystemFailed`, `InitializeRKPlanDefaultsFailed`, `EstablishPlanFailed`, `ComplianceCheckFailed` (Final) |
| `InitializePlanDocuments` | Generates & validates PAS Adoption / Fee package before DocuSign | `GeneratePASDocumentsSubmitted` -> `VerifyingDocumentsStatus` -> `ProcessPASDocumentsDataSubmitted` -> `UpdatePASDocumentsStatusSubmitted` | `VerifyPlanDocumentsStatusTimedOut` (~5 min), `ProcessPASDocumentsDataFailed` -> sets `documentSignatureSkipped=true`, `documentSignatureSkippedReason="Technical Issues"` after ~15s! |
| `InitiatePlanInstallation` | Post-DocuSign: Audit PEK, Upload to Cliff, PAS status, Chorus NB install, Close SF Opportunity | `CreateAuditDocumentPekSubmitted` -> `UploadDocumentToCliffSubmitted` -> `CreateNBInstallChorusWorkItemSubmitted` -> `CloseOpportunityInSalesforceSubmitted` | Continues through all steps even if one fails (`CompletedWithFailures` in `StepHistoryJson`) |
| `PrefillSponsorEmail` | Prefills sponsor email in Unqork | `PrefillSponsorEmailSubmitted` | `PrefillSponsorEmailFailed` |

> **QA Mocking Trick:** Any Command/Saga request supports `"mockConfig": { "defaultBehavior": "Execute"|"Success"|"Fail", "consumerBehaviors": { "ConsumerName": "Fail" } }` (e.g., `MockPASComplianceFailed`, `MockInitializePlanInPASFailed`) so QA can test failure UI paths without breaking PAS!

---

## 5. Downstream Systems & File Shares

- **PAS (Plan Adoption System):** Generates plan documents into `\\ntprowebfs\dotnet\{env}\pas\Temp\FulFillment\FulFillment_{PlanId}` before Onboarding.Api validates and stages accepted packages to `\\nt1.rsd.crumprsd.com\bisys\New_Business\Onboarding\{env}\{onboardingId}`.
- **DocuSign (`apps-d.docusign.com` demo):** Receives staged/PAS PDFs, displays `"In Process"` watermark on pre-sign views, stamps signatures & dates upon Finish, and redirects back with `event=signing_complete`.
- **Cliff (EDMS QA: `cliff.qa.internal.ascensus.com/edms/Main.aspx`):** Stores indexed PDFs under `Application = DOCUMENT_MANAGEMENT` (`BusinessUnit=PSG`, `TransactionType=PLAN EST KIT`, `DocumentType=PEK`).
- **Chorus (SS&C BETA QA: `bpcascncbeta.ssnc.direct`):** BPM work items (`INSTLRTMNT` business area, queue `PRIMARY`) for installation coordinators, transfer documents, and exceptions.
- **Test BOSS (`testboss.newportgroup.com`) & Newport Partner Dashboard (`qa.newportgroup.com/partner/dashboard`):** Used by internal/partner staff to manage sponsor accounts, impersonate Test Sponsor Access, and manage Digital IST Plans.
- **TrakIT:** Release/implementation change tickets (e.g., `TrakIT 29415`), scheduling, implementation checklists, and production checkout sign-offs.
- **LogRocket (`smallbusinessonboarding-qa`):** Captures Unqork DOM + network waterfalls for 30 days in QA/DEV so QA can audit PII masking (`███` vs blank vs cleartext).
