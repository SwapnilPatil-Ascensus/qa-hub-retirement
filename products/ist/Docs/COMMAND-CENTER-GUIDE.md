# Command center guide (how to use it to pick and create test links)

Source of truth for the rows: `Docs\Command Center - IST.xlsx`. The studio and scripts read the parsed copy `IstStudio\App_Data\command-center.json` (314 rows). If the workbook changes, ask the agent to rebuild the command center index.

## What a row is

A command center row is a rule set. The API takes the product details you send and matches one or more rows. The row decides which IST screens appear and how.

The fields you send (the payload) and the row fields they match on:

| Payload field | Row column | Notes |
| --- | --- | --- |
| `productName` | productName | Ascensus, ML, Vanguard, Cetera Retire, Goldman, ... |
| `channel` | channel | Advisor Sold, Direct Sold, Institutional, Pooled Plan |
| `advisorCompensationModel` | advisorCompensationModel | Fee Based, Level Compensation (Level also needs a BPS value) |
| `fiduciaryServiceType` | fiduciaryServiceType | None, 3(21), 3(38) |
| `fiduciaryServiceProvider` | fiduciaryServiceProvider | Merrill Lynch, Mesirow, Cetera, Focus Partners, ... |
| `managedAccountProvider` | managedAccountProvider | None, NGC, Newport Managed Accounts, Goldman Sachs Managed Advice |
| `planType` | planType | 401(k), 403(b) ERISA, 403(b) Non-ERISA, Cash Balance |
| `installationType` | (flag) | Startup or Transfer. Some rows differ by this. |
| `estimatedAssets` | (flag) | A number. Some rows differ by asset band. |

A payload can match several rows. The GET response shows `matchedCommandCenterCodes`. `commandCenterCode` is set once later answers pick one row. If the code is not the row you wanted, say so.

## Columns that decide what the user sees

| Column | Values | Effect |
| --- | --- | --- |
| `fundListExperience` | Fixed, PickOne, Custom | Fund lineup screen: fixed list, pick from a list, or build your own |
| `modelExperience` | NotAllowed (174), Fixed (37), Custom (99), PickOne (4) | Models question and the model screens |
| `modelDefaultType` | blank, Single model as default, Vary default model based on age | Plan Default screen when models are used |
| `planDefaultExperience` | Fixed, Custom | Plan Default screen |
| `planElectionExperienceFFR` / `AFCA` | Custom, NotApplicable, ... | Forfeiture and AFCA election |
| `satelliteFundExperience` | Yes, No | Satellite funds |
| `mappingAllowed` | Yes, No | Fund mapping on Transfer |
| `managedAccountAllowedDefault` | Yes, No | Managed account as plan default |
| `skipModelsCustomML` (flag, CC 160) | yes | Story 893804: models skipped for a Startup at any size and for a Takeover under 1,000,000. Exactly 1,000,000 shows models. |

`modelExperience` meaning:

- **NotAllowed**: no models question, no Model Portfolios card on Review.
- **Custom**: Yes/No question, then the **Create model portfolios** grid. Review shows one table per model. This is where headers, resizers and the PDF matter (stories 890148, 891374).
- **Fixed**: predefined models. No grid to build. Check how Review shows them.
- **PickOne**: the user picks one predefined model.

CC 23 (Ascensus, no fiduciary) is the baseline: models question shown, first step is "Start with a blank fund list", seven model columns (Conservative, Growth & Income, Moderately-Conservative, Moderate, Moderately-Aggressive, Growth, Aggressive).

Full list of rows that have models: `releases\2026\sprint-111\stories\891374-ist-css-confirm-review-table-headers\model-command-center-rows.txt`. Rebuild it any time with `Get-ModelCommandCenterRows.ps1` in that folder.

## Pick the row for a story

1. Say what the story touches: fund lineup, models, plan default, plan election, Review, Download a copy, Transfer details.
2. Filter the 314 rows by that column. In PowerShell:

```powershell
$cc = (Get-Content IstStudio\App_Data\command-center.json -Raw | ConvertFrom-Json)
$rows = @($cc.rows); if (-not $rows) { $rows = @($cc) }
$rows | Where-Object { $_.modelExperience -eq 'Custom' } | Select-Object id,productName,fiduciaryServiceType,fiduciaryServiceProvider,fundListExperience,planDefaultExperience
```

3. Choose at least one positive row and one row that does not have the feature (negative).
4. Check the Startup and Transfer variants if the story mentions them.
5. Write the pick and the reason in `00-links-and-criteria.md`.

## Ways to make a link

1. **Saved scenarios (fastest).** `scripts\New-ScenarioLinks.ps1 -Keys M1 -ShowLinks`. See `Docs\SCENARIO-LIBRARY.md`.
2. **Studio.** `.\Start-IstStudio.ps1`, open http://localhost:5088, pick the row, click **Create QA link**. It makes the proposal id and calls the API.
3. **Swagger.** Open the QA Swagger page below. `POST /investments` with a payload, then `GET /investments/{id}` and read `data.portalLink`.
4. **Direct API from PowerShell.** `POST https://internal-api-qa.ascensus.com/onboarding/api/investments`, then `GET .../investments/{id}`. No Authorization header is needed from the Ascensus network.

Required payload fields: `businessName`, `salesProposalId` (unique 12 digits, `yyMMddHHmmss`), `productName`, `planType`, `installationType`, `estimatedAssets`, `channel`, `advisorCompensationModel`, `fiduciaryServiceType`, `fiduciaryServiceProvider`, `managedAccountProvider`, advisor first name, last name, email. A Transfer needs `planType "401(k)"` or Non-Liquid Assets returns 500 "No Gateway Result Found".

## Links

| What | Link |
| --- | --- |
| QA Swagger | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| QA API base | https://internal-api-qa.ascensus.com/onboarding/api/ |
| QA OpenAPI copy in this repo | `Docs\onboarding-api-qa.openapi.json` |
| QA IST app host | https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus |
| QA portal link shape | https://secure-qa.ascensus.com/onboarding/portal/investments?token=... (the token is the session) |
| Prod Swagger or API host | Not known. Ask Aashay Bhargava, Himanshu Mishra or Erik Youdal. Not guessed. Do not open Prod from here. |
| IST Figma | https://www.figma.com/design/zm6zJ9ziHuHbXoF7hhnNx2/IST---FROM-SPARK |
| Figma Onboarding project (Unqork UI files) | https://www.figma.com/files/1161966669115309139/project/224698536 |
| Team White onboarding references | https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Onboarding-Project-Access-and-Application-Testing-References-380127076.aspx |
| LogRocket project | zid8eq/smallbusinessonboarding-qa (search sessions by the business name) |

## Where the information from the model-table test is kept

- Scenario payloads: `Docs\scenarios\payloads\` (M1 to M8, S1 to S5, B1, C23).
- Scenario table: `Docs\SCENARIO-LIBRARY.md`.
- Test steps, criteria and findings for the model tables: `releases\2026\sprint-111\stories\891374-ist-css-confirm-review-table-headers\`.
