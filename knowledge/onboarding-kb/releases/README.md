# Releases & TrakIT habits — weekend brief

**Harvested from local SharePoint mirrors:**  
- Team White plans: [`knowledge/team-white/06-releases-and-implementation-plans/`](../../team-white/06-releases-and-implementation-plans/)  
- Team Ravens notes: [`knowledge/team-ravens/03-release-notes/`](../../team-ravens/03-release-notes/)  

**Harvested:** 2026-12-04 · Summaries only — **no secrets**, **QA-focused**

This page explains how Retirement onboarding teams **document and run** production implementations so a new QA person knows what to expect on release day and what to read beforehand.

---

## Who ships what

```mermaid
flowchart LR
  subgraph Ravens["Team Ravens"]
    UQ[Unqork modules<br/>G1 / G2 / G2.2]
  end
  subgraph White["Team White"]
    API[Onboarding APIs<br/>Messaging / Workflow / Data]
    UI[Portal / Dashboard / DCA]
    IST[IST APIs & dashboard bits]
  end
  subgraph Archers["Team Archers"]
    ARK[Setup Plan / ARK defaults]
  end
  TR[TrakIT ticket] --> Ravens
  TR --> White
  TR --> Archers
  White --> OCT[Octopus releases]
  Ravens --> UDLC[Unqork UDLC promote]
```

- **White** — .NET services via **Octopus**; often lists prior versions for **rollback**.  
- **Ravens** — Unqork **UDLC** promote QA → PRO; schema/page data utilities; partner smoke lists.  
- **Joint releases** are common (example local note: Ravens `28614` “going live with Team White”).

---

## What a “good” release page contains

### Team White (implementation plan)

Pattern taken from pages under [`06-releases-and-implementation-plans/2026/`](../../team-white/06-releases-and-implementation-plans/2026/) (e.g. [`28424` Onboarding and IST Enhancements](../../team-white/06-releases-and-implementation-plans/2026/2026-08-03---28424-TeamWhite---Onboarding-and-IST-Enhancements.md)):

| Section | Content |
| --- | --- |
| TrakIT header | Number, name, start time |
| Implementation items | Octopus project → exact release version links |
| Summary of changes | Linked PBIs (DOE, IST, Salesforce, OTP, dashboard, …) |
| Unqork audit | Release Management tool link when UI ships |
| External resources | App Engineer required/standby; DBA if scripts |
| Teams involved | White, Archers, Ravens, … |
| Pre-implementation | TrakIT created → date → DB stories done → meeting invite → **4:00 ET approval cutoff** → status *Awaiting Implementation* |
| Implementation tasks | Ordered deploy steps → **smoke test owners** → TrakIT *Completed* → email NOC + App Support |
| Rollback | Prior Octopus versions (and DBA rollback if any) |

### Team Ravens (release note)

Standards: [`Release-Notes.md`](../../team-ravens/03-release-notes/Release-Notes.md)

- **One page per production deployment**  
- TrakIT #, implementation date, stories, Unqork modules, owners, validation, rollback, outcome  
- Draft until scope/TrakIT confirmed  
- Template lives on SharePoint; local folder has filled examples Jun–Nov 2026  

---

## Cadence & volume (local mirror)

| Source | Rough count | Years |
| --- | --- | --- |
| White implementation plans | 100+ total; **~57** in `2026/` | `2025/`, `2026/` |
| Ravens release notes | **~18** markdown files | Mid–late 2026 |

White folder also includes Team Archers co-ship notes (Weboptions, billing, Setup Plan API, etc.).

---

## Recurring QA smoke themes

Pulled from White/Ravens task comments (illustrative, not a checklist to run PRO):

| Area | Typical checks |
| --- | --- |
| Group 1 | Partner landings / fee products (Victory, State Farm, Ascensus Daily FB/LC, …) |
| Group 2 | BAML IK + Group; ShareBuilder IK + Group |
| Group 2.2 | Sales Portal welcome email; One Digital Chorus/Salesforce; advisor emails |
| OTP | Group 2 / 2.2 secure login path |
| Dashboard | Partner / DCA dashboard search & timestamps |
| IST | Resume investment, command-center import, target-date series, Review/Submit only when required |
| Integrations | PAS signature failures reporting; Salesforce opportunity fields; Chorus work items |

After Unqork promote: verify the **release Id** called out in the note against QA UDLC first; PRO promote is ops — Swapnil/team only.

---

## IST releases (pointers)

White IST-oriented plans (local filenames):

- `28110` IST Features Pro Deployment  
- `28217` IST Command Center Import Updates  
- `28424` Onboarding and IST Enhancements  
- `28672` IST Hot Fixes / PEK Fix  
- `28794` IST Target Date Series  

Screen-level QA behavior: [`../sharepoint/team-ravens-doe.md`](../sharepoint/team-ravens-doe.md) § IST and [`../../team-ravens/02-doe-product/08-ist-workflow.md`](../../team-ravens/02-doe-product/08-ist-workflow.md).

Hub IST atlas: [`../ist/00-overview.md`](../ist/00-overview.md).

---

## What a new QA person should do before a release

```mermaid
flowchart TD
  A[Read TrakIT / release page] --> B[List stories in scope]
  B --> C[Map to G1 / G2 / G2.2 / IST]
  C --> D[Prep QA smoke data<br/>unique EIN / CC rows]
  D --> E[Confirm access<br/>Unqork QA, Setup Dashboard, SQL]
  E --> F[Run smoke in QA after promote]
  F --> G[Draft results / ADO comment HTML<br/>Swapnil pastes]
```

1. Open the matching local note under White `06-…` or Ravens `03-release-notes/`.  
2. Extract **PBIs** and the **smoke list** from Implementation Tasks.  
3. Align partners with [`team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md`](../../team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md).  
4. Use QA Hub story folders + reports for evidence (`products/<product>/releases/...`).  
5. Never update TrakIT/TFS yourself from the agent; never store tokens/passwords.

---

## Related weekend reading

| Need | Doc |
| --- | --- |
| White platform + access | [`../sharepoint/team-white-onboarding.md`](../sharepoint/team-white-onboarding.md) |
| DOE groups + flows | [`../sharepoint/team-ravens-doe.md`](../sharepoint/team-ravens-doe.md) |
| Onboarding KB home | [`../INDEX.md`](../INDEX.md) |
| DOE plan ledger habit | [`../../../products/doe/Docs/PLAN-LEDGER.md`](../../../products/doe/Docs/PLAN-LEDGER.md) |

---

## Example local release files to skim first

**White**

- [`2026-08-03---28424-TeamWhite---Onboarding-and-IST-Enhancements.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-08-03---28424-TeamWhite---Onboarding-and-IST-Enhancements.md)  
- [`2026-11-17-29062-TeamWhite---Sales-Bridge-and-Vanguard-SSO-Roll-to-PRO.md`](../../team-white/06-releases-and-implementation-plans/2026/2026-11-17-29062-TeamWhite---Sales-Bridge-and-Vanguard-SSO-Roll-to-PRO.md)  

**Ravens**

- [`2026-08-26--28614--Group-1-and-2.2-going-live-with-Team-White.md`](../../team-ravens/03-release-notes/2026-08-26--28614--Group-1-and-2.2-going-live-with-Team-White.md)  
- [`Release-Notes.md`](../../team-ravens/03-release-notes/Release-Notes.md) (standards)  
- Recent Trakit files in the same folder (`29013`, `29154`, `29232`, `29298`, …)
