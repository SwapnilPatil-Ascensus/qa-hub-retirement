# 03 — Repository structure

> **Purpose:** the exact folder layout of the future framework repository, what each folder is for, and the conventions for branches and files. The layout is intentionally *small*: **two libraries' worth of code in one framework project, one test project, one unit-test project.**

## 1. Solution layout

```text
doe-qa-automation/                         ← repository root (name proposal)
├── DOE.QA.sln
├── global.json                            pins the .NET SDK
├── Directory.Build.props                  shared settings: nullable, analyzers, warnings-as-errors
├── Directory.Packages.props               central NuGet versions (one place to upgrade)
├── .editorconfig                          style rules enforced in CI
├── .gitignore                             artifacts/, *.user, appsettings.*.local.json, secrets
├── README.md                              5-minute quick start
│
├── src/
│   ├── DOE.QA.Framework/                  the reusable library (all layers)
│   │   ├── Config/
│   │   │   ├── TestSettings.cs
│   │   │   ├── EnvironmentGuard.cs
│   │   │   └── SecretsProvider.cs
│   │   ├── Logging/
│   │   │   ├── LoggingSetup.cs
│   │   │   └── TestLogContext.cs
│   │   ├── Data/
│   │   │   ├── PartnerProfile.cs
│   │   │   ├── PartnerCatalog.cs
│   │   │   ├── OnboardingScenario.cs
│   │   │   ├── Builders/              OnboardingScenarioBuilder.cs, AdvisorBuilder.cs, SponsorBuilder.cs, ParticipantBuilder.cs
│   │   │   └── Reference/             ReferenceDataReader.cs (CRDs, routing numbers, funds)
│   │   ├── Ui/
│   │   │   ├── Components/            UnqorkTextInput.cs, UnqorkSelect.cs, UnqorkRadio.cs, UnqorkCheckbox.cs, UnqorkButton.cs, UnqorkDatePicker.cs
│   │   │   ├── Pages/                 LandingPage.cs, StartPage.cs, FirmInformationPage.cs, DealerInformationPage.cs, PlanDetailsPage.cs, FundsPage.cs, …
│   │   │   ├── Flows/                 AdvisorFlow.cs, SponsorFlow.cs, SalesPortalFlow.cs, DashboardFlow.cs
│   │   │   └── SubmissionLedger.cs
│   │   ├── Api/
│   │   │   ├── Generated/             (NSwag output — never edited by hand)
│   │   │   ├── OnboardingApi.cs       facade with intention-revealing methods
│   │   │   ├── WorkflowApi.cs
│   │   │   ├── Eventually.cs          polling helper
│   │   │   └── ApiCallLogHandler.cs   logs request/response (masked) for evidence
│   │   ├── Validation/
│   │   │   ├── ComparisonEngine.cs
│   │   │   ├── ComparisonReport.cs
│   │   │   ├── FieldMap.cs, FieldMapLoader.cs
│   │   │   ├── Transforms.cs
│   │   │   ├── ContentVerifier.cs
│   │   │   ├── ForbiddenText.cs
│   │   │   └── PasDocumentRules.cs
│   │   ├── Integrations/
│   │   │   ├── Otp/                   IOtpCodeProvider.cs, FixedCodeOtpProvider.cs, MailboxOtpProvider.cs, DbOtpProvider.cs (off)
│   │   │   ├── Mail/                  IMailbox.cs, GraphMailbox.cs
│   │   │   ├── Tfs/                   TfsTestCaseAttribute.cs, TfsResultPublisher.cs
│   │   │   ├── Downstream/            IChorusProbe.cs, ISalesforceProbe.cs … (Phase 3)
│   │   │   └── LogRocket/             LogRocketSessionLink.cs (optional)
│   │   ├── Reporting/
│   │   │   ├── EvidenceBundle.cs
│   │   │   ├── AllureHelpers.cs
│   │   │   └── CoverageMatrixGenerator.cs
│   │   └── Testing/
│   │       ├── DoeUiTest.cs           base class (trace, guard, ledger, logging)
│   │       ├── DoeApiTest.cs
│   │       ├── TestCategories.cs
│   │       └── AssertEx.cs            small helpers around Assert.Multiple
│   │
│   └── DOE.QA.Tools/                  (optional) console helpers: DictionaryImporter, SwaggerExport, AriaSnapshotUpdater
│
├── tests/
│   ├── DOE.QA.Tests/                  the actual test suites, selected by category/property
│   │   ├── Preflight/                 EnvironmentReadinessTests.cs
│   │   ├── Smoke/                     EntryPointSmokeTests.cs
│   │   ├── Content/                   LandingContentTests.cs, ForbiddenTextTests.cs
│   │   ├── Group1/                    AdvisorFlowTests.cs, SponsorFlowTests.cs, PayloadCompletenessTests.cs
│   │   ├── Group2/                    BamlFlowTests.cs, ShareBuilderFlowTests.cs
│   │   ├── Group22/                   SalesPortalTests.cs, PartnerProductTests.cs
│   │   ├── Dashboard/                 InternalDashboardTests.cs, PartnerDashboardTests.cs
│   │   ├── Integration/               WorkflowTests.cs, DocumentsTests.cs, EmailTests.cs
│   │   ├── Api/                       ContractDriftTests.cs, ReadEndpointShapeTests.cs
│   │   ├── A11y/                      AxeScanTests.cs
│   │   └── appsettings.json
│   └── DOE.QA.Framework.Tests/        fast unit tests (no browser): comparison engine, transforms, builders, field-map loader
│
├── config/
│   ├── appsettings.qa.json            non-secret environment profile
│   ├── allure/                        categories.json, environment writer config
│   └── teamcity/                      build step scripts (optional)
├── contracts/                         exported Swagger JSON per service (versioned) + `README.md` on how to refresh
├── test-data/
│   ├── field-maps/                    group1.common.json, victory.override.json, statefarm.override.json, …
│   ├── expected-content/              <offering>.<screen>.json
│   ├── aria-snapshots/                <screen>.<offering>.yml
│   ├── reference/                     crd-numbers.json, routing-numbers.json, fund-universe.json
│   ├── rules/                         pas-expected-documents.json, forbidden-text.json, module-map.json
│   └── scenarios/                     named scenarios for special cases (edge data)
├── tools/                             PowerShell: Install-PlaywrightBrowsers.ps1, Run-Smoke.ps1, Build-CoverageMatrix.ps1, Export-Swagger.ps1
├── ci/                                pipeline definitions / TeamCity settings export
├── docs/                              living docs (copy of the relevant KB pages + ADRs + runbook)
│   ├── adr/
│   ├── runbook-triage.md
│   └── how-to-add-a-partner.md
└── artifacts/                         (gitignored) traces, screenshots, logs, allure-results, reports
```

## 2. Why this shape

| Choice | Reason |
|--------|--------|
| One framework project (not `Core`, `Ui`, `Api`, `Common`, `Utils`…) | Fewer references and build errors; namespaces give the same separation. Split only when a second consuming project appears |
| Tests organised by **suite/area** folders, selected by **category** at runtime | A tester finds "Smoke" or "Group1" by folder; CI selects by filter |
| `test-data/` outside code | QA can edit field maps and expected copy without touching C# |
| `contracts/` in git | Swagger is part of the review: an API change shows up as a diff in a PR |
| `tools/` PowerShell | Windows-first org; no extra runtime to install |
| `artifacts/` ignored | Nothing generated is ever committed |

## 3. Project settings (summary)

| Setting | Value |
|---------|-------|
| `Nullable` | `enable` |
| `ImplicitUsings` | `enable` |
| `TreatWarningsAsErrors` | `true` (analyzers on) |
| `LangVersion` | latest supported |
| `EnforceCodeStyleInBuild` | `true` |
| Package versions | centrally managed in `Directory.Packages.props` |
| Test project output | `artifacts/` via `TestContext.AddTestAttachment` and a base folder from config |

## 4. Git conventions

| Topic | Rule |
|-------|------|
| Branching | `main` (always runnable) + short-lived `feature/<tfs-id>-<short-slug>`; no long-lived branches |
| Commits | `#<tfs-id> <imperative summary>` — e.g. `#812345 Add State Farm agent-number field map` |
| PRs | One purpose, ≤ 400 changed lines where possible, checklist from [03-refactoring-and-review-checklist](../02-standards/03-refactoring-and-review-checklist.md) |
| Required checks | Build + format + analyzers + `DOE.QA.Framework.Tests` + `Smoke` subset on QA |
| Protected | `main` requires 1 reviewer who is not the author |
| Tags | `vYYYY.MM.N` when a stable baseline is cut |

## 5. File templates

**Test file header** (every test class):

```csharp
/// <summary>
/// Group 1 advisor journey — verifies the screens AND that saved data equals entered data.
/// Manual twin: TC-ADV-020 … TC-ADV-033 in 03-manual-test-cases/02-advisor-flow.md
/// Parallelism: one fixture per offering (see PartnerCatalog.Group1).
/// </summary>
```

**Field-map file header** (JSON has no comments, so use a `meta` block):

```json
{
  "meta": { "name": "group1.common", "source": "Data Dictionary Group 1 v?", "owner": "QA", "lastReviewed": "2026-11-06" },
  "fields": [ … ]
}
```

## 6. Quick start target (what the root README must achieve)

```powershell
git clone <repo>; cd doe-qa-automation
dotnet build
pwsh tools/Install-PlaywrightBrowsers.ps1
dotnet user-secrets set "Otp:FixedCode" "<ask team lead>" --project tests/DOE.QA.Tests
dotnet test --filter "Category=Smoke"          # ≤ 10 minutes, headed with -- Ui.Headless=false
```

A new tester must be able to do this on day one without help; if it needs more steps, the README is wrong.
