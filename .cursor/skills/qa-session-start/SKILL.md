---
name: qa-session-start
description: >-
  Start or resume any Swapnil Patil Retirement QA session in QA Hub (IST, DOE,
  Group 1, Group 2, Group 2.2, Sponsor Complete email, LogRocket, TFS story or
  task). QA only. Never update TFS.
---

# QA Session Start (QA Hub)

Workspace: `C:\Development\workspace\qa-hub`.

1. Read `AGENTS.md`, `docs/ACCESS-AND-LOGINS.md`, and the product state file:
   - DOE: `products/doe/Docs/STATE-OF-WORK.md` & `products/doe/Docs/PLAN-LEDGER.md` (`.\products\doe\Get-QaPlanStates.ps1`)
   - IST: `products/ist/Docs/STATE-OF-WORK.md`
   - LogRocket: `products/logrocket/STATE-OF-WORK.md`
2. If any sign-in is needed, stop and ask Swapnil. Never type passwords or codes.
3. Follow the matching skill under `.cursor/skills/`:
   - `doe-qa`, `doe-release`, `doe-prod-checkout`
   - `ist-qa`, `ist-release`
   - `logrocket-qa`
4. End every story with a dual HTML + Word `.docx` report via `templates/QaReport.ps1` (`templates/REPORT-STANDARD.md`) and run `.\templates\Build-StoriesHome.ps1` to refresh `stories-home.html` and `hub-data/stories-catalog.json`.

Hard rules: QA only (never open PRO), never update TFS, never write passwords/tokens/OTPs/real SSNs into files.
