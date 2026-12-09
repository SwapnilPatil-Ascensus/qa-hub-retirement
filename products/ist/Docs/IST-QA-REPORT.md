# IST — what it is, and how a QA link is made

Date: 2026-11-13. Environment: QA only. This is the working picture after reading the onboarding OpenAPI, the Command Center workbook, the fund-lineup template, a live create/get, and a fund lookup. The screen names for the Custom path come from the team's 2026-11-11 QA notes (`retirement/team-ravens/02-doe-product/08-ist-workflow.md`). The 2026-11-13 walk (`docs/walks/`) confirmed the first six steps live and recorded the route names.

## Why this application exists

A retirement sale is not finished when someone picks a product. The plan still needs an investment lineup: which funds are offered, whether model portfolios are included, what a participant gets if they never elect, and which fund backs the forfeiture account and the administrative fee credit account (AFCA).

That job is the Investment Selection Tool (IST). An advisor opens a portal link and walks it. There is no separate advisor password. The token is the session.

IST is not the sponsor onboarding flow (the Unqork DOE application where a sponsor signs a plan). It is the investment-selection step that sits beside that world. Same company, same QA onboarding API, different screens.

The shortcut the team uses, the one Asher’s payload is for, skips the sales system and creates the investment directly:

```mermaid
flowchart LR
  row["Command Center row"] --> json["Create JSON"]
  json --> post["POST /investments"]
  post --> id["investmentId"]
  id --> get["GET /investments/id"]
  get --> link["portalLink token"]
  link --> portal["secure-qa portal"]
  portal --> unqork["Unqork IST on retsupport-qax"]
  unqork --> save["Save and continue writes the data blob"]
  save --> review["Review the plan"]
  review --> stop["Stop. Submit finishes it."]
```

IST Studio is that shortcut with a screen, a unique proposal id, and the row index so we stop guessing combinations.

## The two systems

| Piece | What it is |
| --- | --- |
| Onboarding API | `https://internal-api-qa.ascensus.com/onboarding/api`. .NET service behind Istio (`onboarding-api-service`). Swagger title `Onboarding.Api`. |
| Portal | `https://secure-qa.ascensus.com/onboarding/portal/investments?token=…` |
| IST UI | Unqork application. The token redirects to `retsupport-qax.unqork.io`. Style `ist-ascensus`. The advisor role is on the URL. |
| Command Center workbook | `Docs/Command Center - IST.xlsx`. The matrix of products, channels, fiduciary setups, and the IST experience flags. |
| Fund template | `Docs/Fund lineup template.xlsx`. One column, `Ticker`. Instructions say a CUSIP is allowed when there is no ticker, and that tickers are checked against the eligible list after upload. |

Unqork is the company that hosts the screen builder. “Uncork” in conversation is Unqork. Designer (`/app/designer`) is where modules are edited. That is a different login from the advisor portal. Testing IST does not require Designer. I do not have a grant path for Designer, and a portal token is not Designer access. If a story needs a module change, that is a developer with Designer, not a QA click-through.

From this machine on 2026-11-13, POST and GET succeeded with no Authorization header. Swagger in the browser is the same API. If a later call returns 401 or 403, stop and ask. Do not scrape cookies to keep going.

## What the create call stores

The working payload shape:

```json
{
  "businessName": "Swapnil Review Models <proposalId>",
  "salesProposalId": "<unique digits>",
  "productName": "Ascensus",
  "planType": "401(k)",
  "installationType": "Startup",
  "channel": "Advisor Sold",
  "advisorCompensationModel": "Fee Based",
  "fiduciaryServiceType": "None",
  "fiduciaryServiceProvider": null,
  "managedAccountProvider": "None",
  "managedAccountType": null,
  "fundListCrm": null,
  "levelCompensationBPS": null,
  "custodialStructure": null,
  "advisorFirstName": "Swapnil",
  "advisorLastName": "Patil",
  "advisorEmailAddress": "swapnil.patil@ascensus.com"
}
```

`salesProposalId` is a string of digits on the request and a number on the GET. Studio uses 12 digits from the local time (`yyMMddHHmmss`). That fits in a JSON number without rounding. It exists so a run can be found later. I have not been told a maximum length. If QA starts rejecting the length, shorten it. Do not guess a new format until that happens.

`installationType` is Startup or Transfer. It is not a column on the Command Center sheet. The studio still sends it.

POST returns:

```json
{
  "investmentId": "<guid>",
  "istStatus": "In Progress",
  "businessName": "...",
  "salesProposalId": "..."
}
```

GET returns `investmentId`, `completeInvestmentStatus` (`NotStarted` before anyone finishes), `salesProposalId`, and `data`. The portal link is `data.portalLink`. The OpenAPI schema does not list `portalLink` on the top-level response. It is in the data blob. Trust the live GET.

On the Ascensus fee-based sample, GET also stamped:

| Field | Value |
| --- | --- |
| commandCenterCode | 23 |
| fundListName | Ascensus Fee Based |
| eligibleFundListPath | Ascensus Fee-Based.xls |
| fundListExperience | Custom |
| modelExperience | Custom |
| planDefaultExperience | Custom |
| planElectionExperienceFFR | Custom |
| planElectionExperienceAFCA | Custom |
| satelliteFundExperience | No |
| mappingAllowed | Yes |
| managedAccountAllowedDefault | Yes |
| funds on the eligible list | 10,559 (`GET .../funds/page`) |
| favorites for this advisor on this code | `invt12` (240, 10 funds), `invt123` (239, 5 funds), `QA110-A12` (254, 12 funds) |

`invtOpt12` from story 888041 was on a different investment. Do not assume that name exists on code 23. Load favorites for the link you just created.

Row 23 in the workbook leaves plan type and managed account blank. The payload above still sends `401(k)` and `None`, and QA matched code 23. Blank on the sheet is not the same as “omit the field” for that row. Other rows that actually fill plan type should send what the row says.

## How a row becomes a different IST

The Command Center sheet is the product. 314 data rows were indexed into `IstStudio/App_Data/command-center.json`. Sales columns on the row are the create fields. Experience columns are what the advisor is allowed to do. The API matches the payload to a row and writes those flags onto the investment. Studio shows the flags from the GET, not from our hope. If the returned `commandCenterCode` is not the row you picked, the payload did not land there. Say so.

| Flag | Values in the sheet | What the advisor gets |
| --- | --- | --- |
| fundListExperience | Custom, PickOne, Fixed | Build a lineup, choose a list, or accept a lineup already decided |
| modelExperience | Custom, PickOne, Fixed, NotAllowed | Build models, take a set, or no models |
| planDefaultExperience | Custom, Fixed | Choose the participant default, or take `planDefaultType` / `planDefaultElection` from the row |
| planElectionExperienceFFR | Custom, Fixed, NotApplicable | Forfeiture account is chosen, fixed, or absent |
| planElectionExperienceAFCA | Custom, Fixed, NotApplicable | AFCA is chosen, fixed, or absent |
| satelliteFundExperience | Yes, No | Satellite funds are in play or they are not |
| mappingAllowed | Yes, No | Dynamics CRM fund-mapping lookup is in play or it is not |

The workbook headers say the fixed election columns apply when `planDefaultExperience` is Fixed, and the forfeiture / AFCA columns apply when those experiences are Fixed. A RetireRight row, for example, is PickOne funds, NotAllowed models, Fixed target-date default with an election ticker. Testing that row with the Ascensus “build a blank lineup” steps is the wrong test. It will look “broken” because you used the wrong shape.

`/investments/commandcenter/options` returns every legal value (105 products, 6 plan types, and so on) plus a visibility map that currently shows every field. It does not return legal combinations. Picking “Ascensus” plus a random fiduciary provider is how you get a 400. Use a row.

Some rows are split by an asset band stored as text (`$5,000,000 or more`, `< $5,000,000`). The create schema types `estimatedAssets` as a number. Studio does not invent a number for that label. Those rows are not ready until we know what QA expects. Level compensation does map cleanly: the sheet says `25 bps` and the options list says `25 bps`.

Other sheets in the workbook, not loaded into the studio:

- `modelSets` — model name, rebalance frequency, ticker, percentage
- `modelsAgeBased` — age bands for a model default
- `satelliteFunds` — tickers when satellite experience is Yes
- `Checklist_Procedures` — notes on when a column is filled

Their Excel-to-JSON generator is a later replacement. The index is enough to pick a real row and to know which screens should appear.

## Screens on the Custom path

This is command center 23: all three main experiences are Custom, both accounts are Custom, satellite is No.

| # | Screen | What you do |
| --- | --- | --- |
| 1 | Let's get started! | Let's do it |
| 2 | How would you like to set up your fund lineup and default funds? | Blank fund list, or a saved favorite |
| 3 | How would you like to use this saved favorite? | Only after a favorite. First paint shows the first 10 funds. Edit, or use with no changes. |
| 4 | Build a fund lineup | Search, browse, upload, or remove a fund in the Action column |
| 5 | Do you want to include model portfolios in this plan? | Yes or No |
| 6 | Select the investment default for participants who don't make elections | Target date series, or one fund |
| 7 | Create target date series | Basis (birth year or retirement year), first end year, increment, one fund per band, no-date-of-birth default |
| 8 | Select the designated investment for the following account(s) | Forfeiture and AFCA |
| 9 | Review the plan | Four areas, download, Submit |

Save and continue moves forward. Back goes back. The same link resumes. That also means the first open is gone once you have clicked through. Story 888041 only fails on the first open of a new link: a fund removed from the lineup can still sit in a target-date band, with no error, and Save and continue is allowed. The second open shows “A fund that was previously selected is no longer available. Please make a different selection.” and blocks save. The no-date-of-birth dropdown updates even on the first open. Do not Submit while reproducing that.

## Saved favorites

A favorite belongs to the advisor email and the command center. It is not tied to one investment. The setup screen lists the names. `GET /investments/{id}/favorites` returns id, name, and containsDeletedFunds. The funds are on `GET /investments/{id}/favorites/{favoriteId}` (`detail.tickers`). A `.../full` call also exists.

On code 23 for this advisor, as of 2026-11-13:

| Name | Id | Funds |
| --- | --- | --- |
| invt12 | 240 | 10 LifePath Index tickers. Do not replace this favorite. |
| invt123 | 239 | 5 funds |
| QA110-A12 | 254 | 12 funds. Created while testing story 888043. |

On **How would you like to use this saved favorite?** (`istusefavoriteapplication`):

- The Fund Lineup page size is 10.
- When a second page exists, the first paint shows the first 10 funds and the label `1 - 10 of N`, before a radio is selected and before a pager click. The next page is `11 - N of N`.
- The radios are "I'd like to make edits" and "Use this favorite with no changes". Selecting "I'd like to make edits" does not change how many funds are listed.
- When the favorite fits on one page, every fund is listed and the arrow row is not painted. The range text is still in the page.
- The lineup builder has its own Funds per page control (10, 25, 50). That control is not this pager.

The save step is after forfeiture and AFCA (`istreplacefavorite`), and before Review. If the walk started from a favorite, the first question asks whether to update that favorite. Yes replaces it under the same name. No leaves it, and a second question can save a new name. The lineup itself requires at least 3 funds. The name is not typed on the favorite summary page.

The walk that established this is `Docs/walks/2026-11-13-888043-favorite-page.md`.

## Funds

Lookup for an investment:

- `GET /investments/{id}/funds/page` — paged eligible funds. Code 23 has 10,559.
- `GET /investments/{id}/funds/quicksearch?search=&isTicker=true` — ticker or, with `isTicker=false`, name.
- `POST /investments/{id}/funds/lookup` — a list of tickers.

`VFIAX` resolves to Vanguard 500 Index Adm on code 23. The template’s sample tickers (LIYIX, LIWIX, LIZIX, LIVIX) are examples in the spreadsheet, not a promise that every product allows them. A nonsense ticker must not land on the lineup.

A fund object from the page call carries id, ticker, fund name, family, share class, Morningstar category and rating, security type, minimum, comment, participation agreement, returns, expense, 12b-1, satellite flag, and status. That is the object the lineup screens are choosing from. It is not a database extract. The API text says the rows come from `investments.Funds` scoped by the investment’s command center code.

## Tables I can name, and tables I will not invent

Named by the API’s own descriptions:

- `investments.CommandCenter` — active rows behind the options and the match
- `investments.CommandCenterUpdates` — import executions, paged by `GET /investments/commandcenter/updates`
- `investments.Funds` — the fund catalog for a command center code
- The investment read model and its data blob — what GET returns inside `data`, including tickers, models, age-based defaults, and the portal link

I do not have database access. I will not list columns I have not seen.

Endpoints that exist and that studio does not call, because they finish or export work:

- `POST /investments/{id}/data/save` — not seen in the 2026-11-13 walk. The advisor UI went through Unqork's `/fbu/uapi/workflow/.../next` and `/fbu/uapi/modules/.../execute` instead. Confirm with a developer before using `data/save` in automation.
- `PUT /investments/{id}/fundlist` — pick-one fund list
- `POST .../writefundstoark` and `.../senddocumentstocliff` — downstream. Leave them alone.
- `POST .../disable` and `.../reset` — only if a story asks

## What “done” is not

Opening the link and clicking until something looks familiar is not a test. A test names the command center id, says whether the open was the first, and compares the screen to the flags. Submit is a separate case. Default is to stop on Review.

The SharePoint recording Russ used is linked from the request. It is a meeting video, not a spec. The spec we can re-run is the API plus the portal. I did not treat the video as a second source of truth when the live QA record already answered the question.

## Network walk

Walk record: `docs/walks/2026-11-13-cd52e18c-walk.md`. It covers the screens up to Create target date series on investment `cd52e18c` (code 23), the Unqork calls behind each Save and continue, and the DOM page map. Raw capture is gitignored. The rest of the screens (band rows, forfeiture, AFCA, review) are not yet walked.
