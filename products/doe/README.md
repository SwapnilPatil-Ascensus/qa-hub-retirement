# DOE QA

This is the Digital Onboarding Experience project. Group 1, Group 2, and Group 2.2 run from here. QA only. Do not open a PRO link.

The knowledge base at `C:\Development\workspace\qa-automation-kb\qa-automation-kb` is the map. Story dumps, screenshots, and emails for a DOE story go in this folder, not in the knowledge base.

## Run an application

```powershell
cd C:\Development\workspace\doe-qa-automation
.\Open-QaApp.ps1 -Group 1 -App AscensusBF
.\Open-QaApp.ps1 -Group 1 -App Ameriprise
.\Open-QaApp.ps1 -Group 2 -App BamlIk
.\Open-QaApp.ps1 -Group 2.2 -App SalesPortal
.\Open-QaApp.ps1 -List
```

The script opens the QA URL in the browser. It does not store a password. LogRocket is a separate step, after a session exists: `C:\Development\workspace\logPocket_Automation`.

## Where a story goes

```
releases/2026/sprint-110/stories/<story-id>-<slug>/
  README.md          the record for that story
  story-<id>.md
  task-<id>.md
  test-plan.md
  test-cases.md
  observations.md
  source/<id>/       raw TFS pull
  evidence/          screenshots and mail. No passwords.
```

One folder per story. Tasks for that story live inside it.

## What is already here

| Path | What it is |
| --- | --- |
| [qa-links.md](qa-links.md) | QA URLs for Group 1, Group 2, and Group 2.2 |
| [design/](design/README.md) | The framework design, standards, and manual cases. Design only. No runner has been built from it yet. |
| [releases/2026/sprint-110/stories/867081-sponsor-complete-email/](releases/2026/sprint-110/stories/867081-sponsor-complete-email/README.md) | The Sponsor Complete email review (task 889305), moved out of the knowledge base |

Open this folder in Cursor when the story is a DOE story. `AGENTS.md` tells the agent to write the release here.
