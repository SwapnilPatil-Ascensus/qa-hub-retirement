# IST runbook

Folder inside QA Hub: `C:\Development\workspace\qa-hub\products\ist`. QA only. Never Submit on Review unless told. Never update TFS. No tokens in files.

## Start

1. Corporate network on. .NET 8 SDK installed.
2. From QA Hub, click **Start IST Studio**, or run:

```powershell
cd C:\Development\workspace\qa-hub\products\ist
.\Start-IstStudio.ps1
```

3. Open http://localhost:5088. Wait for **QA API reachable**.

## Make a QA link

- In QA Hub: **IST Hub -> Review combos** (`Make QA link` — transient link, never saved to disk).
- Fast script: `products\ist\scripts\New-ScenarioLinks.ps1 -List`, then `-Keys M1,M2 -ShowLinks`.
- Studio: pick a command center row on port 5088, click **Create QA link**.

## Run a story (every time)

Follow `products\ist\Docs\STORY-WORKFLOW.md`:

1. `.\products\ist\scripts\New-Release.ps1 -Year 2026 -Sprint <n> -StoryIds <id>` makes the story folder under `products\ist\releases\<year>\sprint-<n>\stories\`.
2. Pick scenarios, make links, fill `00-links-and-criteria.md`.
3. Check Figma (`products\ist\Docs\FIGMA-SOURCE-OF-TRUTH.md` + local gallery in QA Hub).
4. Walk in QA. Stop before Submit. Save full-page screenshots and the Download a copy PDF.
5. Run regression checklist (`products\ist\Docs\REGRESSION-SCREENS.md`).
6. Build HTML + Word report using `templates\QaReport.ps1` (`templates\REPORT-STANDARD.md`) and refresh `.\templates\Build-StoriesHome.ps1`.
7. Draft ADO HTML comment in the story folder. Swapnil pastes it.
