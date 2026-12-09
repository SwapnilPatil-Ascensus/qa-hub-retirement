# DOE QA Automation Framework — design module

> **Status:** Design v0.1 — 2026-11-06. **Documentation only; no framework code exists yet.** The blueprints in `01-architecture/08-code-blueprints.md` are illustrative sketches, not compiled code.
> **Scope:** UI automation + "submitted vs saved" API validation for the Digital Onboarding Experience (DOE) — Group 1, Group 2 (BAML, ShareBuilder) and Group 2.2.
> **Environment rule:** QA only. Never PRO. No secrets, passwords or real PII in this repo.
> **Confidence tags used throughout:** `[Doc]` stated in a source page · `[Seen]` observed in the live QA app · `[Guess]` my inference · `[Research]` from an external reference · `[NEED_INPUT]` a human must answer.

---

## 1. The idea in one paragraph

Drive the DOE screens like a real user (Playwright), and **record every value typed or selected** into a *submission ledger*. When the confirmation page appears, call Team White's documented (Swagger) read endpoints, fetch what the platform *saved*, and let a comparison engine report every difference — **no database queries**. Wrap that in a small, boring, easy-to-troubleshoot C# framework with Allure + Playwright-trace reporting, a partner × scenario coverage dashboard, and TFS test-plan integration for the manual cases.

```mermaid
flowchart LR
  T["Tests<br/>NUnit"] --> F["Flows<br/>advisor, sponsor, dashboard"]
  F --> P["Pages + Unqork components<br/>Playwright"]
  P -. "records what was typed" .-> L[("Submission ledger")]
  T --> V["Verify<br/>submitted vs saved"]
  L --> V
  V --> A["API clients<br/>generated from Swagger"]
  A --> S[("Team White APIs - QA")]
  P --> U["Unqork UI - QA"]
  T --> R["Reports<br/>Allure, traces, TFS"]
```

## 2. Decisions at a glance

| # | Decision | Choice | Why (short) | Details |
|---|----------|--------|-------------|---------|
| D1 | Language / runtime | **C# on .NET** (target current LTS; .NET 8 fallback) | Matches Team White's existing Playwright .NET suites, TeamCity agents and the people who will inherit the code | [01-tech-stack-decision](01-architecture/01-tech-stack-decision.md) |
| D2 | UI automation | **Playwright for .NET** | Auto-wait, trace viewer, shadow-DOM piercing (Unqork), ARIA snapshots, free | same |
| D3 | Test runner | **NUnit** (+ Playwright NUnit base) | Same as Playwright's .NET docs; categories + parallel-by-fixture | same |
| D4 | API verification | **Typed clients generated from exported Swagger** + `HttpClient` + Polly | Contract drift becomes a compile error, not a runtime mystery | [04-submitted-vs-saved](01-architecture/04-submitted-vs-saved-validation.md) |
| D5 | Assertions | **NUnit `Assert.Multiple` + own `ComparisonEngine`** | Avoids FluentAssertions v8 commercial license | [01-tech-stack-decision](01-architecture/01-tech-stack-decision.md) |
| D6 | Reporting | **Allure Report + Playwright trace + TRX + custom coverage-matrix page** | Free, rich, TeamCity-friendly | [06-reporting-and-dashboard](01-architecture/06-reporting-and-dashboard.md) |
| D7 | Manual cases | **Markdown in repo → generated CSV → TFS bulk import** | Local source of truth, TFS stays the execution tool | [03-manual-test-cases](03-manual-test-cases/README.md) |
| D8 | TFS results | **`[TfsTestCase(id)]` attribute + small REST publisher** | Automated results land in the same test plan as manual ones | [07-ci-cd-and-tfs-integration](01-architecture/07-ci-cd-and-tfs-integration.md) |
| D9 | Logging | **Serilog structured logs + per-test evidence bundle** | Makes LogRocket unnecessary for triage (optional hook only) | [04-logging-and-troubleshooting](02-standards/04-logging-and-troubleshooting.md) |
| D10 | Shape | **1 framework library + 1 test project (+ 1 unit-test project)**, not 12 | "QA must be able to use it" — fewer moving parts | [03-repository-structure](01-architecture/03-repository-structure.md) |

### Decisions I need you to confirm (everything else I decided for you)

1. **C#/.NET vs TypeScript.** I chose C#. If the org's Retirement QA has no .NET build agents, switch trigger is documented in D1.
2. **Where the repo lives** (TFS Git `Onboarding` repo vs a new `Retirement-QA` repo vs this KB) — `[NEED_INPUT]`.
3. **Is Allure (needs Node for Allure 3) approved on build agents?** Fallback is trace + TRX + custom HTML.
4. **Who may call the Onboarding read endpoints from CI, and with what auth?** (internal URL has no token; Kong path needs a SecureAuth token) — `[NEED_INPUT]`, spike S-02.
5. **TFS version** (decides whether the REST publisher is feasible) — spike S-05.
6. **How to get past the OTP** in QA (fixed code flag vs mailbox) — spike S-03.

## 3. Reading order

| Order | Document | You read it when you want to… |
|-------|----------|-------------------------------|
| 1 | [00-strategy/01-vision-scope-and-principles](00-strategy/01-vision-scope-and-principles.md) | agree on goals, non-goals, success metrics |
| 2 | [00-strategy/02-product-and-test-surface](00-strategy/02-product-and-test-surface.md) | see exactly what must be tested (partners, screens, APIs) |
| 3 | [00-strategy/03-test-strategy-and-suites](00-strategy/03-test-strategy-and-suites.md) | understand smoke / functional / regression / content suites |
| 4 | [00-strategy/04-gaps-assumptions-and-open-questions](00-strategy/04-gaps-assumptions-and-open-questions.md) | see what you may have missed + all open questions |
| 5 | [01-architecture/](01-architecture/01-tech-stack-decision.md) (01–08) | stack, layers, folders, the core validation engine, data, reporting, CI/TFS, code sketches |
| 6 | [02-standards/](02-standards/01-naming-conventions.md) (01–05) | naming, commenting, refactoring, logging, security rules |
| 7 | [03-manual-test-cases/](03-manual-test-cases/README.md) | the manual case library + TFS import |
| 8 | [04-plan/](04-plan/01-roadmap-and-timeline.md) | timeline, risks, Phase-0 spikes |
| 9 | [05-references/](05-references/research-references.md) | the online sources behind every recommendation |

## 4. Module map

```text
retirement/doe-qa-automation/
├── README.md                              ← you are here
├── 00-strategy/                           why, what, which suites, gaps
├── 01-architecture/                       stack, layers, repo layout, validation engine, CI/TFS, blueprints
├── 02-standards/                          naming, coding/commenting, refactoring, logging, security
├── 03-manual-test-cases/                  250 manual cases + import/Build-TfsImportCsv.ps1 + generated CSV
├── 04-plan/                               roadmap, risks, Phase-0 spikes
└── 05-references/                         research references + glossary
```

## 5. Related KB content

| Topic | Where |
|-------|-------|
| DOE product walkthrough, partner matrix, QA links | [`../team-ravens/02-doe-product/`](../team-ravens/02-doe-product/) |
| Existing Team White automation, API testing, blob testing | [`../team-white/04-testing-and-qa/`](../team-white/04-testing-and-qa/) |
| OTP, feature flags, services | [`../team-white/03-dev-and-devops/`](../team-white/03-dev-and-devops/) |
| Data dictionaries, PAS validation, Salesforce/Chorus | [`../team-white/02-doe-product-and-business/`](../team-white/02-doe-product-and-business/) |
| Offering keys, risks, input details (SharePoint export) | [`../unqork/sharepoint-pages/TeamArchersSatellite/`](../unqork/sharepoint-pages/TeamArchersSatellite/) |

## 6. What this module deliberately does **not** do

- It does not contain a runnable scaffold (offered as the next step — see [04-plan/03-spikes-and-first-tasks](04-plan/03-spikes-and-first-tasks.md)).
- It does not query databases (per your direction); an optional read-only adapter is described only as a fallback.
- It does not cover performance testing (existing JMeter/Taurus assets cover that), PRO smoke, or third-party production sites.
- It does not carry over the Government Savings Java/Selenium stack — only the *tone and structure* of its standards were reused.
