---
name: ist-qa
description: >-
  Handles Ascensus Investment Selection Tool (IST) work in QA inside QA Hub
  (products/ist/): portal links, IST Studio, Command Center (314 rows), Review
  Combos (65 shapes), fund lineup, favorites, target date series, and story notes.
  QA only. Never Submit unless told. Never update TFS.
---

# IST QA (QA Hub)

Folder: `C:\Development\workspace\qa-hub\products\ist`.  
Read `products/ist/Docs/STATE-OF-WORK.md`, `products/ist/Docs/IST-QA-REPORT.md`, and `products/ist/Docs/MASTER-TEST-PLAN.md` before acting.

## Start IST Studio or Make Links
- From QA Hub: **IST Hub -> Review combos -> Make QA link** (never stores link on disk), OR click **Start IST Studio** (`.\products\ist\Start-IstStudio.ps1` -> `http://localhost:5088`).
- Scenario script: `.\products\ist\scripts\New-ScenarioLinks.ps1 -List` then `-Keys M1,M2 -ShowLinks`.
- Host guard: `internal-api-qa.ascensus.com` only. Leave the guard intact.

## Critical IST Rules
- Never open two IST tabs in the same browser session (cache collision -> Incognito/separate window).
- Never edit the shared network Command Center Excel file.
- Stop before clicking **Submit** on Review unless explicitly asked (Save and continue already persists).
- Trust `GET` `commandCenterCode` and experience flags before reporting a missing screen as a bug (`Fixed`, `PickOne`, `NotAllowed`, `NotApplicable`).
- First open vs second open differs (e.g., Story 888041). Note which open a result came from.
- Never commit or store portal tokens (`runs.json`, raw address-bar screenshots).
