# 04 — Logging and troubleshooting

> **Purpose:** a logging and evidence design good enough that testers do not need LogRocket to understand a failure, plus a triage runbook and a catalogue of known failure signatures.
> LogRocket stays optional: a tiny enricher can add a session link to the report if the team ever wants it (§7).

## 1. Logging principles

1. **Structured, not prose.** Every log line is a JSON event with named properties (Serilog compact JSON).
2. **Context travels automatically.** `runId`, `testId`, `offering`, `onboardingId`, `correlationId` are attached once per test, not repeated by hand.
3. **Boundaries, not keystrokes.** Log journey/screen starts, API calls (summary), poll outcomes, comparison results, environment facts.
4. **Safe by default.** Masking happens centrally; individual tests cannot leak raw sensitive values.
5. **Cheap to read.** One console line per boundary; the detail is in the attached file.

## 2. Levels

| Level | Use | Example |
|-------|-----|---------|
| `Verbose` | Internal framework detail, off by default | locator resolved |
| `Debug` | Per-attempt detail (poll attempts) | `Poll attempt 7 status=InProgress` |
| `Information` | Journey/screen/step boundaries, results | `Screen FirmInformation completed (12 fields)` |
| `Warning` | Tolerated anomalies | `Unexpected property in saved blob: $.legacyFlag` |
| `Error` | Test/infra failures with context | `Poll timed out after 92s` |
| `Fatal` | Run cannot continue | `EnvironmentGuard violation` |

## 3. Standard fields

| Field | Source | Purpose |
|-------|--------|---------|
| `runId` | generated at start | Group everything from one run |
| `buildNumber`, `gitSha` | CI | Reproducibility |
| `testId` / `manualTwin` | NUnit properties | Link to manual case |
| `offering` | fixture | Slice by partner |
| `step` | Allure step name | Where in the journey |
| `onboardingId` | captured after submission | Join with backend logs |
| `correlationId` | API response headers (`[NEED_INPUT: header name]`) | Join with ELK/Jaeger |
| `elapsedMs` | stopwatch | Performance trend |

## 4. Evidence per test

See [06-reporting-and-dashboard §3](../01-architecture/06-reporting-and-dashboard.md). Summary: trace (on failure), screenshot, ledger, comparison report, masked API-call log, structured test log, run context.

### Masking rules (central, `Masking` class)

| Data | Rule |
|------|------|
| SSN | `***-**-1234` |
| Bank account / routing | last 4 only |
| Email | `a***@domain` in logs; full value only in ledger (synthetic data) |
| OTP code | never logged |
| Tokens/passwords | never logged; headers `Authorization`, `Cookie` stripped |
| Dates of birth | year only in logs |

## 5. Troubleshooting runbook — the five-minute triage

```mermaid
flowchart TD
  S["Test failed"] --> P{"Preflight green?"}
  P -- no --> E["Environment issue<br/>check Swagger, VPN, flags, accounts<br/>owner: DevOps / White"]
  P -- yes --> K{"Failure type?"}
  K -- "UI timeout or locator" --> T["Open trace.zip<br/>last good action? screenshot?"]
  T --> T1{"Page changed?"}
  T1 -- "yes - new release" --> R["Ravens release notes<br/>fix component/page - test defect<br/>or raise product defect"]
  T1 -- "no - app slow/error" --> N["Network/console in trace<br/>5xx? then environment or White"]
  K -- "Submitted vs saved" --> C["Open comparison report"]
  C --> C1{"Mismatch kind?"}
  C1 -- "format only" --> M["Add/adjust transform if intended<br/>else defect to White"]
  C1 -- "missing / wrong blob" --> D["Defect to White<br/>attach report + onboardingId"]
  K -- "Poll timeout" --> W["Check workflow status in report<br/>Plan Setup dashboard, Hangfire, RabbitMQ"]
  K -- "Content" --> X["Compare expected JSON vs screenshot<br/>copy change? update JSON via PR<br/>else defect to Ravens"]
```

### Triage checklist

1. **Read the report header** — category + owner hint + environment flags.
2. **Open the evidence in this order:** screenshot → comparison report (if any) → trace → API-call log → test log.
3. **Reproduce** with the same `runId` seed: `dotnet test --filter "Name~SubmitAdvisorFlow_NewPlan&Offering=AscensusDailyFBIk" -- RunSettings…` locally headed.
4. **Decide** product defect / test defect / environment / data / known issue; set the category (Allure) and note it in the TFS bug or the run summary.
5. **Never** "just re-run" without writing down why — re-runs hide flakiness.

## 6. Known failure signatures

`[Doc]` entries come from Team White/Ravens pages; **verify against current behaviour** before relying on them.

| Signature (what you see) | Likely cause | First action | Source |
|--------------------------|--------------|--------------|--------|
| Plan setup fails; "null reference" at EstablishPlan; `planName` absent in sponsor blob | Sponsor blob incomplete for the offering | Run completeness check for that offering; defect to White | `[Doc: BLOB testing]` |
| "Company Name cannot be blank" in Setup.Plan | `businessNameDisplay` written to the wrong blob | Check which blob holds it; defect to White | `[Doc]` |
| Effective-date initialisation null | `planEffectiveDateNew` empty | Check date entry + transform; defect if UI value was valid | `[Doc]` |
| Date is one day off / wrong year | UTC `Z` shift or year-rollover logic | Compare with `DateAs`; run the non-UTC time-zone test | `[Doc: release notes]` |
| Sponsor blob missing for Ascensus offerings | Offering-specific mapping gap | Completeness test for those keys | `[Doc]` |
| OTP "blocked" for 30 minutes | 5 failed attempts for that identity | Use a fresh identity; never reuse across parallel tests | `[Doc: OTP]` |
| OTP code never arrives (mailbox mode) | Mail provider delay or wrong recipient | Check mailbox adapter log; fall back to fixed code in QA | `[Doc]` |
| Duplicate EIN hard stop on a new onboarding | EIN reuse | Generator bug or collision with previous run; check EIN pre-check log | `[Doc]` |
| HTTP 401/403 on Kong route | SecureAuth token expired/wrong realm | Use internal URL or refresh token; check `UseKong` | `[Doc]` |
| `ERR_NAME_NOT_RESOLVED` / connection timeouts to `internal-api-qa` | Not on VPN/internal network | Check agent network | `[Doc]` |
| Confirmation page reached but nothing saved yet | Eventual consistency (saga lag) | Check poll log; extend window only with evidence | `[Research]` |
| State dropdown cannot be set | Custom Unqork select (hidden 1×1 button) | Use `UnqorkSelect`; do not use native select APIs | `[Doc]` |
| Landing page shows previous partner's branding | Hash/params rewritten; stale session | Use a fresh context; assert `style` param handling | `[Doc]` |
| "Required field" re-fires after browser refresh | Known Unqork behaviour | Known-issue entry with expiry | `[Doc: known issues]` |
| Left navigation status wrong | Known Unqork issue | Known-issue entry | `[Doc]` |
| Every test fails at the first step in one run | Unqork release in progress or QA redeploy | Check Ravens release thread; preflight classification | `[Guess]` |

> Add a row whenever a new root cause is found. This table is a team asset: it converts one person's debugging into everyone's first action.

## 7. Optional LogRocket hook

| Aspect | Design |
|--------|--------|
| Purpose | Add a clickable session replay link to failed test reports — **nice to have only** |
| Mechanism | `ILogRocketLink` implementation reads the session URL from the page (if the Unqork app exposes it, e.g. via `window.LogRocket.sessionURL`) at the end of the test and attaches it to Allure |
| Config | `Features:LogRocket=true`; default **off** |
| Cost | ~30 lines; no dependency on LogRocket's API |
| Caveat | Only works if LogRocket is enabled in QA and the global is available `[NEED_INPUT]`; no automation should depend on it |

## 8. Backend correlation (when you need to look deeper)

| Where | How to find the entry | Source |
|-------|-----------------------|--------|
| Application logs (ELK/Kibana) | Filter on `onboardingId` or correlation ID | `[Doc: Architecture]` |
| Tracing (Jaeger) | Search by correlation/trace ID | `[Doc]` |
| Workflow/Plan Setup | Plan Setup Dashboard; Workflow.Api status | `[Doc]` |
| Hangfire | Dashboard for jobs (expiration, replication) | `[Doc]` |
| Messaging | RabbitMQ management for stuck saga messages | `[Doc]` |

The framework prints the `onboardingId` and `correlationId` in the first line of every failure message so these lookups take seconds.
