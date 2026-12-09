# 07 — CI/CD and TFS integration

> **Purpose:** how the suites run unattended (TeamCity), how manual test cases get into TFS test plans, and how automated results come back to the same plans.
> You specified **TFS (not Azure DevOps Services)**; features below are chosen to work on on-premises TFS, and the REST API version is confirmed in spike **S-05**.

## 1. Pipelines

| Pipeline | Trigger | Steps | Duration | Blocks release? |
|----------|---------|-------|----------|-----------------|
| **PR validation** | Pull request to `main` | restore → build (warnings as errors) → `dotnet format --verify-no-changes` → framework unit tests → Swagger drift check | ~5 min | Yes (merge gate) |
| **Post-deploy smoke** | QA deployment webhook (Octopus/TeamCity trigger `[NEED_INPUT]`) or manual | Preflight → Smoke → Content | ≤ 15 min | Yes |
| **Nightly regression** | 01:00 Mon–Fri | Preflight → Smoke → Functional → Regression → Dashboard → Integration | ≤ 90 min | Report only |
| **Weekly extras** | Sat 02:00 | A11y scan, failure-path profile (`MockEndpointBehaviour=2`), cross-browser smoke | ≤ 60 min | Report only |
| **On-demand "impact" run** | Manual with parameters (`--filter`) | Preflight → chosen filter | varies | – |
| **Docs/contract refresh** | Weekly | Export Swagger → diff → open PR if changed | ~3 min | – |

## 2. TeamCity build configuration (concept)

| Step | Command (PowerShell runner) |
|------|-----------------------------|
| 1. Restore + build | `dotnet build -c Release --nologo` |
| 2. Install browsers (cached) | `pwsh tests/DOE.QA.Tests/bin/Release/net10.0/playwright.ps1 install chromium --with-deps` (agent permissions permitting) |
| 3. Run tests | `dotnet test -c Release --no-build --filter "%suite.filter%" --logger "trx;LogFileName=results.trx" -- NUnit.NumberOfTestWorkers=%workers%` |
| 4. Allure report | `allure generate artifacts/allure-results -o artifacts/allure-report --clean` (history restored from previous build artifact) |
| 5. Dashboard | `pwsh tools/Build-CoverageMatrix.ps1 -Results artifacts -Out artifacts/dashboard` |
| 6. Publish to TFS | `dotnet run --project src/DOE.QA.Tools -- tfs-publish --trx artifacts/results.trx --plan %tfs.plan.id%` (when enabled) |
| 7. Artifacts | Publish `artifacts/**` (traces only for failures) with 30-day retention |

Parameters (TeamCity): `suite.filter`, `workers`, `env.name`, secure parameters for credentials/OTP, `tfs.plan.id`, `tfs.token`.

**Agent requirements** `[NEED_INPUT]`: Windows agent with .NET SDK, PowerShell 7, network line-of-sight to QA UI/APIs, ≥ 8 GB RAM and 4 cores for 4 workers, write access to browser cache, optional Node (Allure 3).

## 3. Flaky-test and retry policy

| Rule | Detail |
|------|--------|
| Default retries | **0** |
| Controlled retry | After 2 weeks of baseline data, allow `[Retry(1)]` only on tests tagged `Network`; a pass-on-retry is reported as **Flaky** (never plain green) |
| Detection | Dashboard flags tests failing intermittently across the last 20 runs |
| Quarantine | `[Category("Quarantine")]` + `[Owner("name")]` + expiry in the test's `Description` (`expires=2026-12-15`); quarantined tests run but never gate; the weekly report lists expiring ones |
| Expiry | After 30 days an unfixed test is either fixed, rewritten, or deleted — never left indefinitely |

## 4. TFS: manual test cases

### 4.1 Target structure in TFS

```text
Test Plan: "DOE Regression — <Release/Sprint>"
 ├── Suite: Group 1
 │    ├── Suite: Landing pages          (TC-LND-*)
 │    ├── Suite: Advisor flow           (TC-ADV-*)
 │    ├── Suite: Sponsor flow           (TC-SPN-*)
 ├── Suite: Group 2 — BAML / ShareBuilder (TC-G2-*)
 ├── Suite: Group 2.2 — Sales Portal & partners (TC-SP-*)
 ├── Suite: Dashboards                   (TC-DSH-*)
 ├── Suite: Cross-cutting                (TC-XC-*)
 └── Suite: Integration & data           (TC-INT-*)
```

A **static suite per area** keeps import simple; **query-based suites** (e.g. *Priority = 1 AND Tags contains Smoke*) give ready-made smoke/regression plans without duplicating cases. Test *cases* are created once; plans/suites reference them per release.

### 4.2 Import (CSV) — works on TFS

The generator [`../03-manual-test-cases/import/Build-TfsImportCsv.ps1`](../03-manual-test-cases/import/Build-TfsImportCsv.ps1) converts the Markdown case library into the CSV layout TFS/Azure DevOps import expects: one row per **step** with the columns
`ID, Work Item Type, Title, Test Step, Step Action, Step Expected, Area Path, Assigned To, State` (+ optional `Priority`). `[Research: Azure DevOps bulk-import docs]`

Procedure:

1. `pwsh Build-TfsImportCsv.ps1 -AreaPath "Retirement\DOE" -AssignedTo "<name>"` → CSV in `import/`.
2. In TFS web: **Test Plans → select suite → Import** (or open the CSV in Excel with the TFS add-in and **Publish**) `[version-dependent: confirm in S-05]`.
3. TFS assigns work-item IDs; export the ID mapping back and store it in `import/tfs-id-map.csv` (`TC-ADV-020,812345`).
4. Add the TFS ID to the test via `[TfsTestCase(812345)]` for automated twins.
5. Re-imports **update** only rows that carry an existing ID; new cases are appended — so the Markdown stays the master for *content*, TFS for *execution history*.

### 4.3 Test case conventions in TFS

| Field | Rule |
|-------|------|
| Title | `TC-ADV-020 – <title>` (ID first → searchable, sortable) |
| Priority | 1–4 per our P-scale |
| Automation status | `Planned` → `Automated` (set when a `[TfsTestCase]` test is merged) |
| Tags | `Smoke`, `Regression`, `Group1`, offering key, `Content` |
| Steps | Action + expected result per step; shared steps only for login/OTP |
| Area path | `Retirement\DOE\<area>` `[NEED_INPUT: real path]` |

## 5. TFS: automated results (two options)

| Option | How | Pros | Cons |
|--------|-----|------|------|
| **A. Custom publisher (recommended)** | After the run, a tiny tool reads TRX/Allure results; for each test with `[TfsTestCase(id)]` it creates a **test run** against the plan/suite and posts outcome, duration, error message, and attachment links via the TFS **Test Management REST API** | Same API family used by TFS itself; works with TeamCity; marks cases as automated | We maintain ~200 lines of C#; API version must match |
| B. Associate automated test + TFS Build/Release | Link the test assembly method to the test case ("Automated test" field) and run via the TFS vstest task | Native | Requires running through TFS Build/Release agents — not TeamCity |
| C. Manual update | Testers copy results | Zero code | Error-prone; not acceptable beyond Phase 3 |

**Publisher contract (design):**

| Input | Behaviour |
|-------|-----------|
| TRX + `testcase-id` mapping from test properties | Group by plan/suite |
| Auth | PAT or Windows auth via TeamCity secure parameter |
| Idempotent | Re-posting the same build/run overwrites, not duplicates |
| Failure | Publisher errors are logged; **never** fail the test job |
| Outcome mapping | Passed→Passed, Failed→Failed, Skipped/Known issue→NotExecuted/Blocked (configurable) |

Probe the server first: `GET <tfs>/_apis/` and `GET <tfs>/_apis/connectionData` tell you version and API availability (spike S-05).

## 6. Traceability

```mermaid
flowchart LR
  REQ["PBI / User story<br/>TFS"] --> TC["Test case TC-xxx<br/>TFS + Markdown"]
  TC --> AUTO["Automated test<br/>TfsTestCase attribute"]
  AUTO --> RUN["Test run result<br/>TFS plan"]
  RUN --> BUG["Bug<br/>linked to test + evidence"]
```

| Link | Mechanism |
|------|-----------|
| PBI ↔ case | TFS "Tested by" link set during import review (or by tag `PBI-<id>` in Markdown, Phase 4 enhancement) |
| Case ↔ automated test | `[TfsTestCase(id)]` + `Property("ManualTwin","TC-ADV-020")` |
| Test ↔ result | Publisher |
| Bug ↔ evidence | Evidence bundle path in bug template ("Automation evidence" field) |

## 7. Definition of Done for an automated test

- [ ] Has category + properties (group, offering, priority) and a manual twin ID.
- [ ] Creates its own data; passes alone and in parallel with others.
- [ ] Ends with submitted-vs-saved (E2E) or a content/validation assertion with a clear message.
- [ ] No `Thread.Sleep`, no hard-coded host/credential, no commented-out code.
- [ ] Runs green 5× consecutively on CI before leaving *Candidate* state.
- [ ] TFS case linked (`[TfsTestCase]`) and automation status updated.

## 8. Fallbacks if TFS is old or locked down

| Constraint | Fallback |
|------------|----------|
| No REST write permission | Publisher writes a CSV/JSON result file; testers bulk-update via Excel once per run |
| Very old TFS (2013/2015) without Test Plans REST | Update results through the legacy Test Management API; otherwise dashboard-only |
| Import blocked | Keep Markdown + generated CSV in repo; create cases through the web UI using the generator's "paste-ready" per-case view |
