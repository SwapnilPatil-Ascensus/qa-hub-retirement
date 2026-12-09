# AI Disaster Recovery & Rebuild Blueprint (Build QA Hub From Scratch)

> **Purpose:** If this workspace or machine ever crashes or starts fresh, any AI coding agent can read this blueprint plus the markdown files in `docs/`, `templates/`, and `knowledge/` to **reconstruct the entire QA Hub platform from scratch** cleanly and safely.

---

## 1. Non-Negotiable Safety Rules (Apply Before Writing Any File)

1. **QA Only:** Never open, hit, or automate PRO hosts (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`, `internal-api.ascensus.com`, PRO SQL). Only Swapnil runs PRO checkouts manually.
2. **Never Mutate TFS:** TFS queries (`Invoke-RestMethod -UseDefaultCredentials` on `http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/`) are strictly `GET` / read-only WIQL. Draft ADO comments as `<taskId>-tfs-comment.html` locally; Swapnil pastes them.
3. **Zero Secrets in Repo:** Never write passwords, portal link tokens (`token=`), OTP codes, `.env`, `runs.json` (except empty `[]`), `storage_state.json`, or real/999-PRO SSNs into tracked files. Always exclude them in `.gitignore` and in the Hub HTTP file server's `$denyFile` regex.
4. **Leave External KB Untouched:** `C:\Development\workspace\qa-automation-kb` remains Swapnil's separate KB repo; QA Hub holds a self-contained Retirement copy under `knowledge/`.

---

## 2. Target Repository Layout (`C:\Development\workspace\qa-hub`)

```text
qa-hub/
  Start-QaHub.ps1                # PowerShell 5.1 HttpListener server (qahub.localhost:80 & localhost:5090)
  Setup-QaHubDomain.ps1          # One-time Admin script: netsh urlacl for qahub.localhost:80 (no hosts edit; *.localhost resolves in the browser)
  hub.config.json                # Declarative product & tab definitions
  stories-home.html              # Generated standalone Stories Homepage (Current / Archived tabs)
  AGENTS.md                      # Agent rules and routing for unified workspace
  README.md                      # Human entry guide
  RUN.md                         # Running QA Hub, IST Studio, Domain setup & Troubleshooting
  .gitignore                     # Blocks secrets, tokens, .venv, bin/obj, temp HTML
  .cursor/
    rules/*.mdc                  # Unified agent rules (qa-hub, doe-qa, ist-qa, logrocket-qa, prod-checkout)
    skills/*/SKILL.md            # Unified skills for every workflow
  hub-data/
    story-status.json            # Persisted Current vs Archived story state + curated metadata
    stories-catalog.json         # Auto-scanned JSON catalog across products/*/releases/
    bookmarks.json               # Environment-separated bookmarks (QA / DEV / TOOLS / PRO-Swapnil-Only)
    knowledge-gaps.json          # Open questions & upcoming KT meeting agenda tracker
  ui/
    index.html                   # Dyslexia-friendly, Edge Read-Aloud friendly SPA shell
    assets/
      mermaid.min.js             # Offline Mermaid diagram engine
      app.css                    # Warm Cream / Crisp Slate themes, readable typography, cards, animations
      app.js                     # All interactive views (Home, Stories Current/Archive, DOE, IST, LogRocket, Systems, Recordings, Access, Standards, Explorer)
  templates/
    QaReport.ps1                 # Single-model HTML + Word (.docx with running header & Page X of Y footer) generator
    StoryReport.template.ps1     # Story build-report.ps1 starter
    REPORT-STANDARD.md           # Authoritative HTML + Word + PDF + masking standard
    Build-StoriesHome.ps1        # Scans stories & updates stories-catalog.json + stories-home.html / index.html
    Build-ListenPage.ps1         # Standalone Edge Read-Aloud HTML converter
    QaImageTools.cs.txt          # C# GDI+ utility for light-blue PROD masking, stacked strips, full-page pairs
    ado-comment.html             # ADO paste-ready HTML comment starter
  docs/
    AI-REBUILD-BLUEPRINT.md      # This disaster recovery spec
    AGENTS-DIRECTORY.md          # Dedicated multi-agent roles & starter prompts
    AGENT-HISTORY-AND-LESSONS.md # Consolidated historical findings across DOE, IST, LogRocket & KB
    ARCHITECTURE-AND-NAVIGATION.md
    SYSTEMS-AND-INTEGRATIONS.md
    KT-NOTES-AND-GAPS.md
    ACCESS-AND-LOGINS.md
    RELEASE-PROCESS.md
    PROMPTS.md
  products/
    doe/                         # Scripts (Open-QaApp, Get-QaPlanStates, Get-QaSql, Get-QaOtp, Build-DoeLinks), Docs, design, test-data, tools, releases
    ist/                         # IstStudio (.NET 8 minimal API, port 5088), scripts, Docs (command-center.json, scenarios, figma, KT), templates, releases
    logrocket/                   # Python Playwright audit package (src/logpocket, config, resources, tests, scripts, docs, releases)
  knowledge/                     # Copied from qa-automation-kb/retirement (00-getting-started, agent-playbook, confluence-mirror, links, team-directory, team-ravens, team-white, tools, unqork, recordings)
```

---

## 3. Core Engine Specifications (How Each Script Must Be Built)

### A. `Start-QaHub.ps1` (Local Server — PowerShell 5.1, Zero External Dependencies)
- Uses `System.Net.HttpListener`.
- Automatically stops stale `Start-QaHub.ps1` listeners, scans port pool `5090..5095` to pick the first free port, and writes `hub-data/runtime.json`.
- **Dual Binding:** Attempts `http://qahub.localhost/` (when `qahub.localhost` resolves to `127.0.0.1` and port 80 ACL/admin permits) alongside `http://localhost:<port>/` (`5090..5095`). Supports CORS for `stories-home.html` bookmark probing + HTTP `200`/`206` Range streaming for `.mp4` videos.
- **One-Click Launchers:** `Register-QaHubLauncher.ps1` registers `qahub://start`, `qahub://setup-domain`, `qahub://stop` in `HKCU\Software\Classes\qahub` invoking `Launch-QaHub.vbs` -> `Launch-QaHub.ps1` cleanly from Chrome/Edge bookmarks.
- **Security File Guard (`Resolve-Safe`):** Canonicalizes paths, enforces containment inside configured root folders, blocks `.git`, `.venv`, `node_modules`, `.env`, `runs.json`, `storage_state.json`, `.key`, `.pem`, `password`, `secret`.
- **API Routes:**
  - `GET /api/config` — Products, tabs, `qahub.localhost` domain status, live TCP checks for child apps (`IST Studio:5088`).
  - `GET /api/stories?p=<id>` — Folder-level story list per product.
  - `GET /api/stories/catalog` — Full enriched catalog combining filesystem scan + `hub-data/story-status.json`.
  - `POST /api/stories/status` (requires `X-QaHub: 1`) — Toggles `archived` (`true`/`false`), verdict, or archive note in `hub-data/story-status.json` and refreshes `stories-catalog.json` + `stories-home.html`.
  - `GET /api/bookmarks` — Returns `hub-data/bookmarks.json`.
  - `GET /api/gaps` / `POST /api/gaps` (requires `X-QaHub: 1`) — Reads/updates open meeting questions (`hub-data/knowledge-gaps.json`).
  - `GET /api/qalinks`, `GET /api/commandcenter`, `GET /api/payloads`, `GET /api/combos`, `GET /api/dir`, `GET /api/search?q=`.
  - `GET /api/sql/status` — Read-only SQL Ping + recent 15 `Get-QaPlanStates` rows (safe non-PII summary) on demand.
  - `POST /api/makelink` (requires `X-QaHub: 1`) — Calls QA API `https://internal-api-qa.ascensus.com/onboarding/api/investments` ONLY (never PRO), returns `portalLink` transiently to UI without writing tokens to disk.
  - `POST /api/start` — Launches whitelisted child apps (`Start-IstStudio.ps1` minimized).
  - `/f/<root>/<path>` and `/ui/<asset>` — Safe static file server.

### B. `templates/QaReport.ps1` (HTML + Word Report Engine)
- **Single model (`$Model`) -> Two outputs:**
  1. Interactive HTML (`Write-QaReport`): Navy hero + summary header + sticky tabs + sticky section menu + click-to-copy ID chips + image lightbox.
  2. Word `.docx` (`Convert-QaHtmlToDocx` via Word COM): `0.5 in` left/right margins, `48 pt` top/bottom, `DifferentFirstPageHeaderFooter = -1`, `OddAndEvenPagesHeaderFooter = 0`, primary running Header (`Title` left / `QA Only (Non-PROD)` right with bottom border), Footer on **every page** (`QA Report · Generated yyyy-MM-dd · Internal QA Use Only` left / Word dynamic `PAGE` of `NUMPAGES` right), explicit `width` + `height` via `System.Drawing.Image`, all pictures embedded (`BreakLink()`), and `$word.Quit([ref]0)` so headless Word never hangs.

### C. `templates/Build-StoriesHome.ps1`
- Scans `products/*/releases/` (or single-repo `releases/`), reads `README.md` + files + `hub-data/story-status.json`, updates `hub-data/stories-catalog.json`, and builds standalone offline `stories-home.html` / `index.html` with **Current** vs **Archived** tabs, filters, and Edge Read-Aloud semantic tags.

### D. Child Apps
- **IST Studio (`products/ist/IstStudio/`):** .NET 8 ASP.NET Minimal API on `http://localhost:5088`. Hardcoded host guard enforcing `internal-api-qa.ascensus.com`.
- **LogRocket Python Checker (`products/logrocket/`):** Python `logpocket` package + Playwright (`pip install -e .`, `playwright install chromium`). Uses dynamic `project_root()` resolution (`src/logpocket/paths.py`).

---

## 4. Step-by-Step Recovery Procedure From Zero

1. **Install prerequisites (if fresh Windows PC):** Git, PowerShell 5.1 (built-in), Microsoft Edge, Microsoft Word (for `.docx` export), .NET 8 SDK (for IST Studio), Python 3.11+ (for LogRocket Playwright audit), SSMS / Netskope Private Access.
2. **Recreate folders & restore/regenerate scripts** per Section 2 & 3 above.
3. **Verify environment access:**
   - Run `products\doe\Get-QaSql.ps1 -Action Ping` (Windows auth -> `RDRE1-QDBBEC02,5100`).
   - Run `products\ist\scripts\Get-MyIstStories.ps1` (Windows auth -> TFS GET).
   - Verify Outlook / SharePoint / Unqork QA sign-in manually in Edge.
4. **Optional local domain (`qahub.localhost`):** Run `.\Setup-QaHubDomain.ps1` once as Administrator (`netsh http add urlacl` for `qahub.localhost:80`; never use a real public domain such as `qahub.com`, and the company hosts file is locked to `RSD\FILE_Modify_HOSTS`).
5. **Start Hub:** `cd C:\Development\workspace\qa-hub && .\Start-QaHub.ps1` -> opens `http://qahub.localhost` (or `http://localhost:5090`).
6. **Rebuild story index:** `.\templates\Build-StoriesHome.ps1`.
