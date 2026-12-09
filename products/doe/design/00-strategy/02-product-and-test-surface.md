# 02 — Product and test surface

> **Purpose:** one consolidated inventory of *what* has to be tested: partners, screens, APIs, downstream systems. Everything here is distilled from existing KB pages; sources are named so you can verify.

## 1. System picture

```mermaid
flowchart LR
  subgraph Entry["Entry points"]
    L1["Group 1 landing pages<br/>8 offerings"]
    L2["BAML / ShareBuilder<br/>portal + simulator"]
    L3["Sales Portal<br/>Group 2.2"]
  end
  subgraph UI["Unqork - retsupport-qax"]
    ADV["Advisor flow"]
    SPN["Sponsor flow<br/>OTP + DocuSign"]
    DSH["Dashboards"]
  end
  subgraph White["Team White APIs - Kong + SecureAuth"]
    ONB["Onboarding.Api"]
    SAL["Sales.Api"]
    WF["Workflow.Api"]
    MSG["Messaging.Api<br/>RabbitMQ sagas"]
    SET["Setup.Plan API"]
  end
  subgraph Down["Downstream"]
    PAS["PAS docs"]
    CLF["Cliff"]
    CHO["Chorus"]
    SFC["Salesforce"]
    DCA["DCA"]
    DS["DocuSign"]
  end
  Entry --> UI --> White --> Down
  ONB --> SQL[("Msvc_Onboarding SQL<br/>CQRS write/read model")]
```

`[Doc: Architecture, List-of-services, Useful-Links]`

## 2. Groups and offerings

| Group | Offering key (config) | Partner / product | Notes |
|-------|----------------------|-------------------|-------|
| 1 | `AmundiDailyIk` | Victory (formerly Amundi) | Dealer CRD + Rep ID; fund restriction option; participant fee 0 % |
| 1 | `AmeripriseBalFwdIk` | Ameriprise Balance Forward | Advisor CRD |
| 1 | `PershingBalFwdIk` | Pershing Balance Forward | Advisor CRD |
| 1 | `JPMorganBalFwdIk` | JPMorgan Balance Forward | Advisor CRD |
| 1 | `AscensusBalFwdIk` | Ascensus Balance Forward (advisor) | Sponsor blob had gaps `[Doc]` |
| 1 | `AscensusDailyLCIk` | Ascensus Daily — Level Comp | Dealer CRD + Rep ID; participant fee 0.07 % |
| 1 | `AscensusDailyFBIk` | Ascensus Daily — Fee Based | Advisor CRD + Dealer CRD; advisor fee options |
| 1 | `StateFarmDailyIk` | State Farm Daily | **Agent number**, no CRD; share class I/R6 |
| 2 | `BAMLDailyIKNoAdv` | BAML Individual(k) — no advisor | Merrill Edge entry; OTP sign-in |
| 2 | `BAMLDailyGroup` | BAML Group plan | Employee upload, plan design |
| 2 | `ShareBuilderDailyIKNoAdv` | ShareBuilder Individual(k) | Purchase-site simulator |
| 2 | `ShareBuilderDailyGroup` | ShareBuilder Group | Simulator; Model IDs aligned to Ascensus Essentials |
| 2.2 | Sales Portal products `[NEED_INPUT: exact keys]` | Ascensus Essentials (CoPilot rebrand), One Digital 3(38), Vanguard (employer direct + Sales Bridge SSO), American Funds, Raymond James, Balance Forward No Advisor, IST | Keys are in the Archers "Group 2.2 offering keys" page, not exported |

Sources: `[Doc: DOE---Offering-key-design-analysis, Input-details-for-QA-testing, Additional-changes-for-group-plan-for-Group-2-2.2, Salesforce-CRM-Integration-with-DOE, team-ravens 02-doe-product]`.

### 2.1 Capabilities that vary per offering (drives data-driven design)

| Capability | Victory | Asc. DailyLC | Asc. DailyFB | Asc. BalFwd | Ameriprise/Pershing/JPM BalFwd | State Farm | BAML | ShareBuilder |
|------------|:-------:|:------------:|:------------:|:-----------:|:------------------------------:|:----------:|:----:|:------------:|
| Advisor CRD | – | – | ✔ | ✔ | ✔ | – | n/a | n/a |
| Dealer CRD | ✔ | ✔ | ✔ | – | – | – | n/a | n/a |
| Rep ID | ✔ | ✔ | – | – | – | – | n/a | n/a |
| Agent number | – | – | – | – | – | ✔ | n/a | n/a |
| Advisor-fee election | – | – | ✔ | – | – | – | – | – |
| Auto-funding screen | removed | removed | removed | `[NEED_INPUT]` | `[NEED_INPUT]` | removed | removed | removed |
| Entry mode | URL | URL | URL | URL | URL | URL | Merrill demo → portal | Simulator POST |
| Plan type | IK | IK | IK | IK | IK | IK | IK + Group | IK + Group |

`[Doc: General-API-testing-strategy (identifier matrix), release notes 2025-06-30 for auto-funding removal]`. Items marked `[NEED_INPUT]` must be confirmed in the Phase 0 selector/flow spike.

## 3. Screens and journeys

| Journey | Screens (in order) | Source |
|---------|--------------------|--------|
| Advisor (Group 1) | Landing → Start (CRD or manual) → Firm information → Dealer information → Plan details → Funds → Fees / payment elections → Review → Confirmation | `[Doc: team-ravens 04-page-walkthrough]` |
| Sponsor (Group 1/2) | Email link → OTP sign-in → Business details → Participants → Plan options → Contributions/ACH → Notices → Documents review → DocuSign → Thank-you | `[Doc]` |
| BAML | Merrill demo → Portal → Landing → Start → Plan design → OTP → Sponsor steps | `[Doc]` |
| ShareBuilder | Purchase-site simulator → redirect with params → Landing → welcome email → Sponsor steps | `[Doc]` |
| Sales Portal (2.2) | Plan type → Partner → Installation type → Generate welcome email | `[Doc]` |
| Dashboards | List (tabs, search, filters) → Plan modal → Actions (cancel, extend, reactivate, resolve hard stop, allow duplicate EIN) → Export → Analytics | `[Doc: release notes 2026]` |

Screen-level manual cases: [03-manual-test-cases](../03-manual-test-cases/README.md).

## 4. API surface used as the *oracle*

All QA Swagger pages, `[Doc: Useful-Links, Onboarding.Api-Testing-Strategy]` (host `internal-api-qa.ascensus.com`; VPN/internal network required):

| Service | Purpose for tests | Key endpoints (from docs) |
|---------|-------------------|---------------------------|
| **Onboarding.Api** | *Primary oracle* — saved data, status, plan, sponsor | `GET /onboardings/{id}` family; advisor/sponsor blob reads; `GET /sponsors/eins/{ein}` (duplicate check); `GET /sponsors/banks/{routing}`; OTP (`POST` send/validate); `GET /health` `[NEED_INPUT: exact blob read routes]` |
| **Sales.Api** | Sales Portal records, welcome email trigger | `[NEED_INPUT]` |
| **Workflow.Api** | Workflow instance + step state (did saga complete?) | `[NEED_INPUT]` |
| **Messaging.Api** | Message/saga diagnostics | `[NEED_INPUT]` |
| **Setup.Plan API / dashboard** | Plan setup steps 1–5 result in ARK | `[Doc: Plan Setup Dashboard]` |
| Hangfire dashboards | Expiration/reminder/replication jobs (read-only observation) | `[Doc]` |

**Auth** — internal service URL accepts calls without a token from the internal network; the Kong route needs a SecureAuth (realm 288) token. `[Doc: How-Kong-routing…, SecureAuth-realm]` The framework supports both, defaulting to *internal URL* for verification and *Kong URL* for a small contract-check subset.

**Behavioural traps the oracle must handle** `[Doc]`:

- Read model is **eventually consistent** (saga/MassTransit) → poll with timeout, never assert immediately.
- Sensitive fields are **masked** (SSN keeps last 4, etc.) → compare masked-aware.
- Blob values are **not uniformly typed**: four date formats in one blob, JSON encoded as strings (`tickers`), lower-cased enumerations, `Yes/No` vs `yes/no` vs boolean → per-field transforms.
- Advisor blob and sponsor blob are **separate** and must each be complete for each offering.

## 5. Downstream systems (verification phases)

| System | What to verify | Phase | Approach |
|--------|----------------|-------|----------|
| PAS | Expected document package per offering/plan options | 3 | Documents list from API + rules file (`PASExpectedDocuments`) |
| Cliff | Documents stored; PEK doc ID on Chorus item | 3 | Adapter (API if available) `[NEED_INPUT]` |
| Chorus | Work item created with correct LOBs/ONTP mapping per product | 3 | Adapter `[NEED_INPUT]` |
| Salesforce | Account/Contact/Opportunity; default accounts for no-advisor | 3 | Adapter or SF API `[NEED_INPUT]` |
| DCA | Document replication job | 4 | Hangfire read-only observation |
| DocuSign / Sertifi | Envelope created, sent, status | 3 (spike) | Stop at "sent for signature" initially |
| Email | Welcome, completion, reminder emails | 3 | Mailbox adapter |

## 6. Feature flags and environment toggles that change behaviour

`[Doc: Feature-Flags, PAS-Package-Validation]`

| Flag | Effect | Test implication |
|------|--------|------------------|
| `WriteToArk` | Writes plan to ARK or not | Preflight must record value; assertions differ |
| `MockEndpointBehaviour` (0/1/2) | None / success / failure for mocked endpoints | Use 2 for failure-path tests only on a dedicated run |
| PAS `EnableValidation`, `BypassExceptionFailure` | PAS package validation strictness | Document tests depend on it |
| Dashboard flags (`EnableISTDashboard`, `EnableSalesBridgeDashboard`, `EnableOnboardingSalesSso`) | Tabs/features visible | Dashboard suite reads flags in preflight |

Rule: **preflight records every flag value into the run report** so a "failure" caused by a flag is classified as *Environment*, not *Product defect*.
