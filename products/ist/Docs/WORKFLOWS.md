# Workflows

Two applications. IST Studio is ours, on this machine. IST is the Unqork advisor app in QA. Studio only creates and reads the investment. The advisor walk happens in the browser, and Unqork saves it.

## Studio: one click to a portal link

```mermaid
flowchart TD
  open["Open http://localhost:5088"] --> row["Pick a command center row. Default 23"]
  row --> click["Create QA link"]
  click --> id["New salesProposalId yyMMddHHmmss"]
  id --> name["Append that id to the business name"]
  name --> post["POST /onboarding/api/investments"]
  post --> get["GET /onboarding/api/investments/id"]
  get --> check{"Returned commandCenterCode equals the row?"}
  check -->|yes| link["Show data.portalLink and the flags"]
  check -->|no| warn["Show the link and warn. The payload did not land on that row"]
  link --> file["Append the run to App_Data/runs.json"]
  warn --> file
```

What the click sends for row 23: product Ascensus, plan type `401(k)`, installation Startup, channel Advisor Sold, compensation Fee Based, fiduciary None, managed account None, advisor Swapnil Patil. Installation type is not a column on the sheet. The studio still sends it.

The form can override plan type, managed account, business name, and advisor. It cannot invent an `estimatedAssets` number for an asset-band row. Those rows stay blocked until we know the number QA expects.

Reads the studio will do, and only when you ask: `GET /investments/{id}`, `/favorites`, `/funds/quicksearch`. It does not save lineup data. It does not call write-to-ark, Cliff, disable, or reset.

## IST: advisor walk on a Custom row

This is command center 23. All of the main experiences are Custom. A Fixed, PickOne, NotAllowed, or NotApplicable flag removes or locks a screen. Do not walk those rows with these steps and then call the difference a defect.

```mermaid
flowchart TD
  portal["secure-qa portal?token="] --> unqork["retsupport-qax Unqork IST"]
  unqork --> land["Let's get started — Let's do it"]
  land --> setup["Blank fund list, or a saved favorite"]
  setup --> fav{"Favorite chosen?"}
  fav -->|yes| use["Use as-is, or make edits"]
  fav -->|no| lineup
  use --> lineup["Build a fund lineup. At least 3 funds"]
  lineup --> models["Model portfolios? Yes or No"]
  models --> def["Plan default: target date series, or one fund"]
  def -->|target date| td["Create target date series"]
  def -->|one fund| acct
  td --> acct["Forfeiture and AFCA"]
  acct --> review["Review the plan"]
  review --> stop["Stop. Submit finishes the investment"]
```

Route steps seen on the 2026-11-13 walk: `landingpage`, `investmentlineupsetup`, `istfundlineupopenarc`, `istmodelportfolioscustom`, `istplandefaultcustomopenarc`, `targetdatecustom`. A hidden list in the page also names Use Favorite, Plan Election FFR, Save Favorite, Review, and Submission. Those last screens were not walked.

Each **Save and continue** posts to Unqork:

`POST /fbu/uapi/workflow/ist/step/{step}/submission/{id}/next`

Lookups and in-screen saves use:

`PUT /fbu/uapi/modules/{moduleId}/execute`

The onboarding `data/save` endpoint was not part of this walk. The same portal link resumes the saved step. That is also why the first open is spent as soon as you move forward.

## Story to release

```mermaid
flowchart LR
  say["You give story or task ids"] --> pull["Get-Story.ps1 reads TFS"]
  pull --> folder["year / sprint / stories / one folder"]
  folder --> analyse["Analysis, plan, positive and negative cases"]
  analyse --> run["Walk in QA. Record actual results"]
  run --> report["Observations and the HTML comment"]
  report --> you["You copy the comment and move the work item"]
```

The last arrow is yours. The agent stops at the file.

## Data, in one pass

| Step | Who writes | What you can see afterwards |
| --- | --- | --- |
| Create link | Onboarding API | investmentId, commandCenterCode, flags, portalLink |
| Save and continue | Unqork workflow | The same link reopens on the saved step |
| GET investment | Onboarding API | `data` blob: lineup, defaults, flags, portal link |
| Submit on Review | IST, only if the story says finish | Investment is no longer in progress. Do not do this by habit |
