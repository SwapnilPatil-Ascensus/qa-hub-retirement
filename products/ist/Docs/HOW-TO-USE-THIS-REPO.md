# How to use this folder

Open `C:\Development\workspace\ISTAppAutomation` in Cursor. The agent reads `AGENTS.md`, `.cursor/rules/`, and `Docs/STATE-OF-WORK.md`. You do not need to re-explain IST.

QA only. The studio refuses any host other than `internal-api-qa.ascensus.com`. You paste every TFS update yourself. The scripts and the agent only read TFS.

## Get the studio running

You need the corporate network and the .NET SDK (this machine has the SDK that targets `net10.0`).

```powershell
cd C:\Development\workspace\ISTAppAutomation
.\Start-IstStudio.ps1
```

Open http://localhost:5088. The first paint can take a few seconds while it loads 314 command-center rows and checks the QA API. The pill should say **QA API reachable**.

One click on **Create QA link** does this:

1. Picks the command-center row (default **23**).
2. Makes a new 12-digit `salesProposalId` from the local time and appends it to the business name.
3. `POST /onboarding/api/investments`, then `GET /onboarding/api/investments/{id}`.
4. Shows `data.portalLink`. Open that when you are ready to spend the first session.

Advisor stays Swapnil Patil, `swapnil.patil@ascensus.com`, unless the story needs someone else. Row 23 sends plan type `401(k)` and managed account `None` even though those two cells are blank on the sheet. Leave them unless you are testing a different row.

## Test IST by hand

Follow `MANUAL-TEST-PLAYBOOK.md`. Short version: open the portal link, walk Save and continue, stop on **Review the plan**. Do not click Submit unless the story says the investment is finished. A link is no longer a clean first open after you click through it. Make a new link for every first-open case.

## Start a release from your assigned stories

Each story gets its own folder under the year and the sprint. That folder holds the story, the task, the plan, the cases, the evidence, the source, and the comment you paste. The story `README.md` is that record. How IST itself behaves is written in `Docs/IST-QA-REPORT.md`.

```powershell
# What is assigned to you. Read-only. About a minute.
.\scripts\Get-MyIstStories.ps1 -All

# Scaffold the story folder. Also read-only. About a minute per id.
.\scripts\New-Release.ps1 -Year 2026 -Sprint 110 -StoryIds 888043,890089
```

Then, in Cursor, with this folder open:

> Work story 888043 in sprint 110.

Or, without running the scripts yourself:

> Create the folder for story 888043 and its QA task 890089.

The agent pulls the work items, writes the analysis, builds the plan and cases, walks QA with the studio, and writes an HTML comment in the story folder. You open that file, click Copy comment, paste it, and move the work item. It does not post.

On 2026-11-13 the open items assigned to you were tasks, not stories. The IST-looking one was task **890089** (QA Testing) under story **888043** (IST Favorites, partial fund lineup on the saved-favorite page). The others sit under the LogRocket story 879035. Pass the ids you want. The title filter is a guess.

## What to say in Cursor

| You want | Say |
| --- | --- |
| A new QA link | Create a QA link from command center 23 |
| A walk of a screen | Walk investment \<id\> from the lineup through Review. Do not Submit |
| A story | Work story \<id\> in sprint \<n\> |
| One story | Create the folder for story \<id\> |
| A TFS note | Draft the ADO comment for \<id\>. I will paste it |
| The command center rebuilt | The workbook changed. Rebuild the command center index |

## Folder map

| Path | What it is |
| --- | --- |
| `IstStudio/` | Local web app on port 5088 |
| `scripts/Get-MyIstStories.ps1` | Lists work items assigned to you |
| `scripts/Get-Story.ps1` | Pulls one work item to disk |
| `scripts/New-Release.ps1` | Builds `releases/<year>/sprint-<n>/stories/<story>/` from the templates |
| `releases/<year>/sprint-<n>/stories/<story>/README.md` | The record for that story |
| `releases/<year>/sprint-<n>/stories/<story>/source/` | Raw TFS pull. Do not edit. Re-run the script |
| `templates/release/` | Blank documents the scaffolder copies |
| `templates/story-note.md` | Short note when you only need a comment, not a release |
| `Docs/` | Product, playbook, workflows, state of work, walks |
| `.cursor/rules/` and `.cursor/skills/` | What the agent must follow in this repo |

`IstStudio/App_Data/runs.json` holds portal tokens. It is gitignored. Do not paste a portal link into a file you commit. Record the investment id and the proposal id.

## Rebuild the command center index

When `Docs/Command Center - IST.xlsx` changes:

```powershell
dotnet run --project .\tools\ExtractCc\ExtractCc.csproj -c Release -- .
```

That refreshes `IstStudio/App_Data/command-center.json`. It is our index. It is not their Excel-to-JSON generator.

## Story workflow and reusable material (added 2026-11-20)

| You want | Open |
| --- | --- |
| The steps for any story | `Docs/STORY-WORKFLOW.md` |
| Command center rules, Swagger and payload fields | `Docs/COMMAND-CENTER-GUIDE.md` |
| Ready payloads and links in one command | `Docs/SCENARIO-LIBRARY.md`, `scripts/New-ScenarioLinks.ps1` |
| Figma local copy and how to refresh | `Docs/FIGMA-SOURCE-OF-TRUTH.md`, `Docs/figma/` |
| Screens to regression check | `Docs/REGRESSION-SCREENS.md` |
| Screenshots, full-page capture, PDF compare | `Docs/EVIDENCE-HOW-TO.md` |
| A tabbed HTML report for a story | `scripts/Build-StoryHtml.ps1 -StoryFolder <folder>` |
