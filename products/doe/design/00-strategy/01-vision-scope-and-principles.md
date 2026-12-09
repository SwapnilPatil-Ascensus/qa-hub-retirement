# 01 — Vision, scope and principles

> **Purpose:** agree what this framework is for, what it is *not* for, and the rules every later decision is checked against.

## 1. Problem statement

DOE is a no-code Unqork front end (owned and supported by Team Ravens) sitting on top of Team White's APIs (Onboarding, Sales, Workflow, Messaging, Setup.Plan). `[Doc]` Today:

- Manual testers walk the UI per release and record results in **TFS test plans** (not Azure DevOps Services).
- Team White has Playwright .NET tests plus API/blob tests, but they are scattered and partly DB-query based.
- When a UI submission "succeeds" on screen, nobody systematically proves the **saved data equals the entered data** across the partner/offering variants. Past defects show this is where the real bugs live: `planName` missing from the sponsor blob, `businessNameDisplay` in the wrong blob, `planEffectiveDateNew` empty, sponsor blob missing for Ascensus keys. `[Doc: Workflow-Execution---BLOB-Testing]`
- Team White's code base is moving to the QA lead's side ("we will own it"), so the test assets must be maintainable by a small QA team, not by the original developers.

## 2. Vision

> One lightweight, readable framework that proves — on every build of QA — that each DOE partner flow **looks right, behaves right, and saves exactly what the user entered**, and that tells a tester *why* in under five minutes when it does not.

## 3. Goals and measurable targets

| ID | Goal | Target (proposed) | How measured |
|----|------|-------------------|--------------|
| G1 | Fast confidence on every QA deployment | Smoke ≤ 10 min, 100 % of entry points reached | Nightly + post-deploy run duration |
| G2 | Regression across all partners/offerings | Group 1 full regression ≤ 45 min with 4-way parallel | CI duration |
| G3 | Every automated submission verified through the API | 100 % of E2E tests end with submitted-vs-saved check | Framework rule + code review |
| G4 | Manual cases traceable | 100 % of manual cases in TFS with unique `TC-…` ID; ≥ 60 % of P1/P2 cases have an automated twin by end of Phase 3 | Coverage page |
| G5 | Easy for QA | New partner scenario added in ≤ 1 day; new test in ≤ 1 hour | Dry-run during handover |
| G6 | Triage speed | Root cause category known in ≤ 5 min from report | Retrospective sampling |
| G7 | Stability | Flaky rate < 2 % over 20 runs; quarantine ≤ 5 tests at any time | Dashboard flaky list |
| G8 | Safety | 0 runs against non-QA hosts; 0 secrets in repo | `EnvironmentGuard` + secret scan |

## 4. Non-goals

| Not in scope | Reason / alternative |
|--------------|----------------------|
| Database queries | Per direction; API is the contract. Optional read-only adapter is a *fallback* only (see [04](../01-architecture/04-submitted-vs-saved-validation.md)) |
| Replacing Team White's own API/unit tests | Complementary; this framework treats APIs as a *read-only oracle* |
| Performance/load testing | Existing JMeter/Taurus assets `[Doc]`; the framework only records timing budgets |
| PRO execution | Never. Hard-blocked in code |
| Automating real third-party sites (real ShareBuilder, real Merrill Edge, Vanguard SSO provider) | Use simulators/QA stubs only |
| LogRocket verification | Replaced by our own evidence bundle; optional session-URL enricher |
| Government Savings (GS) stack | Separate program; Java/Selenium |

## 5. Scope matrix

| Dimension | In scope | Notes |
|-----------|----------|-------|
| Groups | Group 1 (8 offerings), Group 2 (BAML, ShareBuilder), Group 2.2 (Sales Portal + advisor/partner products) | Full list in [02](02-product-and-test-surface.md) |
| Roles | Advisor, Sponsor (business owner), Internal dashboard user, External partner dashboard user | Partner-user dashboards need accounts `[NEED_INPUT]` |
| Layers | UI, API read-verification, workflow status, documents (presence + key content), emails (Phase 3), downstream records (Phase 3, adapter-based) | Downstream = PAS, Cliff, Chorus, Salesforce, DCA |
| Environments | QA (`retsupport-qax.unqork.io` + QA APIs); DEV/DEV2 optional via config | Allow-list enforced |
| Browsers | Chromium (Chrome/Edge channel) mandatory; Firefox/WebKit smoke optional | Business browser policy `[NEED_INPUT]` |
| Devices | Desktop mandatory; mobile viewport check for landing + start form | |

## 6. Principles (the "constitution")

1. **Test the contract users and partners see.** UI behaviour + saved data — not implementation details.
2. **API, not DB.** Reads go through documented Swagger endpoints. If an endpoint is missing, raise it to Team White rather than reaching around it.
3. **Simple beats clever.** If a junior QE cannot read a test top to bottom in two minutes, it is too clever.
4. **One obvious way.** One way to wait, one way to log, one way to build data, one way to add a partner. No parallel mini-frameworks.
5. **Isolated and repeatable.** Each test creates its own data (unique EIN, unique email, run-tagged names) and never depends on another test. Reset, don't clean up.
6. **Configuration over code.** Partner differences live in `PartnerCatalog` + field-map JSON, not in `if (partner == …)` branches.
7. **Fail with evidence.** Every failure ships: trace, screenshot, ledger, comparison report, API call log, correlation IDs.
8. **Fix flakiness at the cause.** No blanket retries, no sleeps. Quarantine has an owner and a 30-day expiry.
9. **Docs live next to code.** A change to a screen/flow updates the case, the page object and the field map in the same PR.
10. **Honest labels.** Anything inferred is tagged `[Guess]`; anything unknown is `[NEED_INPUT]`. No silent assumptions.

## 7. Stakeholders and ownership

| Role | Who (from KB) | Interest |
|------|---------------|----------|
| Framework owner / QA lead | Swapnil Patil `[Doc]` | Design, standards, reporting |
| Manual testers | Retirement QA team `[NEED_INPUT: names]` | TFS plans, case library |
| Team White (APIs) | Dev leads `[Doc: team-directory]` | Swagger stability, read endpoints, QA flags |
| Team Ravens (Unqork UI) | Ravens leads `[Doc]` | Release notes → module-impact mapping |
| Release/DevOps | TeamCity/Octopus owners `[NEED_INPUT]` | Build agents, triggers, secrets |

## 8. Definition of "done" for the whole initiative

- [ ] Smoke, Content, Group 1 regression, Group 2/2.2 regression run unattended on TeamCity.
- [ ] Every E2E test performs a submitted-vs-saved comparison with partner-specific field maps.
- [ ] Manual case library imported in TFS, with automation linkage visible per case.
- [ ] Coverage dashboard published (partner × scenario heat-map, trends, flaky list).
- [ ] Two QA engineers (not the author) have each added a new scenario using only the docs.
- [ ] Runbook for triage and maintenance accepted by the QA lead.
