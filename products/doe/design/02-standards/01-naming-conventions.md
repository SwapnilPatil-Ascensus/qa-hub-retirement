# 01 — Naming conventions

> **Purpose:** one naming scheme for code, tests, data files, test cases, branches and artifacts, so any QA engineer can guess where something is and what it does. Based on Microsoft C# conventions plus DOE-specific rules.

## 1. Golden rules

1. **Names describe intent, not mechanics.** `EnterBusinessNameAsync`, not `TypeInField3Async`.
2. **No abbreviations** unless they are domain words everyone uses: `Id`, `Url`, `Api`, `Ui`, `Otp`, `Ein`, `Ssn`, `Crd`, `Pas`, `Tfs`, `Dob`.
3. **Unqork property IDs stay verbatim** (`advisorFirstName`, `planEffectiveDateNew`) wherever they appear as *strings* (field maps, ledger keys). Do not "prettify" them — they are the join key with the platform.
4. **One name, one meaning.** Don't call the same thing "sponsor", "employer" and "business" in different places: use the product glossary (`Sponsor`, `Advisor`, `Offering`, `Onboarding`).
5. **The file name = the type name; the namespace = the folder.**

## 2. C# code

| Element | Convention | Example |
|---------|-----------|---------|
| Namespace | `DOE.QA.<Layer>[.<Area>]` | `DOE.QA.Framework.Ui.Pages` |
| Class / record / enum / struct | `PascalCase`, noun | `FirmInformationPage`, `ComparisonReport` |
| Interface | `I` + PascalCase | `IOtpCodeProvider` |
| Method | `PascalCase`, verb phrase; async methods end with `Async` | `CompleteAsync`, `WaitForAdvisorBlobAsync` |
| Boolean members | `Is/Has/Can/Should` prefix | `HasDealerCrd`, `IsMasked` |
| Property | `PascalCase` | `OfferingKey` |
| Private field | `_camelCase` | `_ledger` |
| Local / parameter | `camelCase` | `scenario`, `timeout` |
| Constant | `PascalCase` | `DefaultTimeoutSeconds` |
| Enum | singular `PascalCase`; flags plural | `PlanType.IndividualK` |
| Generic parameter | `T` or `T<Meaning>` | `TResult` |
| Extension class | `<Type>Extensions` | `LocatorExtensions` |
| Exception | `…Exception` | `EnvironmentGuardException` |
| Attribute | `…Attribute` (usage omits suffix) | `TfsTestCaseAttribute` |

### DOE-specific suffixes

| Kind | Suffix/pattern | Example |
|------|----------------|---------|
| Page object | `…Page` | `LandingPage`, `PlanDetailsPage` |
| Unqork control wrapper | `Unqork…` | `UnqorkSelect`, `UnqorkDatePicker` |
| Flow | `…Flow` | `AdvisorFlow`, `SponsorFlow` |
| Builder | `…Builder` | `OnboardingScenarioBuilder` |
| API facade | `…Api` | `OnboardingApi` |
| Provider/adapter | `…Provider` / `…Probe` / `…Mailbox` | `FixedCodeOtpProvider`, `ChorusProbe` |
| Test class | `…Tests` | `AdvisorFlowTests` |
| Test base class | `Doe…Test` | `DoeUiTest` |

### Locator members inside pages

`<Purpose><ControlType>`: `BusinessNameInput`, `StateSelect`, `ContinueButton`, `AutoEnrollmentRadio`. Never `Field1`, `Btn`, `Elem`.

## 3. Tests

### 3.1 Test method names

`<Action>_<Scenario>_<ExpectedOutcome>` — readable as a sentence, no `Test` prefix.

| Good | Bad |
|------|-----|
| `SubmitAdvisorFlow_NewPlan_SavesAdvisorDataAsEntered` | `Test1`, `AdvisorTest` |
| `StartForm_InvalidEmail_ShowsFormatMessage` | `TestEmailValidation` |
| `LandingPage_VictoryFees_MatchApprovedCopy` | `CheckFees` |
| `OtpSignIn_FiveWrongCodes_BlocksFurtherAttempts` | `OtpNegative` |

### 3.2 Test identifiers (manual ↔ automated)

| Item | Pattern | Example |
|------|---------|---------|
| Manual/automated case ID | `TC-<AREA>-<NNN>` | `TC-ADV-020` |
| Area codes | `LND` landing · `ADV` advisor · `SPN` sponsor · `G2` Group 2 · `SP` Sales Portal/Group 2.2 · `DSH` dashboards · `XC` cross-cutting · `INT` integration/data | |
| Variant suffix (automated data-driven) | `-<offering short>` | `TC-LND-002-VIC` |
| Preflight | `PF-<NNN>` | `PF-004` |
| Spike | `S-<NN>` | `S-02` |

IDs are **never reused**; retired cases are marked `Retired`, not renumbered.

### 3.3 Categories and properties (constants only)

Categories live in `TestCategories` (`Preflight`, `Smoke`, `Content`, `Functional`, `Regression`, `Integration`, `Dashboard`, `A11y`, `ApiContract`, `Quarantine`, `Network`). Property keys: `Group`, `Offering`, `PlanType`, `Priority`, `ManualTwin`, `TfsTestCaseId`. **No string literals** in test attributes — use the constants.

## 4. Files and folders

| Type | Convention | Example |
|------|-----------|---------|
| C# files | Type name | `AdvisorFlow.cs` |
| Folders | `PascalCase` for code | `Ui/Components` |
| JSON data | `kebab-case` + role | `group1.common.field-map.json`, `victory.landing.expected-content.json` |
| ARIA snapshots | `<screen>.<offering>.yml` | `landing.AmundiDailyIk.yml` |
| Docs | `NN-kebab-case.md` | `04-logging-and-troubleshooting.md` |
| PowerShell tools | `Verb-Noun.ps1` | `Build-CoverageMatrix.ps1` |
| Config | `appsettings.<env>.json` (lowercase env) | `appsettings.qa.json` |

Offering keys appear **exactly as in the platform** (`AmundiDailyIk`, `AscensusDailyFBIk`) wherever they are identifiers; display names (Victory) are for humans and reports only, via `PartnerProfile.DisplayName`.

## 5. Git

| Item | Convention | Example |
|------|-----------|---------|
| Branch | `feature/<tfs-id>-<slug>`, `fix/<tfs-id>-<slug>`, `docs/<slug>` | `feature/812345-state-farm-field-map` |
| Commit | `#<tfs-id> <imperative, ≤ 72 chars>` | `#812345 Add State Farm agent-number mapping` |
| PR title | Same as commit; body links the TFS item and manual case IDs | |
| Tag | `vYYYY.MM.N` | `v2027.02.1` |

## 6. Runtime artifacts and data

| Item | Pattern | Example |
|------|---------|---------|
| Run ID | `yyyyMMdd-HHmm-<4hex>` | `20261109-1432-a7c1` |
| Artifact folder | `artifacts/<runId>/<suite>/<testId>-<shortHash>/` | `artifacts/20261109-1432-a7c1/Regression/TC-ADV-020-3fa2/` |
| Evidence files | fixed names | `trace.zip`, `screenshot-final.png`, `ledger.json`, `comparison-report.html`, `api-calls.jsonl`, `test.log.jsonl` |
| Test data (business name) | `QA-AUTO <short offering> <runId>` | `QA-AUTO AscDailyFB 20261109-1432-a7c1` |

## 7. Configuration keys

`PascalCase:PascalCase` for hierarchical settings (`Ui:BaseUrl`, `Timeouts:EventuallySeconds`), environment-variable form `Ui__BaseUrl`. Feature switches under `Features:`.

## 8. Quick checklist for reviewers

- [ ] Could a new teammate guess what this does from its name alone?
- [ ] Is every string key either an Unqork property ID or a constant?
- [ ] Test name is an action → scenario → outcome sentence?
- [ ] Case IDs follow `TC-<AREA>-<NNN>` and exist in the manual library?
- [ ] No `Util`, `Helper`, `Manager`, `Common`, `Misc` classes (name by responsibility instead).
