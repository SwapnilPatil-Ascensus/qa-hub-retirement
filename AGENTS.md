# QA Hub — Unified Agent Guide

**Unified Workspace:** `C:\Development\workspace\qa-hub`  
**External KB (Leave Untouched):** `C:\Development\workspace\qa-automation-kb` (its Retirement content is mirrored inside `knowledge/` here; do NOT modify the external repo unless asked).

---

## Hard Non-Negotiable Rules

1. **QA Only:** NEVER open, query, or automate PRO hosts (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`, `internal-api.ascensus.com`, PRO SQL). Only Swapnil runs PRO manually.
2. **TFS / ADO scope:**
   - **Sprint work items:** Read-only (`GET`/WIQL). Draft ADO comments as `<taskId>-tfs-comment.html` in the story folder — Swapnil pastes them. No transitions, comments, or attachments via API.
   - **Test plans & test cases:** Allowed when Swapnil explicitly approves. Create/update plans, suites, and test case work items (e.g. Team Ravens Unqork manual regression via `test/scripts/Push-TfsManualRegression.ps1` + `.local/tfs-git-credentials.yaml`). Ask first if permission is unclear.
3. **Zero Secrets Stored:** NEVER write passwords, portal tokens (`token=`), OTP codes, `.env`, `runs.json` (only empty `[]`), `storage_state.json`, or real/999-PRO SSNs in any file. Show OTPs in chat only.
4. **Stop for Sign-In:** If SSO, Authenticator, or Unqork login is needed, stop and ask Swapnil. Never type a password.
5. **Story Lifecycle & Standard:**
   - Every story/task record goes in `products/<product>/releases/<year>/sprint-<n>/stories/<id>-<slug>/`.
 - Every finished story produces BOTH an interactive **HTML report** and a **Word `.docx`** via `templates/QaReport.ps1` (which automatically adds running headers on pages 2+ and `Page X of Y` footers on every page), following `templates/REPORT-STANDARD.md`.
 - After any real QA walk, the HTML report must include a **How we tested** tab: Walk A / B / C (or Case 1 / 2 / 3), each with numbered steps and the screenshots for that walk right under it (not a screenshot dump only at the end). See `templates/REPORT-STANDARD.md` §10 and story 902002.
 - When Swapnil says a story is **ready for ROLL TO PRO**, the HTML report must include a tab titled exactly **ROLL TO PRO** (create criteria, behaviour matrix, exact PRO steps, and `RollToProChecklist` with checkboxes that persist Done/Pass in the browser). See `templates/REPORT-STANDARD.md` §11 and story 902002.
 - Refresh `.\templates\Build-StoriesHome.ps1` whenever a story is created, updated, or archived so `stories-home.html` and `hub-data/stories-catalog.json` stay current.

---

## Workspace Map

| Folder | Purpose | Key Files / Scripts |
| --- | --- | --- |
| Root | Local server, 1-click launcher, domain setup, Launchpad HTML | `Start-QaHub.ps1`, `Launch-QaHub.ps1`, `Launch-QA-Hub.bat`, `Register-QaHubLauncher.ps1`, `Setup-QaHubDomain.ps1`, `hub.config.json`, `stories-home.html` |
| `ui/` | Dyslexia-friendly & Edge Read-Aloud friendly web UI + offline `mermaid.min.js` | `ui/index.html`, `ui/assets/app.css`, `ui/assets/app.js` |
| `templates/` | Unified HTML + Word reporting, Stories Home generator, Image masking, ADO template | `QaReport.ps1`, `StoryReport.template.ps1`, `Build-StoriesHome.ps1`, `REPORT-STANDARD.md`, `QaImageTools.cs.txt` |
| `docs/` | Architecture, Systems/APIs/DBs, KT & Gaps, Agents Directory, History, **AI Rebuild Blueprint** | `docs/AI-REBUILD-BLUEPRINT.md`, `docs/AGENTS-DIRECTORY.md`, `docs/AGENT-HISTORY-AND-LESSONS.md`, `docs/SYSTEMS-AND-INTEGRATIONS.md` |
| `hub-data/` | Hub state (`story-status.json`, `stories-catalog.json`, `bookmarks.json`, `knowledge-gaps.json`) | Managed via UI & `Build-StoriesHome.ps1` |
| `products/doe/` | Digital Onboarding Experience (G1, G2, G2.2) | `Open-QaApp.ps1`, `Get-QaPlanStates.ps1`, `Get-QaSql.ps1`, `Get-QaOtp.ps1`, `Docs/STATE-OF-WORK.md`, `Docs/PLAN-LEDGER.md` |
| `products/ist/` | Investment Selection Tool + IST Studio (.NET 8, port 5088) | `Start-IstStudio.ps1`, `scripts/`, `Docs/command-center.json`, `Docs/scenarios/combos/`, `Docs/STATE-OF-WORK.md` |
| `products/logrocket/` | LogRocket PII Masking Audit (Python/Playwright) + Story 879035 | `src/logpocket/`, `STATE-OF-WORK.md`, `releases/` |
| `knowledge/` | Retirement Knowledge Base + KT MP4 Recordings & Transcripts + Confluence MTP Mirror | `knowledge/recordings/`, `knowledge/agent-playbook/`, `knowledge/confluence-mirror/`, `knowledge/team-white/`, `knowledge/team-ravens/` |
| `.cursor/` | Unified Workspace Rules & Skills | `.cursor/rules/qa-hub.mdc`, `.cursor/skills/<skill>/SKILL.md` |

---

## Start Every Session Here

1. Read `docs/ACCESS-AND-LOGINS.md` & the relevant product `STATE-OF-WORK.md`:
   - DOE: `products/doe/Docs/STATE-OF-WORK.md` & `products/doe/Docs/PLAN-LEDGER.md` (`.\products\doe\Get-QaPlanStates.ps1`)
   - IST: `products/ist/Docs/STATE-OF-WORK.md`
   - LogRocket: `products/logrocket/STATE-OF-WORK.md`
2. Use the skill matching the task under `.cursor/skills/`:
   - `doe-qa`, `doe-release`, `doe-prod-checkout`
   - `ist-qa`, `ist-release`
   - `logrocket-qa`, `qa-session-start`
3. Start QA Hub: `.\Start-QaHub.ps1` (serves `http://qahub.localhost` if domain setup ran, and `http://localhost:5090`).
