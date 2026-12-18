# Team Ravens SharePoint — inventory + rebuild plan

Updated 2026-12-15. Access confirmed for Swapnil in Cursor browser (signed in as SP).

| Site | URL | Access |
| --- | --- | --- |
| Team Ravens | https://ascensus0.sharepoint.com/sites/TeamRavens | **Yes** — Documents + Site Pages visible; Create/upload + Edit available |
| Team White | https://ascensus0.sharepoint.com/sites/TeamWhiteCF | **Yes** — Product Links + Edit Page available |
| Confluence MTP (read-only legacy) | https://confluence.ascensus.com/display/MTP/... | Still reachable; content already mirrored under `knowledge/` |

**Architecture reference:** No exact “Architecture 20.18 / Platform 18” artifact found in the hub. Use Team White **Architecture** (Miro embeds) as the platform baseline:  
`knowledge/team-white/02-doe-product-and-business/Architecture.md` → SharePoint `MTP-Architecture-294981599`. If “20.18” is a Miro frame or a newer board, paste the link and we will pin it.

---

## What SharePoint site pieces mean

| Nav item | What it is | Use for Ravens |
| --- | --- | --- |
| **Home / CollabHome** | Landing page | Team hub: who we are, start-here links, QA status strip |
| **Conversations** | Teams channel posts surfaced in SharePoint | Chat only — not documentation |
| **Documents** | File library (Word/Excel/PDF folders) | Attachments, inventories, spreadsheets, evidence packs |
| **Pages** | Designed Site Pages (web pages) | **Primary** place for QA guides, links hubs, onboarding |
| **Notebook** | Team OneNote | Scratch / meeting notes — keep light |
| **Site contents** | Lists + libraries admin | Owners only |
| **Recycle bin** | Soft-deleted items | Recovery |

Rule of thumb: **Pages = readable hub**; **Documents = files**; **Conversations/Notebook = ephemeral**.

---

## What is on Team Ravens today

### Documents library (top folders)

| Folder | What’s inside (spot-check 2026-12-15) | Verdict |
| --- | --- | --- |
| Fund Lineup & Requirements | (empty or near-empty) | Shell only |
| General | (empty or near-empty) | Shell only |
| Meeting Notes & Recordings | (empty or near-empty) | Shell only |
| **Onboarding & Process Docs** | `Group 2 and 2.2 Unqork framework inventory.xlsx` · `IST Kickoff Helper.xlsx` · `IST Modules List.xlsx` (Erik) | Only real process files so far |
| Production Implementation | Subfolder `2026- Implementation` (Palak) | Thin |
| Sprint Artifacts | (empty or near-empty) | Shell only |
| Team Ways of Working | **Empty** | Shell only |
| **Technical Documents** | `Password Protecting PDFs.docx` (Ian) | Nearly empty — not a tech hub yet |

### Site Pages (real content lives here)

Mostly **release-note pages** (Palak / Emanuel) + a few containers:

- CollabHome, Team Agreements, Processes & Guides, Product Documentation (container — little body text)
- Many TrakIT / Roll-to-PRO release pages (Jun–Dec 2026), including Dual Document fix (Dec)
- Templates: Template Release Note, Test Template Release Notes Agent

**Gap:** Almost no QA onboarding, access tickets, DOE/IST link hubs, or day-1 guides on the Ravens site. That content sits on **Team White** or in **QA Hub local knowledge**.

---

## What Team White already has (rich)

Local mirror: `knowledge/team-white/` (~200 pages). High-value pages to **link** (do not duplicate blindly):

| Need | Team White page | Local copy |
| --- | --- | --- |
| DOE / IST / Group links | [_ DOE - Product Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx) | `02-doe-product/.../DOE-Product-Links-source.md` + team-ravens DOE docs |
| Access + FreshService tickets | [Access and Application Testing References](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Onboarding-Project-Access-and-Application-Testing-References-380127076.aspx) | `team-white/04-testing-and-qa/...` + `knowledge/00-getting-started/day-one-access-and-tickets.md` |
| Architecture / Miro | [Architecture](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Architecture-294981599.aspx) | `Architecture.md` |
| Useful links | MTP Useful Links | `Useful-Links.md` |
| QA testing notes | DOE — QA Testing | `04-testing-and-qa/` |

Confluence originals still under `knowledge/confluence-mirror/MTP/pages/` (read-only). Prefer SharePoint links for the team; keep Confluence as archive.

**Important:** White Product Links page still shows shared test-account passwords in plain text. **Never copy those into Ravens pages or this repo.** Point people to White + “ask the team / vault.”

---

## What we already built on our journey (local QA Hub)

| Area | Where |
| --- | --- |
| Day-1 brief + access tickets | `knowledge/00-getting-started/` |
| Access matrix + FreshService catalog ids | `docs/ACCESS-AND-LOGINS.md` |
| Team Ravens DOE product docs + screenshots | `knowledge/team-ravens/02-doe-product/` |
| LogRocket practice | `knowledge/team-ravens/01-logrocket/` + `products/logrocket/` |
| IST Studio, scenarios, story packs | `products/ist/` |
| DOE story packs + roll-to-pro | `products/doe/` |
| Onboarding KB (fields, test data) | `knowledge/onboarding-kb/` |
| Team White full mirror | `knowledge/team-white/` |
| Confluence MTP mirror | `knowledge/confluence-mirror/` |
| Portfolio / agent brief | `docs/RETIREMENT-QA-PORTFOLIO.md`, `docs/AGENT-PORTFOLIO-BRIEF.md` |

Story execution stays in `products/<product>/releases/...` — SharePoint should **point** to process, not become the report archive.

---

## Proposed Ravens structure

### A) Documents library (keep shells; add QA-oriented folders)

```
Shared Documents/
├── 00 - Start Here/                    # PDF/Word one-pagers if needed
├── 01 - New Hire & Access/             # ticket screenshots, checklists (no secrets)
├── 02 - QA Links & Matrices/           # Excel: partner matrix, IST modules (move Erik’s xlsx here)
├── 03 - Technical Documents/           # keep; add architecture pointers, Unqork notes
├── 04 - Onboarding & Process Docs/     # keep Erik’s inventories
├── 05 - Sprint Artifacts/              # optional lightweight dumps
├── 06 - Production Implementation/     # keep Palak’s tree
├── 07 - Meeting Notes & Recordings/    # or leave empty → use Notebook
├── 08 - Fund Lineup & Requirements/    # IST fund-list artifacts
└── 09 - Team Ways of Working/          # DoR/DoD exports if any
```

Empty shells we do not need can stay; rename/add only with team buy-in.

### B) Site Pages (designed hubs — this is the win)

Publish **tabbed / sectioned** pages (SharePoint modern sections + horizontal nav or in-page jump links):

| Page | Purpose | Tabs / sections |
| --- | --- | --- |
| **QA Home** | Front door for testers | Start here · Environments · Today’s blockers · People |
| **QA Product Links** | Ravens-owned cleaner version of White Product Links | Group 1 · Group 2 · Group 2.2 · IST · APIs · **QA only** (no PRO primary) · PRO (collapsed / warning) |
| **Access & FreshService** | How to get in | Day-1 checklist · Catalog tickets (214, 215, 320, 368, 460, 469, NPA) · Mirror who · Verify matrix |
| **Architecture (Ravens view)** | Link Miro + White Architecture | DOE · IST · Integrations (PAS, Cliff, Chorus, DocuSign) |
| **How we QA** | Process | Story folder standard · HTML+Word reports · Stop before Submit · ROLL TO PRO |
| **LogRocket** | Masking practice | QA project · Pass/Obs/Fail · PRO checkout rules |
| **New hire onboarding** | 30/60/90 | Week 1 access · Week 2 first DOE walk · Week 3 IST Studio |

Do **not** paste PRO URLs as the default click targets on QA pages. Link White for full matrix; keep Ravens QA-first.

### C) Conversations / Notebook

Leave as-is. Point “meeting notes” to Notebook or Teams; do not rebuild chat as pages.

---

## Build sequence (recommended)

1. **Agree structure** with Emanuel / Palak / Anitha (this plan).
2. Create **QA Home** + **QA Product Links** + **Access & FreshService** Site Pages (no secrets).
3. Reorganize Documents: move Erik’s three Excel files under clearer QA folders; leave release pages alone.
4. Add nav links on CollabHome → QA Home.
5. Optionally publish a slim **Architecture** page that embeds/links White Miro (not a second source of truth).
6. Keep QA Hub `knowledge/` as the editable source; SharePoint as the **team-facing** publish target.

---

## What the agent can do next (once you say go)

| Action | Can do now? |
| --- | --- |
| Draft page copy + HTML-friendly layouts in `knowledge/team-ravens/07-sharepoint-site/pages/` | Yes |
| Create Document folders / upload Word/PDF (no secrets) via browser | Yes (with you watching SSO) |
| Create modern Site Pages with sections/tabs in SharePoint UI | Yes — slower, needs your confirmation per page |
| Edit Team White Product Links to remove passwords / add tabs | Possible (Edit Page visible) — **ask White owners first** |
| Automate Graph/PnP bulk publish | Later (IT / `Sites.Selected`) |

---

## Open questions for you

1. Is “Architecture 20.18 / Platform 18” a Miro board, Azure wiki, or something else? Share the exact URL if you have it.
2. Should Ravens **QA Product Links** replace day-to-day use of White Product Links for QA, or only sit as a curated QA overlay?
3. OK to start drafting the three pages (QA Home, Product Links QA-only, Access) locally first, then publish to SharePoint together?
