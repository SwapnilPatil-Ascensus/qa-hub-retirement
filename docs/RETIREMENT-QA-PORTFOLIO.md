# Retirement QA Portfolio — Applications, Technologies, and How the Work Is Done

**Owner:** Swapnil Patil, Senior SDET, IT Retirement Development (Ascensus)  
**Workspace:** `C:\Development\workspace\qa-hub`  
**Purpose:** Career documentation for resume, recruiter conversations, and agent handoff. Captures what was learned and practiced on the Retirement onboarding platform (DOE, IST, LogRocket) and the QA Hub used to run that work.  
**Scope of facts:** QA practice from November–December 2026, Sprint 110–112. Production checkouts are planned and recorded here; agents never open production hosts.  
**As of:** 2026-12-11

Related deep references: [`SYSTEMS-AND-INTEGRATIONS.md`](SYSTEMS-AND-INTEGRATIONS.md), [`ARCHITECTURE-AND-NAVIGATION.md`](ARCHITECTURE-AND-NAVIGATION.md), [`../knowledge/onboarding-kb/INDEX.md`](../knowledge/onboarding-kb/INDEX.md), [`AGENT-PORTFOLIO-BRIEF.md`](AGENT-PORTFOLIO-BRIEF.md).

---

## 1. Professional summary (resume-ready)

Senior SDET on Ascensus Retirement, covering small-business retirement plan onboarding. Quality ownership spans Digital Onboarding Experience (DOE Groups 1, 2, and 2.2), the Investment Selection Tool (IST), and LogRocket session-replay privacy masking. Work combines manual end-to-end QA in Unqork, API and SQL verification, document and email validation (DocuSign, PAS, Cliff, Outlook), release checkout support, and an internal QA platform (QA Hub) that keeps story records, evidence, and HTML plus Word reports consistent.

Domain outcome: a plan can go from advisor sale to a live recordkeeping account, with investment lineup, signed documents, and sponsor welcome mail. QA proves that path in the QA environment, then supports release-day production checkout as a human-run activity.

---

## 2. What the business does

Retirement plans need two things before participants can save:

1. **A plan record** — sponsor, product, fees, documents, signatures. DOE builds this.
2. **An investment lineup** — funds, models, and defaults. IST builds this.

They meet when the plan is far enough along for investments to be chosen and later written toward ARK recordkeeping.

| Person | Uses | Goal |
| --- | --- | --- |
| Advisor / partner | Partner Dashboard, IST portal link, Sales Portal, partner landings | Start the plan or investment selection |
| Sponsor | Invite link and one-time code | Confirm business details and sign |
| QA (Swapnil) | QA Hub, Unqork QA, Swagger, SQL, Outlook, DocuSign demo | Prove screens and data in QA |
| Ops / release | TrakIT, SharePoint Team White / Team Ravens | Ship and check out production |

```mermaid
flowchart LR
  Sale[Sale / partner / CRM] --> DOE[DOE plan record]
  Sale --> IST[IST investment lineup]
  DOE --> Docs[PAS + DocuSign + Cliff]
  IST --> Lineup[Funds, models, defaults]
  Docs --> Install[Plan installation]
  Lineup --> Install
  Install --> ARK[ARK recordkeeping]
```

---

## 3. Product portfolios

QA Hub treats Retirement as three product portfolios plus a knowledge base.

| Portfolio | What it is | Surfaces tested |
| --- | --- | --- |
| **DOE** | Digital Onboarding Experience | Group 1 partner landings, Group 2 BAML and ShareBuilder, Group 2.2 Sales Portal |
| **IST** | Investment Selection Tool | Advisor wizard, Command Center (314 rows / 65 shapes), favorites, models, Review |
| **LogRocket** | Session replay and PII masking | QA project `smallbusinessonboarding-qa`; production replay project used only for human release validation |
| **Knowledge** | Team White, Team Ravens, Unqork notes, KT recordings, onboarding KB | Local mirror inside `knowledge/` |

Story records live at `products/<product>/releases/<year>/sprint-<n>/stories/<id>-<slug>/`.

### 3.1 DOE — Digital Onboarding Experience

Self-service setup of small-business 401(k) plans (Individual(k) / Solo(k) and Group). Built on **Unqork** screens. Backend writes the plan into **ARK**, generates documents in **PAS**, collects signatures in **DocuSign**, files PDFs in **Cliff**, opens operations work in **Chorus**, and creates CRM records in **Salesforce**. Business goal includes fewer NIGO submissions and faster time-to-live (about five business days on the advisor side for some Level Compensation paths).

Plan products behind the scenes: `ARKPlan4One` (Individual(k)) and `ARKPlan4Most` (Group).

| Group | Entry | Partners / products | Welcome mail |
| --- | --- | --- | --- |
| **Group 1** | Public partner landing (`partner=` + `product=`) | Victory (`AmundiDailyIk`), Ameriprise, Pershing, J.P. Morgan, Ascensus Balance Forward, Ascensus Daily Level Comp, Ascensus Daily Fee Based, State Farm | **Template B** — fax line, partner named in contribution sentence where applicable, no Next Steps block |
| **Group 2** | BAML secure-qa portal; ShareBuilder partner-site | BAML Individual(k) and Group; ShareBuilder Individual(k) and Group; Startup and Transfer | Partner-specific |
| **Group 2.2** | Authenticated Sales Portal | `Dynamic:Ascensus`; Individual(k) and Group; Ascensus Essentials / CoPilot; Raymond James; One Digital 3(38) | **Template A** — Next Steps and Fort Washington addresses |

DOE stages: Sales → Plan initiation (advisor, CRD, dealer) → Plan design (funds, eligibility, fees, bank) → Completion (documents, e-sign, ARK write, activation).

Group 1 sponsor spine after advisor Finish: setup mail → Mimecast link unwrap → sponsor OTP from QA SQL (shown in chat only) → business, owners, eligibility → employer acknowledgment → DocuSign demo → Welcome Template B.

Group 2 BAML adds dual OTP (email then phone), disclosure PDF, funding and banking, Review, Almost Done, document prep, DocuSign.

Group 2.2: Sales Portal generates the advisor welcome → advisor dual OTP → advisor information and dealer → fund list → advisor fees and RIA payment → client information → advisor fee DocuSign → sponsor setup mail → sponsor OTP and business → plan-document DocuSign → Welcome Template A.

QA proof that a DOE plan finished:

- Group 1: `OnboardingState.CurrentState = Final` and typically at least 4 documents (State Farm 5).
- Group 2.2: `PlanId` lives on `dbo.Onboarding`; `OnboardingState.ArkPlanId` stays blank.
- Welcome mail template matches the group.
- SQL document rows and Cliff index agree when the story requires it.

Every DOE plan created in QA is written to `products/doe/Docs/PLAN-LEDGER.md`. A **Not final** onboarding is never reused. Each new QA onboarding needs a unique synthetic EIN.

### 3.2 IST — Investment Selection Tool

Advisor application that builds the fund lineup: funds, models, plan default (QDIA), forfeiture, administrative fee credit account (AFCA), Review, and Download a copy.

The **Command Center** is the legal combination table: **314 rows**. Experience flags `Fixed`, `PickOne`, `Custom` (Open Architecture), `NotAllowed`, and `NotApplicable` decide which screens appear for fund list, models, plan default, and forfeiture/AFCA. Those rows collapse to **65 Review shapes** (R01–R65). A pairwise set of 28 shapes covers option pairs. Missing screens are judged against the GET `commandCenterCode` and experience flags, not against a single happy-path walk.

Creation paths:

| Path | Who | How |
| --- | --- | --- |
| Partner Dashboard | Business / partners | Test BOSS → Test Sponsor access → Newport partner dashboard → Digital IST Plans → Create New IST Record For Plan |
| QA Hub / IST Studio | Swapnil and agents | Pick a Command Center row, create the investment on the QA onboarding API, open the portal link |
| Swagger | QA / API | `POST /investments`, then `GET` for `portalLink` |

The portal link is token-based and has no advisor password. Reopening resumes the saved step. Proposal ids are unique 12-digit values and are never reused. A first-open case needs a new investment. QA walks **stop before Submit** on Review unless the case says to finish.

Advisor UI calls Unqork (`POST /fbu/uapi/workflow/ist/step/...` and module execute), not the onboarding API, during the walk. Lineup needs at least three funds. Ticker suggestions often need Enter or a click on the choice row.

Command Center mix observed in QA: models `NotAllowed` 174 rows, `Custom` 99, `Fixed` 37, `PickOne` 4. Compensation is mostly Fee Based (280 rows) with Level Compensation (33 rows). Fiduciary types include 3(38), 3(21), and None. Products include Ascensus, Mercer, Merrill Lynch, Vanguard, Goldman, and pooled employer plans.

### 3.3 LogRocket — session replay and masking

LogRocket records Unqork DOM and network activity for small-business onboarding. QA uses project `smallbusinessonboarding-qa`. DEV and QA funnels report into that QA project. Sessions are created by walking DOE or IST first, then reviewed in LogRocket.

Masking verdicts:

| Replay appearance | Verdict |
| --- | --- |
| Masked (`███`) | Pass |
| Typed field shows blank | Observation for developers |
| Cleartext SSN, bank, DOB, token, or similar | Fail |

Story **879035** (LogRocket setup for SBR client flow tracking) covered Group 1, Group 2, Group 2.2 / Sales Portal, and IST. QA and production replay validation were recorded complete on 2026-12-09. Cleartext values are never copied into story documents.

---

## 4. Technologies — what they are and how they are used

### 4.1 Product and platform stack

| Technology | Role | How Retirement uses it |
| --- | --- | --- |
| **Unqork** | Low-code UI host | DOE and IST screens. QA host `retsupport-qax`. Designer used for module inspection when signed in. Angular controls (including `ui-select`) bind typed values only through real input events. |
| **Kong API Gateway** | Routing, IP allow lists, token plugins | Routes `/onboarding/*` and `/sales/*` |
| **Onboarding.Api** | Main BFF | DOE submissions, OTP, IST `/investments`, DCA document sync. QA: `internal-api-qa.ascensus.com/onboarding/api` |
| **Sales.Api** | Group 2.2 backend | Sales Portal (`Dynamic:Ascensus`) and welcome-email trigger |
| **Onboarding.Workflow.Api** | Workflow orchestration | Step orchestration for onboarding |
| **Onboarding.Messaging.Api** | MassTransit host | Saga retry endpoint and PAS expected-document config |
| **Onboarding.Setup.Plan** | Plan creation | Calls ARK and PAS; plan creation status dashboard |
| **RabbitMQ + MassTransit** | Messaging and sagas | Plan design, Salesforce opportunity, plan establishment, document generation, installation |
| **.NET services** | Middle tier | Team White APIs and integrations |
| **SQL Server** | Onboarding database | `Msvc_Onboarding` on QA `RDRE1-QDBBEC02,5100`, Windows auth. Tables include `Onboarding`, `OnboardingState`, `CommandState`, `Document`, `OTP`, IST `DataReadModel` / `DataWriteModel`, `investments.CommandCenter`, `Funds`, `AdvisorFavorites`. Sensitive DOE values sit encrypted in `DataSecureModel`. |
| **Sybase / ARK** | Recordkeeping | Creates the 6-digit plan id, RK system, defaults, and establish. QA UI `ark-qa.ascensus.com`, database `bps_test`. |
| **DCA / EDB** | Digital Client Access | Plan and document display after Hangfire sync from Cliff |
| **PAS** | Plan Adoption System | Generates adoption and fee PDFs before DocuSign |
| **DocuSign** | E-signature | QA demo host `apps-d.docusign.com`. Pre-sign views show an In Process watermark. Finish redirects with `signing_complete`. |
| **Cliff** | EDMS | Indexed signed PDFs under `DOCUMENT_MANAGEMENT` |
| **Chorus (SS&C)** | BPM | Installation and exception work items |
| **Salesforce** | CRM | Opportunity and contacts via connected app |
| **Hangfire** | Background jobs | DCA sync of adoption / RCMA PDFs |
| **CQRS read/write models** | IST persistence | Investment data JSON with sensitive fields masked in read/write models |
| **Microsoft SQL / SSMS** | Data checks | Read-only QA plan state, document counts, OTP lookup |
| **Outlook on the web** | Email evidence | Welcome mail, completed-docs mail, DocuSign notices |
| **SharePoint** | Product source of truth | Team White and Team Ravens sites |
| **Azure DevOps / TFS** | Work items and git | `tfs.ascensus.com` Portfolio collection. QA reads work items; comments are drafted locally for paste. |
| **TrakIT** | Release tickets | Release scheduling, implementation checklists, checkout sign-off |
| **Figma** | Design reference | IST frames, view and comment |
| **AG Grid** | IST tables | Fund lineup, models, target-date bands |
| **Test BOSS / Newport** | Partner operations | Sponsor impersonation and Digital IST plan management |
| **LogRocket** | Session replay | Privacy masking audit |
| **Mimecast** | Email link protection | Sponsor invite links are unwrapped before OTP; auth strings are not stored |
| **Microsoft SSO / Authenticator** | Sign-in | Outlook, SharePoint, LogRocket SAML. Unqork employee login uses Google SSO. |
| **Netskope Private Access** | Corporate network | Required for TFS, SQL QA, Cliff QA, and internal APIs |

### 4.2 MassTransit sagas QA cares about

| Saga | Purpose | Typical failure signal |
| --- | --- | --- |
| `InitializePlanDesign` | Save design and create ARK plan id | `CreatePlanInArkFailed` |
| `UpdateBusinessInformation` | Salesforce opportunity and contacts | `CreateOpportunityInSalesforceFailed` |
| `InitiatePlanTransfer` | Prior-plan docs to Cliff and Chorus | Retryable failed states |
| `InitializePlanEstablishment` | ARK defaults, establish, PAS | `EstablishPlanFailed`, `ComplianceCheckFailed` |
| `InitializePlanDocuments` | PAS package before DocuSign | Document verify timeout; signature skip on technical issues |
| `InitiatePlanInstallation` | Audit PEK, Cliff upload, Chorus, close Salesforce | Can complete with failures recorded in step history |
| `PrefillSponsorEmail` | Sponsor email prefill in Unqork | `PrefillSponsorEmailFailed` |

QA can exercise failure UI with saga `mockConfig` without breaking PAS.

### 4.3 QA Hub and local tooling stack

| Technology | Role |
| --- | --- |
| **PowerShell 5.1** | `Start-QaHub.ps1` HTTP listener, DOE SQL/OTP/plan-state scripts, story report builders |
| **HttpListener** | Local server on ports 5090–5095, optional `http://qahub.localhost/` |
| **HTML / CSS / JavaScript** | Dyslexia-friendly hub UI, Warm Cream / Crisp Slate themes, Edge Read Aloud, Mermaid diagrams |
| **.NET (ASP.NET Core)** | IST Studio on `http://localhost:5088`, host-locked to the QA onboarding API |
| **Python 3.11+ / Playwright** | LogRocket masking audit package `logpocket` |
| **Microsoft Word COM** | `.docx` reports with 0.5 in margins, running header, `Page X of Y` footer |
| **GDI+ / image tools** | Light-blue masking of production comparison screenshots |
| **JSON** | Story status, catalog, bookmarks, Command Center export |
| **Cursor agent skills** | Session start, DOE QA, IST QA, LogRocket QA, release records, production-checkout assistant |

QA Hub sections: Home and stories, DOE, IST, LogRocket, Systems/APIs/DBs, recordings and KB, access and bookmarks, templates and AI guide. IST Studio starts with the hub when autostart is on.

---

## 5. How the work is done

### 5.1 Session start

1. Read workspace rules, access matrix, and the product state file (`STATE-OF-WORK.md`; DOE also uses the plan ledger).
2. Confirm QA SQL, TFS read access, and which sign-ins are already live. Passwords and MFA stay with Swapnil.
3. Follow the matching skill: DOE QA, IST QA, or LogRocket QA.
4. Keep automation on QA hosts only.

### 5.2 Story lifecycle

1. Pull the work item read-only from TFS.
2. Write pre-test plan, test plan, and cases before execution. Review expected results with business and development when the story needs it.
3. Execute in QA. Capture screenshots under each walk, not only as a dump at the end.
4. Build one HTML report and one Word report. After a real QA walk, the HTML includes a **How we tested** tab with Walk A / B / C (or Case 1 / 2 / 3), numbered steps, and the screenshots for that walk.
5. When a story is ready for production rollout, the HTML includes a **ROLL TO PRO** tab: create criteria, behavior matrix, exact production steps, and a checklist.
6. Draft a paste-ready TFS comment as `<taskId>-tfs-comment.html`. Swapnil pastes it.
7. Refresh Stories Home so Current and Archived stay accurate. Archive after implementation.

Report standard: `templates/QaReport.ps1` and `templates/REPORT-STANDARD.md`. Production comparison images are masked in light blue.

### 5.3 DOE execution habits

- Open QA apps with `products/doe/Open-QaApp.ps1`.
- Use unused synthetic people and a unique EIN.
- Read OTP from QA SQL and show it in chat only.
- Wait through “Preparing the documents” and the DocuSign loader (it can sit near 98%). Do not navigate away mid-prep.
- Confirm plan state with `Get-QaPlanStates.ps1` and add the plan to the ledger immediately.
- Group 2.2 checks: dealer ZIP and phone required; dealer CRD differs from advisor CRD; asset-based fee is entered in percentage points (`.5` means 50 bps).
- CRD lookup fills and can lock advisor name, email, and phone. Test lookup and manual entry when the story touches advisor identity.
- Angular phone masks format on blur. Native value assignment does not bind; real typing does.

### 5.4 IST execution habits

- Trust `commandCenterCode` and experience flags from the investment GET.
- `/investments/commandcenter/options` lists legal values, not legal combinations. The combination is a Command Center row.
- Do not open two IST sessions in the same browser profile.
- Do not edit the shared network Command Center workbook.
- Reuse an unspent link for the same row when the studio offers one. Mark a finished first-open as spent.
- Stop before Submit on Review unless instructed.
- Do not call write-to-ARK, send-to-Cliff, disable, or reset unless the story says so.

### 5.5 Release and production checkout

Release tracking uses TrakIT (example: TrakIT 29415 on 2026-11-20). Production test data follows `products/doe/Docs/PROD-TEST-DATA-STANDARD.md`. Swapnil (or the named teammate) runs production manually. The checkout assistant reads Outlook, compares Welcome Template B (Group 1) and Template A (Group 2.2), extracts the client number for recordkeeping follow-up, and drafts the Operations cleanup mail. Agents do not open production hosts.

Road-to-PRO packs for DOE and IST live in `products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md` and `products/ist/Docs/ROAD-TO-PRO-TEST-DATA.md`.

### 5.6 Safety rules that shape the practice

- QA hosts only for agent automation.
- TFS stays read-only from automation; comments are drafted for a human paste.
- Passwords, portal tokens, OTP codes, and real or production-format SSNs stay out of files.
- Sign-in stops for Swapnil.
- IST Submit stays gated.
- External knowledge repo `qa-automation-kb` stays untouched; Retirement content is mirrored under `knowledge/`.

---

## 6. Participation — what was personally practiced

Role: quality practice for DOE / Unqork, IST, and LogRocket on Team Ravens work, with Team White as the middle-tier platform team.

Practiced activities:

- End-to-end DOE walks across Group 1 partners, Group 2 BAML, and Group 2.2 Sales Portal, including advisor fee forms, hire-date rules, accessibility, and dual-document date behavior.
- IST walks against Command Center shapes: favorites, model portfolios, rounding, column headers, Review edit, and fee/model visibility rules.
- LogRocket masking audits across DOE groups and IST, plus release validation of session replay.
- SQL verification of plan state, document counts, and OTP retrieval.
- Email and PDF comparison: Welcome templates, completed-docs attachments, DocuSign pre-sign and signed PDFs, Cliff copies, production reference PDFs with masking.
- Defect evidence for development (Aashay, Himanshu, Erik, Ian, Jodi, and others) with paste-ready comments.
- Building and operating QA Hub, IST Studio, report generation, Stories Home, plan ledger, and the picture-first onboarding knowledge base (Learn path, field atlases, screenshots).
- Release support: TrakIT checkout plan, ROLL TO PRO packs, and production-day mail comparison assistance.

Knowledge transfer absorbed: Russ Holm (IST, Test BOSS, Partner Dashboard, Command Center); Aashay and Emma (DOE end-to-end, CRD, unique EIN, DocuSign, LogRocket).

---

## 7. Story portfolio (Sprint 110–112)

Verdicts below are the hub story-status snapshot as of 2026-12-11. They describe QA records, not a claim that every item is closed in TFS.

### DOE

| Story | Title | Sprint | Hub verdict |
| --- | --- | --- | --- |
| 867081 | Sponsor Complete Welcome Email (Template A vs B) | 110 | OBS — templates verified; QR / guide link checks open |
| 875477 | Blank `recordkeepingEffectiveDate` on Group 1 Balance Forward IK | 111 | In progress — Unqork submission inspection pending |
| 882650 | Revised Advisor Fee Options forms (Group 2.2) | 112 | PASS — ROLL TO PRO pack |
| 895287 | Fix 2 high severity accessibility issues (AI85 / AI87) | 112 | PASS — ROLL TO PRO ready |
| 895865 | Allow hire date equal to business establishment date (G2 / G2.2) | 112 | PASS — ROLL TO PRO ready |
| 901461 | Dual Document Issue | 112 | OBS — retest after fix |
| TrakIT 29415 | Production checkout plan, 2026-11-20 | 111 | PASS — archived checkout package |

### IST

| Story | Title | Sprint | Hub verdict |
| --- | --- | --- | --- |
| 888041 | Favorite target-date series and deleted fund | 110 | IN PRODUCTION |
| 888043 | Favorites showing only part of the fund lineup | 110 | IN PRODUCTION |
| 888056 | Exception funds not allowed in favorites | 110 | IN PRODUCTION |
| 889111 | Fund lineup upload cancel behavior | 110 | NOT RUN — archived scaffold |
| 889482 | Edit button from Review erroring | 111 | OBS — reduced scope |
| 890148 | Column headers not showing for Hybrid QDIA | 111 | OBS |
| 891374 | Confirm Review tables have column headers | 111 | OBS — model grid headers |
| 893180 | IST module promotion review | 110 | PASS — revalidation |
| 893804 | Hide Models / Portfolio Edit on Review | 111 | PASS |
| 900906 | SLK shared modules for Favorites | 112 | IN PRODUCTION |
| 901542 | Production issue 99.99999999% model total rounding | 112 | IN PRODUCTION |
| 902002 | Favorites overwriting edit choices on second runthrough | 112 | IN PRODUCTION |
| 902978 | Create model portfolios — limit percentage entry to two decimals | 112 | PASS with observations |
| 904337 | Favorites — misaligned column headers on Build a Fund Lineup | 112 | PASS — ready for ROLL TO PRO |
| 904412 | Favorites — model portfolios not saved after Save and Continue | 112 | FAIL — reproduced on CC 23 |

### LogRocket

| Story | Title | Sprint | Hub verdict |
| --- | --- | --- | --- |
| 879035 | LogRocket setup for SBR client flow tracking | 110 | IN PRODUCTION — QA and PRO pass recorded 2026-12-09 |

Child QA tasks on 879035: 887606 Group 1, 887607 Group 2, 887608 Group 2.2 and Sales Portal, 889913 IST.

---

## 8. Domain vocabulary worth keeping on a resume conversation

Individual(k), Group plan, Daily valuation, Balance Forward, Startup, Transfer / Takeover, Advisor, Dealer, Sponsor, CRD, Fee Based, Level Compensation, asset-based fee, basis points, QDIA, 3(21), 3(38), model portfolios, target-date series, forfeiture, AFCA, Command Center, portal link, NIGO, PEK, Template A, Template B.

---

## 9. Resume bullets (copy and trim)

- Owned QA for Ascensus Retirement small-business onboarding across Digital Onboarding (partner landings, Merrill/BAML, ShareBuilder, Sales Portal), Investment Selection, and LogRocket privacy masking.
- Executed end-to-end plan setup in Unqork: advisor and sponsor paths, OTP verification, PAS document generation, DocuSign, Cliff filing, and Welcome email template checks (Template A vs Template B).
- Validated IST Command Center behavior across 314 product combinations and 65 review shapes, including favorites, model portfolios, target-date defaults, and Review rules. Used API flags (`commandCenterCode`, experience flags) before filing missing-screen defects.
- Verified plan completion in SQL Server (`Msvc_Onboarding`) against document counts, saga state, and downstream document indexes.
- Audited LogRocket session replay for PII masking on DOE and IST flows; recorded cleartext as fail, masked fields as pass, and blank typed fields as observations.
- Compared generated fee and adoption PDFs across DocuSign, email, and Cliff, including regression against masked production references.
- Built QA Hub, a local PowerShell/HTML platform with IST Studio (.NET), story catalog, evidence reports in HTML and Word, and an onboarding knowledge base used for repeatable QA.
- Supported sprint release checkout with TrakIT plans, ROLL TO PRO evidence packs, and production-day email verification while keeping production execution manual.
- Drafted defect reports with screenshots, plan ids, and reproduction steps for development and product partners.
- Applied privacy controls in QA artifacts: synthetic identities, unique EINs, and no stored credentials, tokens, or one-time codes.

### Skills line

QA / SDET · Unqork · Angular UI · REST / Swagger · SQL Server · Sybase · .NET · PowerShell · Python · Playwright · HTML/CSS/JavaScript · DocuSign · Salesforce integrations · MassTransit sagas · LogRocket · Figma review · Azure DevOps · Agile sprints · Accessibility checks · PDF and email validation · Test evidence and release checkout

---

## 10. Where the supporting record lives

| Need | Location |
| --- | --- |
| This portfolio | `docs/RETIREMENT-QA-PORTFOLIO.md` |
| Agent handoff | `docs/AGENT-PORTFOLIO-BRIEF.md` |
| Systems map | `docs/SYSTEMS-AND-INTEGRATIONS.md` |
| Access matrix (no secrets) | `docs/ACCESS-AND-LOGINS.md` |
| Onboarding Learn path | `knowledge/onboarding-kb/LEARN.md` |
| DOE state and plans | `products/doe/Docs/STATE-OF-WORK.md`, `PLAN-LEDGER.md` |
| IST state | `products/ist/Docs/STATE-OF-WORK.md` |
| LogRocket state | `products/logrocket/STATE-OF-WORK.md` |
| Story status | `hub-data/story-status.json` |
| Report standard | `templates/REPORT-STANDARD.md` |

Optional later knowledge work, not required for this portfolio: finish Victory plan 550736 sponsor path, remaining Group 1 partner full atlases, and Group 2.2 DocuSign loader cases that stall during document prep.
