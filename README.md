# QA Hub — Retirement QA Unified Platform

One unified local workspace and web application for **DOE** (Group 1, Group 2, Group 2.2), **IST**, **LogRocket**, **Systems/APIs/DBs Knowledge Base**, **KT Recordings**, and **Story Lifecycle Reporting**.

## Open QA Hub

```powershell
cd C:\Development\workspace\qa-hub
.\Start-QaHub.ps1
```

Opens **`http://qahub.localhost`** (after one-time `.\Setup-QaHubDomain.ps1` as Administrator) or **`http://localhost:5090`**.  
To open the standalone Stories Homepage offline anytime: open **`stories-home.html`** in Microsoft Edge.

## Designed For Accessibility & Read Aloud

- **Dyslexia-Friendly Reading:** Warm Cream default theme, high readability spacing, color-coded status cards, collapsible sections (`Expand All` / `Collapse All`), never dense walls of text.
- **Microsoft Edge Read Aloud (`Ctrl+Shift+U`):** Clean semantic `<main><article>` reading flow with decorative UI chrome and code blocks hidden from screen-reading, plus an inline **Reader / Listen** bar.

## Key Guides

- `RUN.md` — Running QA Hub, IST Studio, `qahub.localhost` domain setup, and troubleshooting.
- `docs/ARCHITECTURE-AND-NAVIGATION.md` — Application features, keyboard shortcuts, and troubleshooting.
- `docs/RETIREMENT-QA-PORTFOLIO.md` — Career portfolio: applications, technologies, participation, story list, and resume bullets.
- `docs/AGENT-PORTFOLIO-BRIEF.md` — Paste-ready brief so the next agent knows the Retirement portfolios and rules.
- `docs/SYSTEMS-AND-INTEGRATIONS.md` — Complete technical/business reference (Unqork, Kong, APIs, Sagas, SQL `Msvc_Onboarding`, Sybase ARK, EDB, PAS, DocuSign, Cliff, Chorus, Salesforce, Test BOSS, TrakIT).
- `docs/AI-REBUILD-BLUEPRINT.md` — Disaster-recovery specification to rebuild the entire platform from scratch.
- `templates/REPORT-STANDARD.md` — Unified HTML + Word (running header & `Page X of Y` footer) report standard.
