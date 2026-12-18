# QA links — Team Ravens manual regression

QA only. **Never** open PRO (`retsupport.unqork.io` without `-qax`, `secure.ascensus.com` without `-qa`).

| Area | Link |
| --- | --- |
| SharePoint QA Home (published) | https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/00%20-%20Start%20Here/QA-Home.html |
| Partner matrix (repo) | [knowledge/team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md](../../../../knowledge/team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md) |
| Onboarding API Swagger QA | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| IST Studio (local) | http://localhost:5088 |
| QA Hub | http://localhost:5090/ |

## Group 1 landings (`retsupport-qax`, app `eapp-1737642567136`)

| Partner | URL |
| --- | --- |
| Victory | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk |
| Ameriprise | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk |
| Pershing | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk |
| J.P. Morgan | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk |
| Ascensus Balance Forward | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk |
| Ascensus Daily LC | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk |
| Ascensus Daily Fee Based | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk |
| State Farm | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk |
| Onboarding dashboard | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus (signed-in user; tabs Follow up / Individual(k)) |

## Group 2

| Path | URL |
| --- | --- |
| BAML IK | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik |
| BAML Group | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group |
| ShareBuilder simulator | https://retsupport-qax.unqork.io/app/partner-site |

## Group 2.2 Sales Portal

https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74

(Sign in with team test user — password not stored in repo.)

## IST advisor app (pattern)

After creating a QA investment (Swagger / dashboard), open Unqork **without** pasting `token=` into git:

`https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId={guid}&userRole=Advisor`