# Team Ravens — DOE SharePoint harvest (weekend brief)

**Source (local only):** [`knowledge/team-ravens/`](../../team-ravens/README.md)  
**Sites mirrored:** Team Ravens SharePoint + hands-on QA notes (2026-11)  
**Harvested:** 2026-12-04 · **QA only**

Team Ravens **supports and enhances** DOE Groups **1, 2, and 2.2** on Unqork + Ascensus APIs. They took over from **Qonnectors / Auxo** (Sep 2026). Current quality focus includes **LogRocket** session analytics and a solid QA baseline of the product.

Middle-tier / platform depth lives with Team White — see [`team-white-onboarding.md`](team-white-onboarding.md).

---

## Read this first (new QA)

| Order | Local path | Why |
| --- | --- | --- |
| 1 | [`team-ravens/README.md`](../../team-ravens/README.md) | Folder map + team links |
| 2 | [`02-doe-product/01-what-is-doe.md`](../../team-ravens/02-doe-product/01-what-is-doe.md) | One-page product + group matrix |
| 3 | [`02-doe-product/02-qa-links-and-partner-matrix.md`](../../team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md) | QA URLs / `style=` / `product=` (no PRO) |
| 4 | [`02-doe-product/03-workflows-and-diagrams.md`](../../team-ravens/02-doe-product/03-workflows-and-diagrams.md) | Landscape, G1 sequence, sagas, BAML/SB |
| 5 | [`02-doe-product/10-group1-onboarding-flow.md`](../../team-ravens/02-doe-product/10-group1-onboarding-flow.md) | Advisor → sponsor → Welcome mail |
| 6 | [`02-doe-product/08-ist-workflow.md`](../../team-ravens/02-doe-product/08-ist-workflow.md) | IST screens + Sales Portal fields |
| 7 | [`02-doe-product/05-test-strategy-and-coverage.md`](../../team-ravens/02-doe-product/05-test-strategy-and-coverage.md) | What to test + inherited White assets |
| 8 | [`03-release-notes/Release-Notes.md`](../../team-ravens/03-release-notes/Release-Notes.md) | How Ravens write release notes |
| 9 | [`00-team-and-agreements/`](../../team-ravens/00-team-and-agreements/) | Agreements + intake / escalation |

Screenshots: [`02-doe-product/assets/screenshots/`](../../team-ravens/02-doe-product/assets/screenshots/) (`g1-*`, `g2-*`, `g22-*`).

---

## What DOE is (Ravens view)

Self-service web experience: **advisor** (then **plan sponsor**) sets up a Solo(k) / Individual(k) or multi-participant Group 401(k). Front end is **Unqork**; Team White APIs write the plan into **ARK**, generate **PAS** docs, file to **Cliff**, open **Chorus**, sync **Salesforce**.

```mermaid
flowchart LR
  A[1. Sales] --> B[2. Plan initiation]
  B --> C[3. Plan design]
  C --> D[4. Completion & activation]
```

```mermaid
timeline
  title DOE delivery groups
  Group 1 : Individual(k) : 8 partners : Advisor-led
  Group 2 : IK + Group : ShareBuilder + BAML : New + Transfer
  Group 2.2 : Sales Portal : One Digital 3(38) : Essentials rebrand
  IST : Fund lineup tool : Command center / modules
```

Plan products behind the scenes: `ARKPlan4One` (P4O / IK) and `ARKPlan4Most` (P4M / Group).

---

## DOE group differences (cheat sheet)

### Group 1 — Individual(k), advisor-led

- One Unqork app (`eapp-…`); partner chosen by URL `style=` + `product=`.  
- Eight partners: Victory (Amundi), Ameriprise, Pershing, J.P. Morgan, Ascensus Bal Fwd / Daily LC / Daily FB, State Farm.  
- State Farm uses **Agent** name/email — **no CRD** on landing.  
- Typical path: landing → firm / dealer → client → transfer? → funds / design → advisor Finish → sponsor setup mail → OTP/sponsor screens → DocuSign → Welcome mail with client number.  
- Detail: [`10-group1-onboarding-flow.md`](../../team-ravens/02-doe-product/10-group1-onboarding-flow.md), Ameriprise emails [`09-group1-ameriprise-email-sequence.md`](../../team-ravens/02-doe-product/09-group1-ameriprise-email-sequence.md).

### Group 2 — IK + Group; partner purchase entry

| Partner | Entry (QA) | Notes |
| --- | --- | --- |
| **ShareBuilder** | Purchase Site Simulator `/app/partner-site` | Mimics partner purchase payload; redirects into Unqork |
| **BAML (Merrill)** | `secure-qa…/onboarding/portal/baml/initialize?plandesigntype=ik\|group` | Creates `onboardingId` → branded landing → **OTP** |

Fees and branding differ from Group 1 (see partner matrix). Transfer vs startup matters for Chorus / docs.

### Group 2.2 — Sales Portal (welcome-email generator)

- QA Sales Portal generates welcome emails by plan type, partner, valuation, channel, installation.  
- Fields walked in [`08-ist-workflow.md`](../../team-ravens/02-doe-product/08-ist-workflow.md) (same file as IST).  
- Also: One Digital 3(38), Ascensus Essentials (CoPilot rebrand), advisor email / Chorus / Salesforce changes in release notes.

### IST (Investment Selection Tool)

Not a “DOE group,” but same Unqork / portal family. Advisor opens a **tokenized** QA portal link → `retsupport-qax…/app/ist`. Screen order: start → blank vs favorite → fund lineup → models? → plan default (target date or fund) → designated accounts → **Review**.

**Do not Submit on Review** unless the case says finish the investment.

---

## Environments (QA only)

| Env | Host | Use |
| --- | --- | --- |
| DEV | `retsupport-devx.unqork.io` | Dev |
| DEV2 | `retsupport-dev2x.unqork.io` | Sales Portal copy |
| **QA** | `retsupport-qax.unqork.io` | **Test target** |
| PRO | `retsupport.unqork.io` | **Do not open** |

Full partner URL matrix (credentials removed): [`DOE-Product-Links-source.md`](../../team-ravens/02-doe-product/DOE-Product-Links-source.md) and [`02-qa-links-and-partner-matrix.md`](../../team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md).

---

## System landscape (condensed)

Full diagrams: [`03-workflows-and-diagrams.md`](../../team-ravens/02-doe-product/03-workflows-and-diagrams.md).

```mermaid
flowchart TB
  ADV[Advisor / Agent] --> EAPP[Unqork eapp]
  SPN[Sponsor] --> SIGN[Sponsor sign-in]
  EAPP --> GW[Kong]
  SIGN --> GW
  GW --> OAPI[Onboarding.Api]
  OAPI --> MSG[Sagas]
  MSG --> SETUP[Setup Plan 1-5]
  SETUP --> ARK[(ARK)]
  SETUP --> PAS[PAS]
  MSG --> CLIFF[Cliff]
  MSG --> CHORUS[Chorus]
  MSG --> SF[Salesforce]
  UI[Unqork QA] --> LR[LogRocket QA project]
```

**QA verification habit:** UI → Plan Setup Dashboard step status → `Msvc_Onboarding` → ARK tables → PAS/Cliff → Chorus → Salesforce → LogRocket replay.

---

## Team habits & agreements

From [`Processes-Guides.md`](../../team-ravens/00-team-and-agreements/Processes-Guides.md) and [`Team-Ravens-Agreements.md`](../../team-ravens/00-team-and-agreements/Team-Ravens-Agreements.md):

- **Intake** — single channel; prioritize by impact / Unqork support / integrations.  
- **Onboarding new members** — tools + Unqork + docs → orientation on groups/partners → hands-on maintenance & partner work.  
- **Escalation** — team → leadership → critical fast-track for G1/G2/G2.2.  
- **ADO/TFS** — keep statuses, estimates, blockers current; link docs; update stories after discussion (agents: **read-only**, draft comments only).

---

## Release habits (Ravens)

Local notes: [`03-release-notes/`](../../team-ravens/03-release-notes/) (~18 markdown releases Jun–Nov 2026). Standards page: [`Release-Notes.md`](../../team-ravens/03-release-notes/Release-Notes.md).

- One SharePoint page **per production deployment**  
- Include TrakIT #, date, stories, Unqork modules, owners, validation, rollback, outcome  
- Keep draft until scope/TrakIT confirmed  
- Often **co-deploy with Team White** (example: [`2026-08-26--28614--Group-1-and-2.2-going-live-with-Team-White.md`](../../team-ravens/03-release-notes/2026-08-26--28614--Group-1-and-2.2-going-live-with-Team-White.md))  
- Implementation tasks frequently: Unqork UDLC promote QA→PRO, schema/data utilities, partner smoke list  

Cross-team release picture: [`../releases/README.md`](../releases/README.md).

---

## LogRocket & open work

| Topic | Path |
| --- | --- |
| LogRocket folder | [`01-logrocket/`](../../team-ravens/01-logrocket/) |
| Session masking / PRO readiness notes | [`01-logrocket/session-replay-masking-and-prod-readiness.md`](../../team-ravens/01-logrocket/session-replay-masking-and-prod-readiness.md) |
| Kickoff meeting | [`04-meetings/2026-11-05-logrocket-kickoff/`](../../team-ravens/04-meetings/2026-11-05-logrocket-kickoff/) |
| Open items | [`05-open-items/action-items.md`](../../team-ravens/05-open-items/action-items.md) |
| Sprint QA / close-out templates | [`06-ado-work/`](../../team-ravens/06-ado-work/README.md) |
| Qonnectors handoff | [`02-doe-product/ravens-site-docs/Qonnectors-handoff-(Sep-2026).md`](../../team-ravens/02-doe-product/ravens-site-docs/Qonnectors-handoff-(Sep-2026).md) |

LogRocket QA project referenced by the team: `zid8eq/smallbusinessonboarding-qa` (sessions URL on Ravens README). PBI **879035** is the LogRocket work item called out locally.

---

## Suggested first-week QA plan (from Ravens test strategy)

1. Open access tickets (Cliff, Chorus, ARK/Sybase, SQL, TeamCity/Octopus, TFS) — White access page.  
2. Re-check all **Group 1** landings (fees + branding).  
3. Walk one full advisor → sponsor flow with a Ravens/dev buddy.  
4. Locate Playwright Group 1 / Group 2 suites.  
5. Agree KPIs with leads (defect leakage, regression, LogRocket flow time / masking).

Synthetic data habits: unique EIN; `@example.com` unless you need real mail; ShareBuilder test bank `333555222` (any routing); never PRO or real client data.

---

## Hard rules

- QA hosts only.  
- No passwords / OTPs / portal tokens / real SSNs in files.  
- IST: stop before Submit on Review unless instructed.  
- DOE: stop before destructive Submit on Review/hardstop paths unless the case says so.

**Related:** [`team-white-onboarding.md`](team-white-onboarding.md) · Hub index [`../INDEX.md`](../INDEX.md)
