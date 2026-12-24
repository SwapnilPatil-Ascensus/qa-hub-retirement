# Team Ravens SharePoint — documentation master plan

**Status:** Phase 1–2 HTML + **Sprint QA evidence (110–113)** staged (22 Dec 2026) — Swapnil upload via `PUBLISH-AND-UPLOAD.md`  
**Audience:** New Ravens QA, leads, anyone running manual regression — **not** developers only  
**Site:** [Team Ravens](https://ascensus0.sharepoint.com/sites/TeamRavens)  
**Updated:** 2026-12-21

---

## 1. What we are building (and what we are not)

| We are building | We are not building |
| --- | --- |
| A **small set of visual Site Pages** anyone can follow step-by-step | A copy of Team White’s 200+ pages |
| **QA-first** setup, access, links, manual test plan pointer, how to run a story | Paste of private automation repos, local tools, or personal report folders |
| **Original** Ravens wording + diagrams (facts from White/Confluence, re-authored) | “See my local …” / git paths / agent-only workflows |
| HTML or modern SharePoint sections with **tabs, color bands, icons, flowcharts** | Long Word docs nobody opens |

**Publishing rule:** Every sentence on SharePoint must make sense if the reader has **only** Ravens SharePoint + standard Ascensus apps. If content is needed from an internal draft, **put the content on the page** (or attach a PDF in Documents), not a pointer to a private location.

**Secrets rule:** No passwords, OTPs, `token=` portal links, or shared test-account credentials on any page. Say: *Use FreshService / ask your lead / approved vault.*

---

## 2. Design system (UX — reuse on every page)

Based on the prototype **QA Home** layout (cream background, navy header, pill tabs, color-coded callouts).

| Token | Use |
| --- | --- |
| Navy `#17324d` | Page header, active tab, primary buttons |
| Cream `#fbf8ef` | Page background (easy on eyes) |
| Blue band | Informational (“read this first”) |
| Green band | Success / QA allowed |
| Amber band | Caution / manual step / VPN |
| Red band | **Never automate PRO** / stop rules |

**Layout pattern (every hub page):**

1. **Hero** — title + one sentence “who this is for”  
2. **Sticky or pill nav** — 4–6 sections max (not 20)  
3. **“You are here”** — numbered path for the task (1 → 2 → 3)  
4. **Visual** — at least one diagram or screenshot per major section  
5. **“Done when”** — short checklist at the bottom  

**Accessibility:** 18px body, Verdana/Segoe, focus outlines, headings not skipped.

**Where drafts live (authors only):** `knowledge/team-ravens/07-sharepoint-site/pages/` as `.html` or `.md` → you publish to SharePoint **Site Pages** or upload HTML to **Documents → 00 - Start Here** (team already has `QA-Home.html` path pattern).

---

## 3. Naming conventions

### 3.1 Site Pages (title → URL slug)

| Display title | Slug pattern | Example |
| --- | --- | --- |
| `QA Home` | `QA-Home` | Front door |
| `QA — Get access (Day 1)` | `QA-Get-Access-Day-1` | FreshService |
| `QA — Product links` | `QA-Product-Links` | Tabs by group |
| `QA — Manual regression (Unqork)` | `QA-Manual-Regression-Unqork` | TFS plan 910112 |
| `QA — How we test a story` | `QA-How-We-Test-a-Story` | Process |
| `QA — LogRocket & privacy` | `QA-LogRocket-Privacy` | Masking |
| `DOE — What it is` | `DOE-What-It-Is` | Phase 2 |
| `DOE — Group 1 walkthrough` | `DOE-Group-1-Walkthrough` | Phase 2 |
| `DOE — Group 2 & 2.2` | `DOE-Group-2-and-2-2` | Phase 2 |
| `IST — Advisor app walkthrough` | `IST-Advisor-App-Walkthrough` | Phase 2 |

**Prefix rule:** `QA —` = cross-product setup/process · `DOE —` / `IST —` = application guides · no cryptic TrakIT ids in tutorial titles (those stay on existing release-note pages).

### 3.2 Documents library folders (align with site plan)

```
00 - Start Here/           ← published HTML/PDF one-pagers, printable checklists
01 - New Hire & Access/    ← ticket screenshots (no secrets), org chart
02 - QA Links & Matrices/  ← Excel inventories (Erik’s IST/Unqork files)
03 - Sprint QA Evidence/   ← per-sprint indexes + story proof (screenshots); TFS 910112 stays evergreen
04 - Visuals & Diagrams/   ← PNG/SVG exports from pages (for reuse in slides)
05 - Onboarding & Process/ ← legacy Excel; don’t duplicate page content
```

---

## 4. Information architecture (two phases)

```mermaid
flowchart TB
  subgraph phase1 [Phase 1 — Setup and QA]
    H[QA Home]
    A[Get access Day 1]
    L[Product links]
    M[Manual regression TFS]
    P[How we test a story]
    R[LogRocket privacy]
  end
  subgraph phase2 [Phase 2 — Applications]
    D0[DOE What it is]
    D1[DOE Group 1]
    D2[DOE Group 2 and 2.2]
    I0[IST Overview]
    I1[IST Create link]
    I2[IST Advisor wizard]
  end
  H --> A
  H --> L
  H --> M
  H --> P
  H --> D0
  D0 --> D1
  D0 --> D2
  H --> I0
  I0 --> I1
  I0 --> I2
```

**Phase 1** = someone can join, get access, open the right QA URL, find the manual test plan, run a sprint story safely.  
**Phase 2** = they understand what DOE/IST *are* and can walk a happy path with pictures.

---

## 5. Phase 1 — page-by-page spec (build first)

### 5.1 QA Home (front door)

| Item | Detail |
| --- | --- |
| **Reader goal** | “Where do I click first?” in 30 seconds |
| **Sections** | Start here (numbered) · Environments table · Hard rules · Today’s blockers · People & links |
| **Visuals** | Environment map diagram (DEV/QA/PRO) · icon strip for G1/G2/2.2/IST |
| **Inline content** | Known issues (e.g. SecureAuth QA outage) — accurate wording only |
| **Links out** | Child pages only + Team White Architecture (external) |
| **Do not** | Mention private report folders or local servers |

**Draft status:** `pages/QA-Home.html` refreshed (hub nav, plan 910112, env diagram).

---

### 5.2 QA — Get access (Day 1)

| Item | Detail |
| --- | --- |
| **Reader goal** | Complete access without paging five people |
| **Sequence** | 1) FreshService account · 2) VPN · 3) Catalog tickets · 4) Mirror person · 5) Verify login |
| **Visuals** | Flowchart: Day 1 → Week 1 · table of tickets (214 BOSS, 215, 320 OTP, 368, 460, 469, NPA) with **what each unlocks** |
| **Source to re-author** | Team White *Access and Application Testing References*; Ascensus access catalog (no passwords) |
| **Do not** | Duplicate White passwords; link White for “full matrix” only |

**Draft status:** `pages/QA-Get-Access-Day-1.html` (FreshService flow + verify checklist; White screenshots linked).

---

### 5.3 QA — Product links

| Item | Detail |
| --- | --- |
| **Reader goal** | Open the right QA app for Group 1 / 2 / 2.2 / IST |
| **UI** | **Tabs:** G1 · G2 · G2.2 · IST · APIs & tools · PRO warning (collapsed) |
| **Visuals** | Partner logo strip or screenshot thumbnails per group (use existing PNGs in Ravens knowledge assets — upload to SharePoint `03 - Visuals`) |
| **Content** | **Full clickable URLs** for QA hosts only |
| **Source to re-author** | White DOE Product Links; Ravens partner matrix (retyped, QA URLs only) |

**Draft status:** `pages/QA-Product-Links.html` (tabbed QA URLs).

---

### 5.4 QA — Manual regression (Unqork)

| Item | Detail |
| --- | --- |
| **Reader goal** | Know manual coverage lives in TFS plan **910112**, not API plan 647787 |
| **Sections** | Why a separate plan · Suite list (DOE G1/2/2.2, IST) · How to execute · Who owns updates |
| **Visuals** | Simple suite tree diagram · screenshot of TFS define view (sanitized) |
| **Links** | [Define plan](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&suiteId=910113) · [Execute](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/execute?planId=910112&suiteId=910113) |
| **Do not** | Link to git export folders |

**Draft status:** `pages/QA-Manual-Regression-Unqork.html`.

---

### 5.5 QA — How we test a story

| Item | Detail |
| --- | --- |
| **Reader goal** | Repeatable sprint QA from assignment to “ready for PRO” |
| **Sequence** | Pick up story → read AC → test in QA → evidence → regression pointer → ADO comment (human paste) |
| **Visuals** | Sprint cycle swimlane (plan → test → regress → release) |
| **Rules block** | IST: stop before Submit · DOE: disposable data · PRO: manual checkout only |
| **Source to re-author** | Team White Definition of Done; Ravens agreements (process guides) |

---

### 5.6 QA — LogRocket & privacy

| Item | Detail |
| --- | --- |
| **Reader goal** | Run masking audits without leaking PII |
| **Visuals** | Masked vs cleartext example (fake data) · project name for QA |
| **Source** | Ravens LogRocket notes (re-authored) |

---

## 6. Phase 2 — application guides (after Phase 1 published)

Build in this order so each page assumes Phase 1 is done.

| Order | Page | Core narrative | Key visuals |
| --- | --- | --- | --- |
| 1 | **DOE — What it is** | Groups 1, 2, 2.2 in plain English; who uses what | One landscape diagram (Unqork + secure-qa + email) |
| 2 | **DOE — Group 1** | Landing → advisor → sponsor → dashboard; read-only landing checks | Landing fee screenshot per partner (subset) · flowchart |
| 3 | **DOE — Group 2 & 2.2** | BAML portals, ShareBuilder simulator, Sales Portal combos | Portal + Sales Portal screenshots |
| 4 | **IST — Overview** | Advisor investment wizard vs API plan 909465 | CC23 row concept (non-technical) |
| 5 | **IST — Create an investment link** | Swagger **or** Partner Dashboard — step numbers | POST/GET swimlane · sample JSON in page (fake ids) |
| 6 | **IST — Advisor wizard** | Landing → lineup → models → review (stop before Submit) | Screen gallery from approved reference PNGs |

**Source material to harvest (re-write, do not migrate):**

| Topic | Read internally (authors) | Publish on SharePoint |
| --- | --- | --- |
| DOE flows | `team-ravens/02-doe-product/01–10`, `03-workflows-and-diagrams.md` | Inline diagrams + short steps |
| IST flows | `team-ravens/02-doe-product/08-ist-workflow.md`, onboarding-kb IST | Inline + link to Swagger QA |
| Architecture | Team White Architecture (Miro) | **Link only** — do not duplicate Miro |
| Field-level detail | onboarding-kb field atlases | Optional “deep dive” PDF in Documents, not required for day 1 |

---

## 7. Visual asset plan

| Asset | Phase | Action |
| --- | --- | --- |
| G1 landing PNGs (8 partners) | 2 | Upload to `03 - Visuals`; embed in G1 page |
| G2 / G2.2 / Sales Portal PNGs | 2 | Already in Ravens assets — upload once |
| IST reference screens | 2 | Upload; use on IST wizard page |
| Mermaid diagrams | 1–2 | Export PNG from diagrams during authoring; embed on page |
| TFS suite tree | 1 | One sanitized screenshot + ASCII/tree graphic |
| FreshService | 1 | 2–3 screenshots (ticket create, catalog) — no PAT/OTP |

**Rule:** No screenshot containing real SSN, token URL, or mailbox OTP.

---

## 8. Build workflow (how we produce pages)

```mermaid
flowchart LR
  A[Harvest facts from White / Confluence / walks] --> B[Draft HTML in 07-sharepoint-site/pages]
  B --> C[Swapnil review in browser]
  C --> D[Publish Site Page or upload HTML to 00 - Start Here]
  D --> E[Link from QA Home + CollabHome]
```

| Step | Owner | Done when |
| --- | --- | --- |
| Approve this master plan | Swapnil + Anitha/Emanuel | Names + phase order agreed |
| Phase 1 HTML drafts (6 pages) | Agent + Swapnil | All open offline, no private refs |
| Publish Phase 1 | Swapnil (SharePoint edit) | CollabHome links to QA Home |
| Phase 2 outlines | Agent | One-page outline per app page approved |
| Phase 2 HTML + visuals | Agent + Swapnil | Published incrementally |

---

## 9. Verification checklist (before each publish)

- [ ] Reader can complete the task **only** using this page (no “ask Swapnil for the file”)  
- [ ] No git, localhost, or personal report references  
- [ ] No secrets; PRO links behind warning label  
- [ ] At least **one diagram or image** per page  
- [ ] Section count ≤ 6; page scroll ≤ ~3 screens on laptop  
- [ ] “Done when” checklist present  
- [ ] Links tested on VPN  
- [ ] Anitha or peer dry-run (optional but recommended for Phase 1)

---

## 10. Suggested timeline (realistic)

| Week | Deliverable |
| --- | --- |
| **W0** | Approve this plan; agree page titles with leads |
| **W1** | QA Home + Get access + Product links (HTML publish) |
| **W2** | Manual regression + How we test + LogRocket |
| **W3** | CollabHome nav + Documents folders + visual uploads |
| **W4+** | Phase 2 DOE What + Group 1 (one page at a time) |

---

## 11. Open decisions for Swapnil / Anitha

1. **Publish format:** Native SharePoint sections only vs upload **self-contained HTML** to `00 - Start Here` (faster UX control — current `QA-Home.html` pattern).  
2. **White Product Links:** Ravens QA links **replace** daily use for QA, or overlay with “full matrix on White” link?  
3. **TFS plan ownership:** Confirm Ravens owns plan **910112** on SharePoint page copy.  
4. **Who updates blockers** on QA Home (monthly rotation?).  
5. **Phase 2 priority:** DOE Group 1 first vs IST create-link first?

---

## 12. Immediate next step (after you say go)

1. Refresh **QA Home** HTML (nav to all Phase 1 children + TFS links).  
2. Build **QA — Get access** as full HTML (sequential steps + flowchart).  
3. Build **QA — Product links** as tabbed HTML with full QA URLs.  
4. Publish trio to SharePoint with you on SSO; link from CollabHome.

No Phase 2 app pages until Phase 1 is live and someone new can follow it end-to-end.