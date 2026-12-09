# QA Hub — Architecture, Navigation & Troubleshooting Guide

---

## 1. One-Click Morning Launch (Chrome / Edge Bookmark or Desktop)

- **Bookmark `C:\Development\workspace\qa-hub\stories-home.html`** in Chrome or Edge:
  1. Click **`Run / Start QA Hub App`** (`qahub://start`) — cleanly stops any stale QA Hub process, picks the first open port in **`5090–5095`**, masks behind **`http://qahub.localhost/`** (when enabled), and lights up **`Open QA Hub App`**.
  2. Click **`Open QA Hub App`** or any **Quick Open** tab pill (`DOE Hub`, `IST Hub`, `Systems & DBs`, etc.).
  3. The **Stories & Reports Registry** sits inside a collapsible drawer (closed by default) so your bookmark launchpad stays simple and uncluttered.
- **Desktop / Batch Fallback:** Double-click **`QA Hub`** on your Desktop or **`Launch-QA-Hub.bat`** inside `qa-hub`.
- **PowerShell:** `cd C:\Development\workspace\qa-hub; .\Start-QaHub.ps1` (press `Ctrl+C` or click **Stop App**).

---

## 2. Setting Up the `qahub.localhost` Local Domain (One-Time Admin Step)

Windows protects port `80` behind Administrator permissions. Once you click **`Enable http://qahub.localhost/ (Admin Once)`** on `stories-home.html` (or run `.\Setup-QaHubDomain.ps1` in an Administrator PowerShell):

1. No hosts-file edit is needed: Edge/Chrome resolve `*.localhost` names to this PC by themselves (the company hosts file is locked to the `RSD\FILE_Modify_HOSTS` group, so `qahub.com` / `qahub.test` could not be used; `qahub.com` is also a real public website).
2. Registers `netsh http add urlacl` for `http://qahub.localhost:80/`, `http://www.qahub.localhost:80/`, and ports `5090..5095` so **`Start-QaHub.ps1` runs on `http://qahub.localhost/` without needing UAC every morning**, automatically routing to whichever port (`5090–5095`) is active.
3. Also keeps `http://localhost:<port>/` live as an instant fallback.

---

## 3. Navigation & Dyslexia / Edge Read-Aloud Features

- **Reading Themes (Top Bar):**
  - **Warm Cream (Default):** `#fbf8ef` paper background, `1.75` line height, letter/word spacing tuned for comfortable reading without glare.
  - **Crisp Slate:** High-contrast clean white/slate view.
  - **Text Size (`A` / `A+` / `A++`):** Scales prose across all tabs and remembers your choice.
- **Microsoft Edge Read Aloud (`Ctrl+Shift+U`):**
  - Decorative buttons, copy pills, and raw Mermaid code blocks are marked `aria-hidden="true"`, while headings, summaries, cards, and transcripts sit inside semantic `<main><article>` blocks so Edge reads cleanly without speaking button labels!
  - Click **Listen / Reader Mode** in the top bar to hide the sidebar chrome and optionally use the built-in browser voice player (`Play / Pause / Speed`).
- **Main Sections:**
  1. **Home & Story Hub:** Current vs Archived stories, quick environment-coded bookmarks, live IST Studio & SQL status, search bar (`Ctrl+K`).
  2. **DOE Hub:** Business guide, end-to-end diagrams, page-by-page walkthrough screenshots, QA Apps launcher, Plan Ledger, Prod Checkout standard.
  3. **IST Hub:** Business guide, 314-row Command Center, 65 Review Combos + `Make QA link`, Figma 168-frame gallery, Scenarios, Stories.
  4. **LogRocket Hub:** PII masking audit rules, Python/Playwright suite docs, 879035 coverage matrix.
  5. **Systems, APIs & DBs:** Interactive architecture diagrams, SQL/Sybase/EDB table reference, Sagas & retry guide, PAS/Cliff/Chorus/Salesforce/DCA/Test BOSS.
  6. **Recordings & KB:** Playable KT `.mp4` videos + transcripts (Russ, Aashay, Emma), Confluence 1,552-page index, Open Scrum Questions tracker.
  7. **Access & Bookmarks:** Categorized QA / DEV / Tools / PRO-Swapnil-Only links + copyable FreshService ticket templates.
  8. **Templates & AI Guide:** Report Standard (`HTML + Word Page X of Y`), Prompts, Skills, and the **AI Rebuild Blueprint**.

---

## 4. Troubleshooting

| Problem | Cause & Fix |
| --- | --- |
| `Cannot listen on port 5090` | QA Hub is already running in another terminal. Open `http://localhost:5090` or `http://qahub.localhost`, or pass `-Port 5091`. |
| `qahub.localhost` opens "Site can't be reached" | Run `.\Setup-QaHubDomain.ps1` once in an Administrator PowerShell window, then restart `.\Start-QaHub.ps1`. |
| Word `.docx` build fails "already open" | Close the `.docx` file in Microsoft Word before running `build-report.ps1`. |
| Hidden `WINWORD.EXE` stuck after crash | Close any unused background `WINWORD` task or ensure `QaReport.ps1` uses `$word.Quit([ref]0)`. |
| `Make QA link` returns 401/403 or timeout | Check Netskope Private Access / VPN; QA API (`internal-api-qa.ascensus.com`) requires internal corporate network access. |
| SQL Ping fails (`RDRE1-QDBBEC02,5100`) | Confirm Netskope Private Access is active and FreshService ticket `469` for `Msvc_Onboarding` QA is granted for `RSD\swpatil`. |
| LogRocket SAML error `53003` | Conditional Access requires a managed browser (Edge with corporate profile) rather than an unmanaged Chromium session. |
| Video `.mp4` won't seek | Ensure QA Hub is serving via `Start-QaHub.ps1` (supports HTTP byte-range streaming) or click `Open raw` to play in Windows Media Player. |
