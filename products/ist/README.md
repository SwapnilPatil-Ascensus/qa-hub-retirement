# IST Studio

Local QA tool for the Investment Selection Tool. It creates an investment on the QA onboarding API and hands back the portal link. It also holds the screen map, the Command Center shapes, and the test plan.

QA only. `internal-api-qa.ascensus.com`. It will not start against another host.

## Run

```powershell
.\Start-IstStudio.ps1
```

Open http://localhost:5088

You need the corporate network. On 2026-11-13 the QA API answered with no Authorization header. If that becomes 401 or 403, stop. There is no login form on this page, and the studio does not read browser cookies.

## What a click does

1. Builds the JSON from the Command Center row you picked, plus a new numeric `salesProposalId` and a business name that contains that id.
2. `POST /onboarding/api/investments`
3. `GET /onboarding/api/investments/{id}`
4. Shows `data.portalLink`. That link opens IST. No advisor password. The token is the session.

The known-good row is command center **23**: Ascensus, Advisor Sold, Fee Based, fiduciary None. The sheet leaves plan type and managed account blank on that row. The payload that already matched code 23 sends plan type `401(k)` and managed account `None`. The form does that unless you change it.

Advisor defaults:

- Swapnil Patil
- swapnil.patil@ascensus.com

## Do not

- Click **Submit** on **Review the plan** unless the story says the investment is finished. Submit closes it. Walking the screens already auto-saves.
- Reuse a link for a first-open defect. The first open is spent once you click through.
- Update a TFS work item from here. Draft the note on Story desk and hand it over.
- Treat `/investments/commandcenter/options` as the list of legal combinations. Those are legal values. The combination is a row in `Docs/Command Center - IST.xlsx`.

## Use this folder

Open `C:\Development\workspace\ISTAppAutomation` as the Cursor workspace. `AGENTS.md` and `.cursor/rules/` already carry the QA rules and what has been verified. Full steps: `Docs/HOW-TO-USE-THIS-REPO.md`.

```powershell
.\Start-IstStudio.ps1
.\scripts\Get-MyIstStories.ps1 -All
.\scripts\New-Release.ps1 -Year 2026 -Sprint 110 -StoryIds 888043,890089
```

Then in Cursor: "Work story 888043 in sprint 110." You paste anything that goes into TFS. The scripts only read.

## Layout

| Path | What it is |
| --- | --- |
| `IstStudio/` | The local web app |
| `IstStudio/App_Data/command-center.json` | 314 rows indexed from the workbook |
| `IstStudio/wwwroot/catalog.json` | Screens, flags, manual cases |
| `Docs/HOW-TO-USE-THIS-REPO.md` | How to run the studio, test by hand, and start a release |
| `Docs/STATE-OF-WORK.md` | What is verified, and what is not |
| `Docs/MANUAL-TEST-PLAYBOOK.md` | Click-by-click IST in QA |
| `Docs/WORKFLOWS.md` | Studio flow and IST flow |
| `Docs/TROUBLESHOOTING.md` | What breaks and what to do |
| `Docs/IST-QA-REPORT.md` | What IST is, how data moves, what we verified |
| `Docs/MASTER-TEST-PLAN.md` | Standing master test plan |
| `releases/` | One folder per sprint release. `README.md` there is the release record |
| `scripts/` | Read-only TFS pulls and the release scaffolder |
| `templates/` | Story note and the release document templates |
| `Docs/` | Source workbooks, walks, and the QA OpenAPI snapshot |
| `tools/ExtractCc/` | Rebuilds the command center index |
| `.cursor/skills/` | How the agent takes an IST story and builds a release |

Links created on this machine are stored in `IstStudio/App_Data/runs.json`. That file is gitignored. It contains portal tokens.

## Refresh the command center index

```powershell
dotnet run --project .\tools\ExtractCc\ExtractCc.csproj -c Release -- .
```

Run that when `Docs/Command Center - IST.xlsx` changes. This is an index, not their Excel-to-JSON generator. That generator stays theirs until we replace it on purpose.
