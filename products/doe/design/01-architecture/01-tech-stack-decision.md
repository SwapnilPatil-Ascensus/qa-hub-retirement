# 01 — Tech stack decision

> **Purpose:** choose the technology stack, show the alternatives that were rejected, and record when we would revisit. Format follows lightweight ADRs (decision · context · consequences · revisit trigger).

## 1. Options considered

| Option | Language / runner | For | Against |
|--------|-------------------|-----|---------|
| **A. C# + Playwright .NET + NUnit** *(chosen)* | C# | Same ecosystem as Team White's existing Playwright .NET suites, TeamCity agents, API typings (the APIs are .NET), easy hand-over of the code base to the people who will own it | Playwright's richest tooling (UI mode, codegen ergonomics, `playwright test` runner features) is TypeScript-first; fewer community examples |
| B. TypeScript + Playwright Test | TS | Best Playwright experience: built-in runner, UI mode, sharding, projects, `expect.poll`, mature reporters | New toolchain (Node) for a .NET shop; second language to maintain; typed API clients generated from .NET Swagger is possible but disconnected from White's code |
| C. Java + Selenium + TestNG (GS stack) | Java | Existing GS standards in this KB | Slower, flakier with Unqork shadow DOM; no trace viewer; unrelated to Retirement stack |
| D. Commercial/low-code (Tosca, Katalon, mabl, Leapwork) | GUI | Fast start for non-coders | Licence cost, lock-in, poor fit for API-diff engine, hard to review in PRs |

### Weighted scoring (1–5, higher is better)

| Criterion (weight) | A C#/PW | B TS/PW | C Java/Selenium | D Low-code |
|--------------------|:------:|:-------:|:---------------:|:----------:|
| Fits org skills & agents (×3) | 5 | 3 | 2 | 3 |
| Handles Unqork shadow DOM reliably (×3) | 5 | 5 | 2 | 3 |
| API verification & typed contracts (×3) | 5 | 4 | 3 | 2 |
| Simplicity for QA (×2) | 4 | 4 | 3 | 5 |
| Reporting/evidence (trace, screenshots) (×2) | 5 | 5 | 2 | 3 |
| Cost / licensing (×2) | 5 | 5 | 5 | 1 |
| Ecosystem maturity for runner features (×1) | 3 | 5 | 4 | 3 |
| **Weighted total (max 80)** | **76** | **69** | **45** | **45** |

> Scores are my judgement from the evidence in `05-references`; change the weights if your priorities differ. The ranking flips only if the "fits org skills" score of A falls to about 2 while B rises to 5 — i.e. if the team turns out to be JavaScript-first.

## 2. ADR-001 — Language and runtime

- **Decision:** C#, current .NET LTS (target `net10.0`; keep `net8.0` as multi-target fallback if the agents lag).
- **Context:** `[Doc]` Team White's Playwright suite is .NET 8 and runs headless on TeamCity; the platform code that testers will eventually own is C#.
- **Consequences:** testers learn one language across UI, API client and tooling; Playwright .NET lacks some TS-only conveniences (workarounds below).
- **Revisit trigger:** switch to TypeScript if (a) Retirement QA cannot get .NET agents, or (b) the team is mostly JS-skilled and Team White's .NET code is not actually being inherited.

## 3. ADR-002 — UI engine: Playwright for .NET

- **Decision:** `Microsoft.Playwright` with the NUnit integration (`Microsoft.Playwright.NUnit`).
- **Why:** auto-wait + actionability checks, built-in **trace viewer** (DOM snapshots, network, console, source), role/text/label locators, **CSS/role locators pierce open shadow DOM** (relevant for Unqork's Web Component mode), **ARIA snapshot** assertions for content. `[Research]`
- **Consequences:** locators must not rely on XPath through shadow roots; Unqork DOM spike **S-01** decides the strategy.
- **Revisit trigger:** Unqork switches to closed shadow roots or iframe-only embedding (iframe content then needs frame locators).

## 4. ADR-003 — Runner: NUnit

- **Decision:** NUnit 4 with `[Parallelizable(ParallelScope.Self)]` at **fixture** level, Playwright's `PageTest`/`ContextTest` base.
- **Why:** it is the runner in Playwright's .NET docs, has categories/properties for suite selection, `Assert.Multiple`, `TestFixtureSource` for per-partner fixtures, `[Retry]`.
- **Consequence (important):** NUnit's Playwright integration parallelises **across fixtures (classes), not across tests in a class** `[Research]`. So the design is: *one fixture per (partner × journey)* and tests inside are sequential steps or independent short checks.
- **Revisit trigger:** if the existing Team White suites are MSTest and the team insists on one runner, MSTest works too (same Playwright base class concept) — only attribute names change.

## 5. ADR-004 — API clients: generated from exported Swagger

- **Decision:** export each service's `swagger.json` into `contracts/` (versioned in git), generate typed clients at build time (**NSwag** by default; **Kiota** is the alternative if Microsoft-aligned tooling is preferred), wrap with `HttpClient` + Polly resilience.
- **Why:** contract drift becomes a *compile error or CI diff*, not a 2 a.m. runtime failure; zero hand-written DTOs `[Research]`.
- **Consequences:** needs one-off Swagger export (VPN) and a regenerate script; generated code is never edited by hand.
- **Revisit trigger:** if Swagger specs are inaccurate (common) — fall back to hand-written thin clients with `JsonElement`-based reads for the blob endpoints (blobs are free-form JSON anyway).

> For the **blob payloads** specifically (free-form property bags), typed DTOs are not useful; the comparison engine works on flattened `JsonElement` paths. Typed clients are for status/workflow/plan endpoints.

## 6. ADR-005 — Assertions and comparison

- **Decision:** NUnit constraint model + `Assert.Multiple` for ordinary asserts; **custom `ComparisonEngine`** for submitted-vs-saved.
- **Explicitly not used:** FluentAssertions ≥ 8 — commercial licence for non-open-source use `[Research]`. Shouldly or plain NUnit are fine; we choose plain NUnit for minimum dependencies.

## 7. ADR-006 — Data generation

- **Decision:** `Bogus` (MIT) wrapped by **scenario builders** (`OnboardingScenarioBuilder`) — deterministic via seed per run; unique EIN/email with a run tag. See [05-test-data-and-environments](05-test-data-and-environments.md).

## 8. ADR-007 — Reporting

- **Decision:** layered — (1) Playwright **trace.zip** on failure, (2) NUnit **TRX/NUnit XML** for CI and TFS, (3) **Allure Report** via `Allure.NUnit` for rich HTML with history, (4) custom **coverage-matrix page** generated from the results JSON. Details in [06](06-reporting-and-dashboard.md).
- **Not chosen:** ReportPortal (server to run & maintain; overkill for one team now), ExtentReports (weaker history/trace attachments).
- **Revisit trigger:** multiple teams share one results store → consider ReportPortal.

## 9. ADR-008 — TFS integration

- **Decision:** CSV bulk import for manual cases; `[TfsTestCase(id)]` attribute + small REST-based publisher for results.
- **Why:** TFS (on-prem) has no first-party Playwright integration; the REST Test Plans/Test Management API is stable across versions `[Research]`. See [07](07-ci-cd-and-tfs-integration.md).

## 10. ADR-009 — Logging

- **Decision:** **Serilog** with compact JSON file sink per test + console sink; correlation fields `runId`, `testId`, `offering`, `onboardingId`, `correlationId`.
- **Why:** structured logs are searchable and attachable to the Allure result; replaces the need for LogRocket during triage.

## 11. Complete stack (bill of materials)

| Layer | Component | Licence | Required? | Notes |
|-------|-----------|---------|:---------:|-------|
| Runtime | .NET SDK (LTS) | MIT | ✔ | Pin with `global.json` |
| UI | Microsoft.Playwright, Microsoft.Playwright.NUnit | Apache-2.0 | ✔ | Browsers installed by `playwright.ps1 install` |
| Runner | NUnit, NUnit3TestAdapter, Microsoft.NET.Test.Sdk | MIT / BSD | ✔ | |
| API | NSwag (or Kiota), Microsoft.Extensions.Http.Resilience (Polly) | MIT | ✔ | |
| Config | Microsoft.Extensions.Configuration (+ user-secrets, env vars) | MIT | ✔ | |
| Logging | Serilog + sinks | Apache-2.0 | ✔ | |
| Data | Bogus | MIT | ✔ | |
| JSON | System.Text.Json | MIT | ✔ | |
| Reporting | Allure.NUnit + Allure Report CLI | Apache-2.0 | Recommended | Needs Node for Allure 3 — Q14 |
| A11y | Deque.AxeCore.Playwright | MPL-2.0 | Optional | Weekly job |
| PDF | UglyToad.PdfPig | Apache-2.0 | Phase 3 | Text extraction of generated docs |
| Mail | Microsoft Graph SDK or MailKit | MIT | Phase 3 | Depends on mailbox type |
| Excel→CSV | ClosedXML (tools only) | MIT | Optional | Data Dictionary import tool |
| DB (fallback) | Dapper + parameterised SQL | Apache-2.0 | **Off by default** | Read-only adapter, Fortify-clean |
| Quality | .editorconfig, Roslyn analyzers, `dotnet format` | MIT | ✔ | CI check |
| CI | TeamCity | Existing | ✔ | |
| TFS | REST via HttpClient (or TFS client NuGet) | – | Phase 4 | |

All "✔" items are free. `[NEED_INPUT]` for internal OSS approval list and NuGet feed access.

## 12. Things deliberately **not** chosen

| Not chosen | Reason |
|------------|--------|
| SpecFlow/Reqnroll (Gherkin/BDD) | Extra layer for a QA team that writes tests directly; step-definition sprawl; the manual case library already provides business-readable specs |
| Page-factory frameworks / heavy IoC containers | Simplicity; a tiny `TestHost` builder is enough |
| Screenplay pattern | Powerful but steep learning curve for the target audience |
| Selenium Grid / cloud grid | Not needed; Playwright runs locally and in headless CI |
| Record-and-playback as the primary approach | Produces brittle, duplicated locators; allowed only as a *discovery aid* |
| Visual regression (pixel diff) at the start | High noise; add later for 3–5 key screens only |
