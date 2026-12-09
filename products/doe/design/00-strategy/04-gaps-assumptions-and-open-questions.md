# 04 — Gaps, assumptions and open questions

> **Purpose:** you asked me to research the areas you might have missed. This page lists them, says what I did about each, and collects every open question with an owner and a spike to answer it.

## 1. Assumptions I made (please correct any that are wrong)

| # | Assumption | Impact if wrong |
|---|------------|-----------------|
| A1 | The "automated documentation" mentioned in your conversation = **Team White's Swagger/OpenAPI pages**. I could not match the name "Bullock" to anyone in the team directory, so I did not rely on the name. | If a different doc exists (e.g. Confluence API catalogue), swap the contract source |
| A2 | Retirement QA can run .NET on build agents (TeamCity agents already run Team White's Playwright .NET tests) | Switch to TypeScript — see [01-tech-stack-decision](../01-architecture/01-tech-stack-decision.md) |
| A3 | Test runner of existing Team White suites is NUnit or MSTest (unconfirmed) | Low; we still choose NUnit for new code |
| A4 | Read endpoints exist (or can be added) to retrieve advisor and sponsor blobs by `onboardingId` | **High** — core design; spike S-02 |
| A5 | CI agents can reach `internal-api-qa` and `retsupport-qax.unqork.io` (VPN/internal network) | High — blocks nightly runs |
| A6 | TFS is Team Foundation Server 2018+ (REST 4.x/5.0 available) | Medium — results-publisher may need to be manual or file-based |
| A7 | QA is allowed a fixed OTP or a mailbox for OTP | High — blocks sponsor-flow automation; spike S-03 |
| A8 | Estimates assume **one SDET at ~60 % availability** | Timeline scales linearly |
| A9 | Date today for planning: 2026-11-06; planning start Monday 2026-11-09 | |

## 2. Areas you may have missed

Severity: 🔴 can block or invalidate the plan · 🟠 will cause rework if ignored · 🟡 improves quality.

### 2.1 Application-under-test

| # | Gap | Sev | What I found | What the design does |
|---|-----|:--:|--------------|----------------------|
| 1 | **Existing automation and manual assets** (Team White Playwright suite, Group 1/2 E2E, DCA dashboard checks, Setup.Plan automation, manual workbooks on the Readiness SharePoint site) | 🔴 | Listed in `team-white/04-testing-and-qa` and `unqork/sharepoint-unqork-index.md`; not yet inventoried for reuse | Spike **S-04** (inventory + reuse/retire decision) and **S-12** (harvest workbooks) in Phase 0 |
| 2 | **OTP gate** on sponsor flow (6 digits, valid 5 min, blocked 30 min after 5 failures) | 🔴 | `[Doc: OTP-Process-Description]` | `IOtpCodeProvider` with 3 strategies; tests for the lock-out use a *dedicated* throw-away identity |
| 3 | **E-signature** — DocuSign for Group 1, and release notes mention **Sertifi** for BAML/One Digital flows | 🟠 | `[Doc: release notes]` | Spike **S-08**; automate only up to "sent for signature", validate `envelopeId` |
| 4 | **Document correctness** — the PAS package differs per offering/plan options; "document population accuracy" was a named key validation area | 🟠 | `[Doc: PAS-Package-Validation-(Group-2)]` | Phase 3: expected-docs rules + PDF text extraction of key fields (PdfPig) |
| 5 | **Emails** — advisor/sponsor completion, welcome (Sales Portal), reminders, hard-stop notifications; duplicate-welcome-email bugs in release notes | 🟠 | `[Doc]` | Mailbox adapter (Phase 3) with `plus-addressing` per run `[Guess: depends on Exchange config]` |
| 6 | **Duplicate-EIN hard stop** blocks re-using test data; EIN lookup endpoint exists | 🔴 | `[Doc: Input-details-for-QA-testing]` | Unique EIN generator + pre-check via `GET /sponsors/eins/{ein}`; internal "Allow duplicate EIN" is a dashboard test, not a workaround |
| 7 | **Feature flags / mocks** change behaviour (`WriteToArk`, `MockEndpointBehaviour`, PAS validation) | 🟠 | `[Doc: Feature-Flags]` | Preflight records flags; failure classification uses them |
| 8 | **Data masking & mixed formats** in saved blobs (four date formats, JSON-in-string, case drift) | 🟠 | `[Doc: BLOB testing]` | Transform catalog in field maps; "Mask(ssn)" comparer |
| 9 | **Unqork DOM stability** — Web Component + Shadow DOM; custom state select; module IDs change per release; debug fields only on QA | 🟠 | `[Doc + Research]` | Locator strategy spike **S-01**; one `Unqork*` component wrapper layer isolates DOM changes |
| 10 | **Eventual consistency** — saga processing means "saved" can lag the confirmation page | 🟠 | `[Doc + Research]` | `Eventually.PollAsync` with terminal-state detection; never `Thread.Sleep` |
| 11 | **Rebrands** — Amundi→Victory, CoPilot→Ascensus Essentials | 🟡 | `[Doc: release notes]` | Alias file + forbidden-text scan |
| 12 | **Back / refresh / session** — repeated Unqork defects (back-button, refresh re-validating fields, nav status) | 🟠 | `[Doc: release notes + known issues]` | Dedicated cross-cutting cases XC-005…007; trace recording for diagnosis |
| 13 | **Accessibility** — financial-services customer-facing forms normally carry WCAG 2.1 AA obligations; no requirement found in KB | 🟡 | `[Guess]` | Weekly axe scan, soft gate; ask Compliance (Q9) |
| 14 | **Browser/device matrix** — not documented | 🟡 | | Chromium default; ask for supported list (Q10) |
| 15 | **Third-party UIs** — ShareBuilder purchase site, Merrill demo, Vanguard Sales Bridge are not ours | 🟠 | `[Doc]` | Use the QA simulator/demo pages; never automate real third-party prod pages |
| 16 | **Time-based jobs** — Hangfire expiration/reminder/replication | 🟡 | `[Doc]` | Manual unless QA can trigger a job; documented as MAN cases |
| 17 | **Dates & time zones** — UTC shift (`Z`) produced wrong day/year defects | 🟠 | `[Doc: release notes #883894 etc.]` | Dedicated date cases + `DateAs(…)` transforms; run one test with a non-UTC browser timezone |
| 18 | **Authorization on dashboards** — external partner must only see their own data | 🟠 | `[Doc]` | Cases DSH-017 and URL-tampering XC-020; needs partner test accounts (Q8) |

### 2.2 Test infrastructure

| # | Gap | Sev | What I found | What the design does |
|---|-----|:--:|--------------|----------------------|
| 19 | **Network reach** from CI to QA/Swagger (VPN/internal only) | 🔴 | `[Doc: Useful-Links]` | Spike **S-06**; framework `EnvironmentGuard` + preflight reachability check |
| 20 | **Tool approvals** — NuGet feed rules, Node (Allure 3), browser downloads on agents, OSS license review | 🟠 | `[Guess]` | List of components + licences in [01-tech-stack-decision](../01-architecture/01-tech-stack-decision.md); fallbacks identified |
| 21 | **Licensing trap** — FluentAssertions v8+ is commercial for non-OSS use | 🟠 | `[Research]` | Not used |
| 22 | **PII in artifacts** — traces/screenshots capture typed values | 🟠 | `[Research]` | Synthetic data only; 30-day artifact retention; restricted share |
| 23 | **Secrets** — shared passwords appear in Team White pages | 🔴 | `[Doc: observed]` | Never copied; secrets from TeamCity parameters / user-secrets; personal accounts requested |
| 24 | **Fortify findings** on string-concatenated SQL in existing suite | 🟡 | `[Doc]` | No SQL by default; optional adapter uses parameterised Dapper only |
| 25 | **Parallelism limits** — NUnit parallelises *fixtures*, not tests inside a fixture, so Playwright .NET suites scale by *fixture count* | 🟠 | `[Research]` | One fixture per partner×journey; shared state forbidden; unique data per fixture |
| 26 | **Repository / CI hosting** undecided; TeamCity vs TFS Build | 🟠 | | Q2; design is CI-agnostic (`dotnet test` + scripts) |
| 27 | **Observability hooks** — correlation IDs, ELK/Jaeger links | 🟡 | `[Doc: Architecture]` | Capture `x-correlation-id` (or equivalent) from API calls into the report |

### 2.3 Data

| # | Gap | Sev | Design response |
|---|-----|:--:|-----------------|
| 28 | Valid **CRD numbers**, **dealer numbers**, **routing numbers** for QA are needed (a sample CRD did not pre-fill in a manual run) | 🟠 | Reference-data file `test-data/reference/*.json`, populated from Team White/Ravens; validated by preflight |
| 29 | **Cleanup/retention** of QA data created by automation | 🟠 | "Reset don't clean up": run-tagged data + request a periodic DBA clean-up (pattern exists in the performance-test cleanup page) |
| 30 | **QA DB refreshes** wipe accounts/data | 🟡 | Preflight verifies accounts; data created per test, not pre-seeded |
| 31 | **Partner dashboard accounts** | 🟠 | Q8; until available, partner-view cases are manual |

### 2.4 Process and people

| # | Gap | Sev | Design response |
|---|-----|:--:|-----------------|
| 32 | **Ownership split** (Ravens UI vs White API) — who fixes what a failure shows? | 🟠 | Failure categories carry an *owner hint*: UI → Ravens, saved-data → White, env → DevOps |
| 33 | **Release cadence** vs automation maintenance | 🟠 | 15–20 % of capacity reserved; release-impact selection (Phase 4) |
| 34 | **TFS integration depth** (version, permissions to create test cases / publish results) | 🟠 | Spike S-05; CSV import works on all versions |
| 35 | **Bus factor / onboarding** | 🟠 | Docs + "add a partner" kata + two QEs add scenarios during Phase 4 |
| 36 | **Reporting audience** — who reads the dashboard (devs, managers, business)? | 🟡 | Q11 — design has an *engineer view* (Allure) and a *management view* (coverage matrix) |
| 37 | **Compliance of test evidence** (is an auditable record of test runs required for releases?) | 🟡 | Run records retained with run ID, build number, git SHA, flags; Q12 |

## 3. Open questions (single list)

| Q | Question | Why it matters | Ask | Spike |
|---|----------|----------------|-----|-------|
| Q1 | Which exact Onboarding.Api routes return the **advisor blob**, **sponsor blob**, status, and plan? Do they need a token on the internal URL? | Core oracle (A4) | Team White lead | S-02 |
| Q2 | Where should this repo live, and which CI (TeamCity vs TFS Build) will run it? | Delivery | QA lead / DevOps | S-06 |
| Q3 | How do QA testers bypass OTP (fixed code flag, shared mailbox, DB)? | Sponsor automation | Team White | S-03 |
| Q4 | Is there a QA endpoint/flag to skip or fake DocuSign/Sertifi? | Sponsor end-to-end | Team White/Ravens | S-08 |
| Q5 | What is the **TFS** version and which test plan/suite structure is in use? | Import + results | TFS admin | S-05 |
| Q6 | Which existing Team White automation is current and who owns it? | Reuse | Team White | S-04 |
| Q7 | Is there a cleanup mechanism or retention window for QA onboarding data? | Data hygiene | Team White/DBA | S-07 |
| Q8 | Can we get partner-user and internal dashboard accounts (non-shared)? | Dashboard suite | Ravens/Security | S-07 |
| Q9 | Is WCAG 2.1 AA a compliance requirement? | A11y gate | Compliance/BA | – |
| Q10 | Supported browsers/devices for DOE? | Matrix | Product owner | – |
| Q11 | Who consumes test reports and in which tool (Power BI, Teams, TFS dashboards)? | Dashboard design | QA lead | – |
| Q12 | Is audit evidence required per release? | Retention | Release manager | – |
| Q13 | Offering keys and landing URLs for all Group 2.2 products | Catalog | Archers/Ravens | S-12 |
| Q14 | Are Allure CLI / Node and Playwright browser downloads allowed on agents? | Reporting | DevOps/Security | S-06 |
| Q15 | Do Ravens publish the list of promoted Unqork module IDs per release in a machine-readable form? | Impact selection | Ravens | – |

## 4. Risks that came out of this analysis

Consolidated with probabilities in [04-plan/02-risks-and-mitigations](../04-plan/02-risks-and-mitigations.md).
