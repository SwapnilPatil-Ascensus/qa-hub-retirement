# 03 — Spikes and first tasks (Phase 0 checklist)

> **Purpose:** the time-boxed investigations that turn assumptions into facts before the build starts, plus the first 20 backlog items. Each spike has a question, how to answer it, a timebox, what to record, and the decision it unlocks.

## 1. Spikes

| ID | Question | How | Timebox | Record | Unlocks |
|----|----------|-----|:-------:|--------|---------|
| **S-01** | What is the most stable locator strategy for Unqork controls (shadow DOM, custom state select, masked phone, debug fields)? | Open Victory landing + Firm Information with Playwright codegen/inspector; try role/label/test-id locators; confirm shadow DOM is *open*; check the QA debug field `Onboarding ID`; list control types encountered | 1 day | Locator ADR (+ table of control type → strategy); list of unstable controls | `Unqork*` components, ADR-002 revisit |
| **S-02** | Which Onboarding.Api routes return advisor blob, sponsor blob, status, plan? Token needed on internal URL? Is Swagger accurate enough to generate a client? | Download each `swagger.json` (QA, on VPN); read with Swagger UI; call `GET`s against a known onboarding (from the dashboard or a manual run); compare with the dashboard plan-modal data; try NSwag generation | 1.5 days | Endpoint table (route, auth, response shape, sample masked); `contracts/*.json`; go/no-go | Verification engine; fallback ladder |
| **S-03** | How to pass the OTP in QA? | Ask White about a QA fixed-code flag/bypass; if none, test mailbox delivery latency and extraction; as last resort ask for a read-only way to fetch codes | 0.5 day | Chosen `IOtpCodeProvider` strategy; credentials request | Sponsor automation |
| **S-04** | What automation already exists, what is current, who owns it? | Inventory Team White Playwright suites (Group 1, Group 2 EndToEnd, DCA dashboard), TFS plans 647787/658093/656891, runner type (NUnit/MSTest), target framework, CI jobs; run Group 1 suite locally | 1 day | Reuse/adopt/retire table; page objects worth porting | Avoid duplication; confirm runner |
| **S-05** | What TFS version? Which REST/import features work? Permissions? | `GET <tfs>/_apis/connectionData`; try importing 2 sample cases from the generated CSV into a sandbox plan; test creating a test run via REST with a PAT | 0.5 day | Version, API versions, permissions, area/iteration paths | TFS import & result publisher design |
| **S-06** | Can CI run this? | Check TeamCity agents: .NET SDK, PowerShell 7, network to QA UI/API, browser install allowed, Node for Allure, disk; test a "hello Playwright" job | 1 day | Agent requirement list; blockers | Pipelines; reporting choices |
| **S-07** | Which accounts and reference data exist? Is there cleanup/retention? | Ask for personal dashboard accounts (internal + partner), valid CRDs/dealer numbers/routing numbers, EIN-safe prefix, QA data retention; test EIN lookup endpoint | 0.5 day | Account list (no secrets), `reference/*.json` seed | Data layer, dashboard suite |
| **S-08** | Can DocuSign/Sertifi be automated or stubbed in QA? Which e-sign vendor per offering? | Ask White/Ravens; inspect sponsor flow up to "sent for signature"; check for a QA bypass | 0.5 day | Decision: stop at "sent", or stub | Sponsor end-to-end scope |
| **S-09** | Can we verify emails? | Identify test mailbox type (Exchange Online?), plus-addressing support, Graph app registration feasibility | 0.5 day | Mailbox strategy | Email suite |
| **S-10** | Do generated clients compile and behave? | Run NSwag/Kiota on exported specs; call two endpoints; evaluate readability | 0.5 day | Tool choice (NSwag vs Kiota vs hand-written) | ADR-004 confirmation |
| **S-11** | Where does the repo live and who may merge? | Agree with QA lead/DevOps (TFS Git project, branch policies) | 0.25 day | Repo URL, policies | Everything |
| **S-12** | What manual assets already exist (SharePoint workbooks, BAT feedback, Group 1 results 2025-07-18)? | Open the Readiness site workbooks listed in `unqork/sharepoint-unqork-index.md`; map to `TC-` areas; mark duplicates | 1 day | Gap list; Group 2.2 offering keys (Q13) | Library completeness |

Total ≈ 9 person-days if run one after another. Only the **critical five** (S-01, S-02, S-03, S-04, S-06 ≈ 5 days) must finish inside Phase 0; the rest (S-05, S-07, S-08, S-09, S-10, S-11, S-12) are mostly conversations and ride along in the gaps of Phase 1. That is why Phase 0 is estimated at 5 person-days.

## 2. Spike report template

```markdown
# S-0X — Title
Question:
Method (what I actually did):
Findings (facts, with evidence links/screenshots):
Decision:
Impact on plan/design (docs to update):
Follow-ups (owner, date):
```

Store reports in `docs/spikes/` of the future repository; update [04-gaps…](../00-strategy/04-gaps-assumptions-and-open-questions.md) when a question is answered.

## 3. First 20 backlog items (Phase 0–1)

| # | Item | Phase | Size |
|---|------|:-----:|:----:|
| 1 | Confirm decisions D1–D10 with stakeholders (README) | 0 | S |
| 2 | Run spikes S-01 … S-12; publish reports | 0 | L |
| 3 | Create repository + branch policies; add `.editorconfig`, `Directory.*.props`, `global.json` | 0 | S |
| 4 | Create solution and three projects; CI build (PR validation) | 0 | M |
| 5 | `TestSettings` + config layering + `EnvironmentGuard` + unit tests | 1 | S |
| 6 | Logging setup + `TestLogContext` + evidence folder writer | 1 | S |
| 7 | `DoeUiTest` base (trace, ledger, screenshot-on-failure) | 1 | M |
| 8 | `UnqorkTextInput`, `UnqorkSelect`, `UnqorkButton`, `UnqorkRadio` | 1 | M |
| 9 | `SubmissionLedger` + unit tests | 1 | S |
| 10 | `PartnerProfile` + `PartnerCatalog` (Victory first, then the other 7) | 1 | S |
| 11 | `LandingPage`, `StartPage`, `FirmInformationPage`, `DealerInformationPage`, `ConfirmationPage` | 1 | L |
| 12 | `OnboardingScenarioBuilder` (unique EIN/email, seeds) | 1 | M |
| 13 | Swagger export + generated client + `OnboardingApi` facade | 1 | M |
| 14 | `Eventually` + exceptions + unit tests | 1 | S |
| 15 | `ComparisonEngine` + `Transforms` + `FieldMap` loader + unit tests with recorded blob fixtures | 1 | L |
| 16 | Victory field map (from Data Dictionary) + completeness rules | 1 | M |
| 17 | Victory advisor E2E test with submitted-vs-saved | 1 | M |
| 18 | Preflight suite + Smoke suite (8 landings) + content checks (fees/branding) | 1 | M |
| 19 | Allure integration + failure categories + environment widget | 1 | M |
| 20 | TeamCity nightly smoke job + quick-start README + MVP demo | 1 | M |

Size key: S ≤ 0.5 day · M ≈ 1 day · L ≈ 2 days (solo, with review).

## 4. Next step offered

When you are ready, the next deliverable is the **runnable scaffold** (items 3–9 and a green smoke placeholder), generated to match the structure in [03-repository-structure](../01-architecture/03-repository-structure.md) and the standards in [02-standards](../02-standards/01-naming-conventions.md). I did not generate it now because the spike answers (S-01, S-02, S-06) change its contents and I did not want to hand you code built on guesses.
