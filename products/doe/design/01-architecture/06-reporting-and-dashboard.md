# 06 — Reporting and dashboard

> **Purpose:** design the reporting stack so that (a) an engineer can find the cause of a failure in minutes, and (b) a lead/manager can see coverage and trends at a glance.

## 1. Two audiences, two views

| View | Audience | Question answered | Delivered by |
|------|----------|-------------------|--------------|
| **Engineer view** | QA, devs | "Why did this test fail?" | Allure report + Playwright trace + comparison report |
| **Coverage / health view** | QA lead, managers, product | "Which partners and scenarios are covered and healthy? Is it getting better?" | Custom static dashboard (coverage matrix + trends) |

## 2. Reporting layers

```mermaid
flowchart LR
  TEST["NUnit run"] --> TRX["TRX / NUnit XML<br/>CI + TFS"]
  TEST --> AR["allure-results<br/>JSON + attachments"]
  TEST --> EV["Evidence bundle per test<br/>trace, screenshot, ledger,<br/>comparison, API log, logs"]
  AR --> AL["Allure Report<br/>history, categories, trends"]
  TRX --> CM["Coverage-matrix generator"]
  EV --> CM
  AR --> CM
  CM --> DASH["Dashboard site<br/>static HTML on artifact share"]
  TRX --> TFS["TFS test results<br/>via REST publisher"]
  DASH --> TEAMS["Teams webhook<br/>summary + links"]
```

## 3. Evidence bundle (per failed test, automatic)

| Artifact | When | Purpose |
|----------|------|---------|
| `trace.zip` (Playwright: DOM snapshots, network, console, sources) | Always recorded; **kept on failure** (and for tagged tests) | Time-travel debugging |
| `screenshot-final.png` | On failure | Quick glance |
| `ledger.json` | Always (small) | What the UI submitted |
| `comparison-report.html/json` | When a comparison ran | Entered vs saved |
| `api-calls.jsonl` (masked) | Always | Request/response method, URL, status, duration, correlation ID |
| `test.log.jsonl` | Always | Structured logs for the test |
| `run-context.json` | Once per run | Build number, git SHA, environment, flag values, versions, agent name |
| `video.webm` | Optional (on first retry or `Video=on-failure`) | Only if traces insufficient (larger) |

Layout: `artifacts/<runId>/<suite>/<testId>-<shortHash>/…`. Everything is attached to the Allure result so the HTML report is a single entry point.

Trace pattern (illustrative; see [08-code-blueprints](08-code-blueprints.md)):

```csharp
await Context.Tracing.StartAsync(new() { Screenshots = true, Snapshots = true, Sources = true });
// … TearDown:
await Context.Tracing.StopAsync(new() { Path = tracePath });   // keep only on failure
```

Playwright's trace viewer is the main debugging tool; `playwright show-trace trace.zip` or upload to trace.playwright.dev is **not** allowed for internal data — open locally only `[Security]`.

## 4. Allure configuration

| Allure concept | Mapping |
|----------------|---------|
| Epic | Group (`Group 1`, `Group 2`, `Group 2.2`, `Dashboard`) |
| Feature | Offering/partner display name |
| Story | Scenario (`New plan`, `Transfer`, `Content`) |
| Severity | Priority P1→`critical`, P2→`normal`, P3→`minor`, P4→`trivial` |
| Tags | Suite category + `Offering=…` |
| Links | TFS test case URL (from `[TfsTestCase]`), TFS bug URL for Known issues |
| Steps | `Step("Advisor: Firm information")` etc. via `AllureApi.Step` |
| Environment widget | Env name, build, git SHA, browser, flag values |
| Categories file | See §5 |
| History | Persist `allure-history` between nightly runs in a build artifact folder; keep 30 runs |

## 5. Failure categories (auto-classification)

`config/allure/categories.json` (concept):

| Category | Match rule (message/trace regex) | Owner hint |
|----------|----------------------------------|------------|
| Environment | `Preflight`, `EnvironmentGuard`, `net::ERR_`, `Timeout .* waiting for response .*unqork`, HTTP 502/503/504 | DevOps |
| Product defect — UI | Assertion text mismatch, validation message mismatch | Team Ravens |
| Product defect — saved data | `SUBMITTED vs SAVED` | Team White |
| Product defect — workflow | `Workflow status .* Failed` | Team White |
| Test defect | `Locator`, `strict mode violation`, `NullReference` in framework namespace | QA |
| Data | `Duplicate EIN`, `Reference data` | QA / Team White |
| Known issue | `[KnownIssue]` attribute | – |
| Flaky | Passed on retry | QA |

This makes the first triage question ("whose problem is it?") answerable from the report header.

## 6. Coverage dashboard (custom, static)

A generator (`CoverageMatrixGenerator`) reads: `allure-results`, TRX, `test-data` catalogs and (optionally) the TFS test-case export. It emits a self-contained HTML + JSON dashboard per run and an *index* with trend data across the last 30 runs.

### 6.1 Pages / widgets

| # | Widget | Content |
|---|--------|---------|
| 1 | **Run header** | Build, environment, flags, duration, pass/fail/skipped/known/flaky counts, link to Allure |
| 2 | **Partner × scenario heat-map** | Rows: offerings; columns: scenarios; cell colour = last result; hover = test name + failure category; click → Allure test |
| 3 | **Suite health** | Smoke / Content / Functional / Regression / Dashboard pass-rate per run with sparklines |
| 4 | **Trend (30 runs)** | Pass rate, duration, number of new failures, flaky count |
| 5 | **Flaky and quarantine list** | Tests with owner, expiry date, last failure reason |
| 6 | **Slowest tests** | Top 10 by duration with trend |
| 7 | **Manual↔automation coverage** | Manual TFS cases vs automated (via `[TfsTestCase]`) per area, % automated |
| 8 | **Content drift** | Number of text mismatches and forbidden-text hits over time |
| 9 | **Submitted-vs-saved** | Fields mismatched by *field* over time ("which field breaks most?") — a very actionable metric |

### 6.2 Wireframe

```text
┌──────────────────────────────────────────────────────────────────────────────┐
│ DOE QA — Nightly 2026-11-09  QA env  build 1.0.482  ✔ 214  ✖ 6  ⚠ 3  ⏱ 38m    │
├──────────────────────────────────────────────────────────────────────────────┤
│ HEAT-MAP        New  Transfer  Funds  Payment  Sponsor  Content  EIN-stop     │
│ Victory          🟩     🟩       🟩      🟩       🟩       🟩       🟩         │
│ Asc DailyFB      🟩     🟥       🟩      🟩       🟩       🟩       🟩         │
│ State Farm       🟩     🟩       🟩      🟩       🟨       🟩       🟩         │
│ BAML IK          🟩     ⬜       🟩      🟩       🟩       🟩       🟩         │
├───────────────────────────────┬──────────────────────────────────────────────┤
│ TREND (30 runs)  ▁▂▃▅▆▇▇▆▇█    │ TOP MISMATCHED FIELDS  planEffectiveDateNew 4 │
│ duration  ▇▆▆▅▅▅▄▄▄▃           │                         businessNameDisplay 2 │
├───────────────────────────────┴──────────────────────────────────────────────┤
│ FLAKY/QUARANTINE: 2 (owner, expires)   MANUAL→AUTO coverage: 58 % (P1: 81 %)  │
└──────────────────────────────────────────────────────────────────────────────┘
```

(🟩 pass · 🟥 fail · 🟨 known issue/flaky · ⬜ not covered.)

### 6.3 Tooling for the dashboard

| Option | Pros | Cons | Verdict |
|--------|------|------|---------|
| Static HTML + small JS (Chart.js/ECharts bundled locally) | No server, works from a file share, zero licence | Hand-rolled | **Chosen (Phase 4)** |
| Power BI over results JSON | Familiar to managers | Needs licensing/refresh set-up `[NEED_INPUT]` | Optional add-on |
| ReportPortal | Rich analytics, ML triage | Server + DB to run | Later if multi-team |
| TFS dashboard widgets | Native | Limited for custom data | Use for pass-rate widget only |

## 7. Notifications

| Event | Channel | Content |
|-------|---------|---------|
| Nightly finished | Teams channel webhook `[NEED_INPUT]` | Counts, top 3 failing categories, links to Allure + dashboard |
| Smoke fails post-deploy | Teams + email to QA lead | Failed tests, category, env flags |
| Quarantine expiring in 5 days | Teams (weekly) | Test names + owners |

## 8. Retention and privacy

- Keep `allure-history` + dashboard JSON 90 days; traces/screenshots 30 days (they may show typed values).
- Synthetic data only; traces are stored on an internal, access-controlled share.
- Never upload artifacts to public viewers.

## 9. Reporting acceptance checklist

- [ ] A failed test opens to: steps, screenshot, trace, comparison report, logs, correlation IDs, owner hint.
- [ ] Re-running locally with the same `runId` seed reproduces the data.
- [ ] Dashboard builds from artifacts only (no live system needed).
- [ ] Report generation failure never fails the test run.
