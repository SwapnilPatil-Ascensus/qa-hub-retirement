# IST Studio architecture

Local site. `net10.0` ASP.NET Core, static files plus a few endpoints. It is a QA client. It is not a second onboarding API and it does not store lineup edits.

## Process

`Start-IstStudio.ps1` runs:

```powershell
dotnet run --project .\IstStudio\IstStudio.csproj --urls http://localhost:5088
```

`appsettings.json` binds the same URL. `Program.cs` reads the onboarding base URL and throws at startup unless the host is `internal-api-qa.ascensus.com`. Leave that guard in place.

## Endpoints

| Method | Path | What it does |
| --- | --- | --- |
| GET | `/` | `wwwroot/index.html` |
| GET | `/api/health` | Calls the QA API and reports reachable or not |
| GET | `/api/combinations` | Returns `App_Data/command-center.json` (314 rows) |
| GET | `/api/links` | Recent creates from `App_Data/runs.json`, capped at 100 |
| POST | `/api/links` | Builds the payload, POST investments, GET by id, appends the run |
| GET | `/api/investments/{id}` | Proxies the QA GET |
| GET | `/api/investments/{id}/favorites` | Proxies favorites |
| GET | `/api/investments/{id}/funds` | Proxies quicksearch. `search` is limited to 40 characters |

`POST /api/links` body: `CombinationId`, `InstallationType`, `PlanType`, `ManagedAccountProvider`, `BusinessName`, `AdvisorFirstName`, `AdvisorLastName`, `AdvisorEmailAddress`. Null plan type or managed account means "use the row". For row 23 those defaults are `401(k)` and `None`.

The proposal id is `DateTime.Now` formatted `yyMMddHHmmss`. If that id was just used, the studio changes it so two clicks in the same second do not collide. The id is appended to the business name.

## Pages in the browser

`wwwroot/studio.js` loads `catalog.json`, `/api/combinations`, `/api/links`, and `/api/health`.

| Nav | What it shows |
| --- | --- |
| Create a link | The form and the returned portal link |
| Screens and flow | From `catalog.json` |
| Command center | The indexed rows and flags |
| Test plan | The manual cases in `catalog.json` |
| Story desk | A note shaped like `templates/story-note.md` |
| API and rules | The calls and the do-not list |

The first response can look empty for a few seconds. `index.html` shows a loading line until `studio.js` paints.

## Data files

| File | Safe to commit | Notes |
| --- | --- | --- |
| `App_Data/command-center.json` | Yes | Rebuild with `tools/ExtractCc` when the workbook changes |
| `App_Data/runs.json` | No | Portal tokens |
| `wwwroot/catalog.json` | Yes | Screens, flags, cases TC-IST-001 and on. Update it when a walk confirms or kills a case |

`tools/ExtractCc` reads the xlsx sheet XML and shared strings. It is not Excel interop. Columns past 29 are out of scope for the index.

## What studio will not do

- Talk to DEV, UAT, or PRO.
- Write lineup, favorites, or target-date choices. That is the Unqork walk.
- Call write-to-ark, Cliff, disable, or reset.
- Update TFS.
- Treat the options endpoint as the list of legal product mixes.

## Change carefully

If you add a create field, send it only when the command center row has a value, except the known row-23 defaults for plan type and managed account. If the GET `commandCenterCode` differs from the row, surface that. Do not hide it.

If you add a case to `catalog.json`, mark it unverified until a walk has an actual result.
