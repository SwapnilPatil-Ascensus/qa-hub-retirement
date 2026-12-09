# Team White — SharePoint harvest (weekend brief)

**Source (local only):** [`knowledge/team-white/`](../../team-white/README.md)  
**Exported from:** Ascensus Team White SharePoint (content mirrored locally; secrets already `[REDACTED]`)  
**Harvested:** 2026-12-04 · **QA only** — never open PRO hosts from automation

Team White owns the **middle tier** for Digital Onboarding Experience (DOE): APIs, sagas, Kong gateway, partner dashboard / DCA, and integrations to ARK, PAS, Cliff, Chorus, Salesforce, and OTP. Unqork UI support for Groups 1 / 2 / 2.2 is Team Ravens (see [`team-ravens-doe.md`](team-ravens-doe.md)).

---

## Read this first (new QA)

| Order | Local path | Why |
| --- | --- | --- |
| 1 | [`team-white/README.md`](../../team-white/README.md) | Folder map + White reading order |
| 2 | [`02-doe-product-and-business/Digital-Onboarding-Experience-Handoff-Document.md`](../../team-white/02-doe-product-and-business/Digital-Onboarding-Experience-Handoff-Document.md) | Who / what / groups / go-live dates |
| 3 | [`02-doe-product-and-business/Architecture.md`](../../team-white/02-doe-product-and-business/Architecture.md) | Four stages + API / saga idea |
| 4 | [`04-testing-and-qa/DOE---QA-Testing.md`](../../team-white/04-testing-and-qa/DOE---QA-Testing.md) | Early happy-path notes (historical) |
| 5 | [`04-testing-and-qa/Onboarding-Project-Access-and-Application-Testing-References.md`](../../team-white/04-testing-and-qa/Onboarding-Project-Access-and-Application-Testing-References.md) | Access tickets checklist |
| 6 | [`02-doe-product-and-business/Useful-Links.md`](../../team-white/02-doe-product-and-business/Useful-Links.md) | QA Swagger, dashboards, Unqork SSO (**no passwords**) |
| 7 | [`03-dev-and-devops/`](../../team-white/03-dev-and-devops/) especially saga / SecureAuth OTP pages | How plan setup actually runs |
| 8 | [`06-releases-and-implementation-plans/2026/`](../../team-white/06-releases-and-implementation-plans/2026/) | How TrakIT + Octopus releases look |

Also bookmark the Ravens product pack: [`team-ravens/02-doe-product/`](../../team-ravens/02-doe-product/README.md).

---

## Product overview (what White builds)

DOE is a **self-service advisor + sponsor** path to stand up a small-business 401(k) (Individual(k) / Group) without paper. Goal from the handoff: fewer NIGOs and ~**5 business days** to live.

```mermaid
flowchart TB
  subgraph Experience["Experience (Unqork / portals)"]
    UQ[Advisor & sponsor Unqork apps]
    SP[Sales Portal]
    PD[Partner / DCA dashboard]
  end
  GW[Kong + SecureAuth]
  subgraph White["Team White middle tier"]
    OAPI[Onboarding.Api]
    SAPI[Sales.Api]
    MSG[Messaging / MassTransit sagas]
    WAPI[Workflow.Api]
    SETUP[Setup.Plan API — Archers]
  end
  subgraph Backends["Downstream"]
    ARK[(ARK / Sybase)]
    PAS[PAS docs]
    CLIFF[Cliff]
    CHORUS[Chorus]
    SF[Salesforce]
    SQL[(Msvc_Onboarding SQL)]
  end
  UQ --> GW --> OAPI
  SP --> SAPI
  PD --> OAPI
  OAPI --> MSG --> SETUP --> ARK
  MSG --> PAS --> CLIFF
  MSG --> CHORUS
  MSG --> SF
  OAPI --> SQL
```

**Four logical stages** (Architecture + Handoff):

1. **Sales** — find the right plan / partner purchase  
2. **Plan initiation** — advisor + sponsor details, dealer / CRD  
3. **Plan design** — funds, defaults, eligibility, fees, bank  
4. **Completion & activation** — documents, e-sign, write to ARK, ops work items  

**Delivery groups (from handoff):**

| Group | Live (handoff) | Scope |
| --- | --- | --- |
| Group 1 | 2025-07-16 | Individual(k) only — 8 partner products |
| Group 2 | 2025-10-21 | IK + Group; New + Transfer — ShareBuilder, BAML |
| Group 2.2 | 2026 wave | Sales Portal, One Digital 3(38), Essentials rebrand, etc. |
| IST | 2026 | Investment Selection Tool features / command center |

Sister teams called out in the handoff: **Archers** (ARK Setup Plan), **Yellow Jackets** (DocuSign), **Qonnectors/Auxo** (Unqork build → handed to Ravens Sep 2026), Chorus / Cliff / Salesforce owners.

---

## Ways of working (White)

Local copies under [`01-team-and-ways-of-working/`](../../team-white/01-team-and-ways-of-working/):

- Teamwork Agreement / DoR / DoD for Onboarding  
- Scrum of Scrums, sprint planning templates  
- **New Team Member Onboarding** — meeting invites, Teams channels, Useful Links, TFS backlog  
- **New Hire Setup for SQEs** — TeamCity, Octopus, TFS, Sybase, TrakIT  

For SQE day-one tooling, prefer the newer **Access and Application Testing References** page over the older new-hire setup alone.

---

## Access references (QA — request via ticket)

Summarized from [`Onboarding-Project-Access-and-Application-Testing-References.md`](../../team-white/04-testing-and-qa/Onboarding-Project-Access-and-Application-Testing-References.md) and [`Useful-Links.md`](../../team-white/02-doe-product-and-business/Useful-Links.md). **Passwords are not stored here.**

| Need | QA pointer |
| --- | --- |
| Unqork experience | `retsupport-qax.unqork.io` (designer/SSO via `mfaqa.ascensus.com/secureauth21`) |
| Partner / Test Boss | Newport Test Boss → Test Sponsor → partner dashboard QA |
| Cliff QA | `cliff.qa.internal.ascensus.com` |
| Chorus QA | SS&C beta portal |
| SQL | `Msvc_Onboarding` on QA SQL (ticket; DBA named on access page) |
| Sybase / ARK | `bps_test`, `ark-qa.ascensus.com` |
| Swagger (QA) | `internal-api-qa.ascensus.com/onboarding/...` (Api, Setup Plan, Workflow, Messaging, Tools, Dashboard) |
| Build / deploy | TeamCity Onboarding project; Octopus Onboarding project group |
| Repos | TFS `Onboarding`, `DCA` |
| Test artifacts | SharePoint Test Results folder; TFS test plans for API / Workflow / ARK |
| Playwright | Group 1 page + Group 2 EndToEnd path in Onboarding repo |
| Observability | ELK (Onboarding space), Jaeger tracing QA, Hangfire QA, New Relic |

**First-week checklist (White access page):** VPN → Test Boss → tickets for Cliff/Chorus/Newport/Sybase/ARK/SQL → TeamCity/Octopus visibility → bookmark Useful Links + Product Links → find Test Results + SQL → clone Onboarding and add NuGet sources.

---

## IST references (in White releases)

IST is part of the onboarding platform; White release notes often ship IST with DOE APIs / dashboard.

Local IST-flavored implementation plans (examples):

- [`2026-06-25---28110-Team-White-IST-Features-Pro-Deployment.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-06-25---28110-Team-White-IST-Features-Pro-Deployment.md)  
- [`2026-07-09---28217-TeamWhite---IST-Command-Center-Import-Updates.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-07-09---28217-TeamWhite---IST-Command-Center-Import-Updates.md)  
- [`2026-08-03---28424-TeamWhite---Onboarding-and-IST-Enhancements.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-08-03---28424-TeamWhite---Onboarding-and-IST-Enhancements.md) — resume investment, CC import, custom models, OTP reset, Salesforce 2.2  
- [`2026-08-31---28794-Team-White---IST-TargetDate-Series.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-08-31---28794-Team-White---IST-TargetDate-Series.md)  
- Hot-fix / PEK: `28672` notes in the same folder  

**QA Hub IST walkthrough (screen order):** [`team-ravens/02-doe-product/08-ist-workflow.md`](../../team-ravens/02-doe-product/08-ist-workflow.md)  
**Hub IST guides:** [`onboarding-kb/ist/00-overview.md`](../ist/00-overview.md)

IST habit for QA: stop before **Submit** on **Review the plan** unless the story says finish.

---

## Release / implementation habits (White)

Folder: [`06-releases-and-implementation-plans/`](../../team-white/06-releases-and-implementation-plans/) (~100+ plans; **57** files under `2026/` alone). See also [`../releases/README.md`](../releases/README.md).

Typical page shape:

1. **TrakIT #** + name + implementation window  
2. **Modules / Octopus release links** (Onboarding.Api, Messaging, Workflow, Data, Portal, DCA UI, Setup.Plan, …)  
3. **Summary of changes** — linked PBIs  
4. **Unqork release management** audit tool link (when UI ships)  
5. **Teams involved** (White, Archers, Ravens, App Engineer, DBA standby)  
6. **Pre-implementation** — TrakIT created, date set, DB stories done, meeting invite, 4:00 ET approval cutoff, status → Awaiting Implementation  
7. **Implementation tasks** timed list → smoke test matrix → TrakIT Completed → notify NOC / App Support  
8. **Rollback** — previous Octopus versions listed  

Post-deploy smoke themes that recur: BAML / ShareBuilder, Ascensus IK & Group fee products, OTP (G2 / G2.2), Partner Dashboard UI, **IST UI**, Salesforce fields.

---

## Useful local folders (White)

| Folder | Use |
| --- | --- |
| [`00-overview/`](../../team-white/00-overview/) | Team home |
| [`02-doe-product-and-business/`](../../team-white/02-doe-product-and-business/) | Handoff, Useful Links, DCA, data dictionaries pointers |
| [`03-dev-and-devops/`](../../team-white/03-dev-and-devops/) | Kong, RabbitMQ, sagas, OTP, Hangfire, feature flags |
| [`04-testing-and-qa/`](../../team-white/04-testing-and-qa/) | Access, Playwright, API strategy, performance |
| [`05-unqork/`](../../team-white/05-unqork/) | Unqork info / harness |
| [`06-releases-and-implementation-plans/`](../../team-white/06-releases-and-implementation-plans/) | TrakIT implementation plans by year |

---

## Hard rules for this KB

- **QA only** — do not open `retsupport.unqork.io`, PRO SQL, or PRO portal hosts from the agent.  
- **No secrets** — credentials on Useful Links are `[REDACTED]` in the mirror; never paste passwords / OTPs / `token=` into files.  
- **No TFS mutations** — read-only; draft comments for paste.  

**Related harvest:** [`team-ravens-doe.md`](team-ravens-doe.md) · [`../releases/README.md`](../releases/README.md)
