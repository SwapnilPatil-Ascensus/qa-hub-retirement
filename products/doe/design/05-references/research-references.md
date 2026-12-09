# 05 — Research references

> **Purpose:** the external sources behind the recommendations, grouped by topic with the *specific takeaway* we used. Researched 2026-11-06. URLs are canonical vendor/community pages; deep links can move, so each entry also names the page title to search for.
> Rule for adopting an external idea: it must be backed by at least one source here **and** fit the principles in [01-vision](../00-strategy/01-vision-scope-and-principles.md).

## 1. Playwright for .NET (UI engine)

| Source | Takeaway used |
|--------|---------------|
| [Playwright .NET — Getting started](https://playwright.dev/dotnet/docs/intro) | NUnit/MSTest base classes (`PageTest`), `playwright.ps1 install`, headed/headless, `PWDEBUG` |
| [Playwright .NET — Test runners](https://playwright.dev/dotnet/docs/test-runners) | NUnit is supported; parallelism with NUnit is **per fixture** (`ParallelScope.Self`), `ContextOptions()` override, running by `--filter` |
| [Playwright — Best practices (language-neutral)](https://playwright.dev/docs/best-practices) | Test user-visible behaviour, isolate tests, prefer role/label locators, web-first assertions, no testing of third-party sites |
| [Playwright .NET — Locators](https://playwright.dev/dotnet/docs/locators) | `GetByRole/Label/Text/TestId`; CSS and role locators pierce open shadow DOM (important for Unqork Web Components) |
| [Playwright .NET — Assertions](https://playwright.dev/dotnet/docs/test-assertions) | `Expect(...)` retries until timeout; avoid `IsVisible` snapshot checks |
| [Playwright .NET — Trace viewer](https://playwright.dev/dotnet/docs/trace-viewer) | `Tracing.StartAsync/StopAsync`, keep traces for failures, attach to reports |
| [Playwright .NET — Snapshot testing with ARIA](https://playwright.dev/dotnet/docs/aria-snapshots) | `ToMatchAriaSnapshotAsync` for content/structure checks that survive CSS changes |
| [Playwright .NET — Authentication](https://playwright.dev/dotnet/docs/auth) | Save/reuse **storage state** per role for dashboard logins |
| [Playwright .NET — Isolation (browser contexts)](https://playwright.dev/dotnet/docs/browser-contexts) | New context per test = clean state, cheap |
| [Sample hybrid framework — gauravkhuraana/PlaywrightWithDotnet](https://github.com/gauravkhuraana/PlaywrightWithDotnet) | Inspiration for folder layout and combining UI + API checks in .NET |

## 2. Test runner and .NET practices

| Source | Takeaway used |
|--------|---------------|
| [NUnit — ParallelizableAttribute](https://docs.nunit.org/articles/nunit/writing-tests/attributes/parallelizable.html) | Scope semantics: fixtures run in parallel; tests inside run sequentially unless scoped otherwise |
| [Microsoft — C# coding conventions](https://learn.microsoft.com/dotnet/csharp/fundamentals/coding-style/coding-conventions) | Baseline style rules for [02-standards](../02-standards/02-coding-and-commenting-standards.md) |
| [Microsoft — .NET naming guidelines](https://learn.microsoft.com/dotnet/standard/design-guidelines/naming-guidelines) | Naming rules in [01-naming-conventions](../02-standards/01-naming-conventions.md) |
| [Microsoft — HTTP resilience](https://learn.microsoft.com/dotnet/core/resilience/http-resilience) | `Microsoft.Extensions.Http.Resilience` (Polly) for API clients: retries, timeouts |
| [Serilog](https://serilog.net/) | Structured logging with sinks and enrichers |
| [Bogus](https://github.com/bchavez/Bogus) | Seeded fake data generation |
| [axe-core for .NET Playwright (Deque)](https://github.com/dequelabs/axe-core-nuget) | Automated accessibility scans inside Playwright tests |
| [UglyToad PdfPig](https://github.com/UglyToad/PdfPig) | PDF text extraction to validate generated documents |

## 3. API contracts and typed clients

| Source | Takeaway used |
|--------|---------------|
| [NSwag](https://github.com/RicoSuter/NSwag) | Generate C# clients from OpenAPI/Swagger at build time |
| [Kiota overview (Microsoft)](https://learn.microsoft.com/openapi/kiota/overview) | Alternative generator; consistent, strongly typed clients |
| Contract-first / consumer-driven testing articles (search: *contract testing OpenAPI drift CI*) | Commit the exported spec and diff it in CI so API changes are visible in PRs |

## 4. Reporting

| Source | Takeaway used |
|--------|---------------|
| [Allure Report — NUnit](https://allurereport.org/docs/nunit/) | `Allure.NUnit` attributes (epic/feature/story), steps, attachments, history, categories |
| [Allure Report documentation](https://allurereport.org/docs/) | Report generation, history retention, environment widget |
| Reporter comparisons (search: *Allure vs ReportPortal vs Extent 2025*) | Allure is the lightest option with good history; ReportPortal needs a server, justified only for multi-team analytics |
| [Playwright trace viewer](https://playwright.dev/dotnet/docs/trace-viewer) | Primary debugging artefact, replaces video in most cases |

## 5. Test strategy, flakiness, eventual consistency

| Source | Takeaway used |
|--------|---------------|
| [Martin Fowler — The Practical Test Pyramid](https://martinfowler.com/articles/practical-test-pyramid.html) | Balance of test levels; keep UI tests few and valuable |
| [Martin Fowler — Eradicating Non-Determinism in Tests](https://martinfowler.com/articles/nonDeterminism.html) | Quarantine, isolation, async-wait handling, removing shared state |
| [Google Testing Blog — Flaky Tests at Google and How We Mitigate Them](https://testing.googleblog.com/2016/05/flaky-tests-at-google-and-how-we.html) | Retries hide flakiness; track flaky rate; separate flaky tests |
| Eventual-consistency testing articles (search: *testing eventually consistent APIs polling backoff*) | Poll with back-off and terminal-state detection, report last observed value |
| Test data management articles (search: *test data isolation unique data per test*) | Own your data, unique identifiers, reset rather than clean up |

## 6. TFS / Azure DevOps test management

| Source | Takeaway used |
|--------|---------------|
| [Import or export test cases in bulk (Microsoft Learn)](https://learn.microsoft.com/azure/devops/test/bulk-import-export-test-cases) | CSV columns `ID, Work Item Type, Title, Test Step, Step Action, Step Expected, Area Path, Assigned To, State`; one row per step; re-import updates by ID |
| [Associate automated tests with test cases (Microsoft Learn)](https://learn.microsoft.com/azure/devops/test/associate-automated-test-with-test-case) | How automation links to test cases; applies when running through TFS/Azure pipelines |
| [Test Management REST API — runs and results (Microsoft Learn)](https://learn.microsoft.com/rest/api/azure/devops/test/runs) and [Test Plans API](https://learn.microsoft.com/rest/api/azure/devops/testplan/test-plans) | Creating runs/results programmatically; the Test Management (runs/results) API is the older, widely available one — confirm which API version your TFS supports (spike S-05) |

## 7. Licensing and supply chain

| Source | Takeaway used |
|--------|---------------|
| [Xceed — FluentAssertions licence FAQ](https://xceed.com/fluent-assertions-faq/) (the site blocks scripted access; open it in a browser) | FluentAssertions v8+ requires a paid licence for commercial use → not adopted |
| [Microsoft — dotnet list package --vulnerable](https://learn.microsoft.com/dotnet/core/tools/dotnet-list-package) | Vulnerability check in CI |

## 8. Accessibility and security testing references

| Source | Takeaway used |
|--------|---------------|
| [W3C — WCAG 2.1](https://www.w3.org/TR/WCAG21/) | Baseline for the weekly axe scan and manual accessibility cases |
| [OWASP Web Security Testing Guide](https://owasp.org/www-project-web-security-testing-guide/) | Source for the light-weight security cases (input handling, access control) |

## 9. Internal KB sources used (not external)

| Topic | Page |
|-------|------|
| DOE overview, partners, QA links, walkthrough, exploration | `retirement/team-ravens/02-doe-product/*` |
| Existing automation and API/blob testing | `retirement/team-white/04-testing-and-qa/*` |
| OTP, feature flags, services, Kong, SecureAuth | `retirement/team-white/03-dev-and-devops/*` |
| Data dictionary, PAS validation, Salesforce, Chorus | `retirement/team-white/02-doe-product-and-business/*` |
| Offering keys, risks, input details | `retirement/unqork/sharepoint-pages/TeamArchersSatellite/*` |
| Standards tone/structure | `government-savings/qa-knowledge-base/02_STANDARDS/*` (reference only) |

## 10. How to keep this page honest

- When a recommendation changes, update the source row (or remove it).
- Add the access date to any new row. Re-check the "paid licence" and "tool approval" items at each quarterly review — vendors change terms.
