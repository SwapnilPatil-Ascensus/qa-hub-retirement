# DOE links: Group 1, Group 2, Group 2.2 in Dev, QA and Production

Built 2026-11-20 16:59 by `Build-DoeLinks.ps1` from the SharePoint page *DOE - Product Links* (Team White, last edited 2026-06-30, copy in the knowledge base). Rebuild the page if the source changes.

Rules

- **Dev** and **QA** are for testing. **Production (PRO)** is for the release checkout that Swapnil runs himself. The agent never opens a PRO link.
- No passwords here. The shared test logins on the SharePoint page are not copied. Ask Swapnil or the Team White page.
- `not in source` means the SharePoint page does not list it. It is not guessed. Ask Team White (Anitha Moturi) and add it.
- Data in Production follows `PROD-TEST-DATA-STANDARD.md`.

## At a glance

| Group | What it is | Dev | QA | Production |
| --- | --- | --- | --- | --- |
| **1** | Individual(k), eight partner and product landings, Unqork only | yes | yes | yes |
| **2** | ShareBuilder and BAML (Merrill Edge), through partner sites and the onboarding portal | not in source | yes | BAML only |
| **2.2** | Sales Portal, Ascensus staff create a plan and send the welcome email | yes (DEV2) | yes | yes |

Host per environment: Dev `retsupport-devx.unqork.io`, QA `retsupport-qax.unqork.io`, Production `retsupport.unqork.io`. Group 2.2 Dev is `retsupport-dev2x.unqork.io`.

## Group 1: Individual(k)

| Partner / product | DEV | QA | PRODUCTION (Swapnil only) |
| --- | --- | --- | --- |
| **Victory** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk) |
| **Ameriprise** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk) |
| **Pershing** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk) |
| **J.P. Morgan** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk) |
| **Ascensus (Balance Forward)** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk) |
| **Ascensus (Daily LC)** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk) |
| **Ascensus (Daily Fee Based)** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk) |
| **State Farm** | [open](https://retsupport-devx.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk) | [open](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk) | [open](https://retsupport.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk) |
| **Sales Flow** | [open](https://retsupport-devx.unqork.io/?preview=true&style=ascensus#/display/67dadee2e7eb910c4bfe3c27) | [open](https://retsupport-qax.unqork.io/?preview=true&style=ascensus#/display/67dadee2e7eb910c4bfe3c27) | [open](https://retsupport.unqork.io/?preview=true&style=ascensus#/display/67dadee2e7eb910c4bfe3c27) |
| **Dashboard** | [open](https://retsupport-devx.unqork.io/app/dashboard?style=ascensus#/display/67c088b3e3ea28649aee6d79) | [open](https://retsupport-qax.unqork.io/app/dashboard?style=ascensus#/display/67c088b3e3ea28649aee6d79) | [open](https://retsupport.unqork.io/app/dashboard?style=ascensus#/display/67c088b3e3ea28649aee6d79) |

Valuation: Ameriprise, Pershing, J.P. Morgan, and Ascensus Balance Forward are **Balance Forward**. Ascensus Daily LC, Daily Fee Based, Victory, and State Farm are **Daily**. Template B Welcome mail goes to every Group 1 plan.

## Group 2: ShareBuilder and BAML

| Item | DEV | QA | PRODUCTION (Swapnil only) |
| --- | --- | --- | --- |
| **ShareBuilder purchase-site simulator** (Unqork) | not in source | [open](https://retsupport-qax.unqork.io/app/partner-site) | not in source |
| **ShareBuilder 401k site** (third party) | not in source | [open](https://portal-p1.sharebuilder401k.com/) | not opened by us |
| **BAML Individual(k)**, onboarding portal to Unqork | not in source | [open](https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik) | [open](https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik) |
| **BAML Group**, onboarding portal to Unqork | not in source | [open](https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group) | [open](https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group) |
| **Merrill Edge to onboarding portal, Individual(k)** (demo front) | not in source | [open](https://demo-merrilledge.ascensus.com/customize/?plandesigntype=Individual%28k%29%20Plan) | n/a |
| **Merrill Edge to onboarding portal, Group** (demo front) | not in source | [open](https://demo-merrilledge.ascensus.com/customize/?plandesigntype=Group%20Plan) | n/a |

ShareBuilder: pick **SoloK Plus**. A credit-card request means the wrong product was picked. Reset and pick again. The login and the test bank details are on the SharePoint page (not copied here). The real ShareBuilder site is a third-party site.

**Group 2 dashboard (QA).** Open `https://testboss.newportgroup.com`, choose *Test Environment*, then *Test Sponsor Access*. Once in the dashboard, replace the address with `https://qa.newportgroup.com/partner/dashboard`.

## Group 2.2: Sales Portal

| Environment | Link |
| --- | --- |
| **DEV (DEV2)** | [open](https://retsupport-dev2x.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74) |
| **QA** | [open](https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74) |
| **PRODUCTION (Swapnil only)** | [open](https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74) |

Sales Portal needs an Unqork login (the SharePoint page lists a shared Team White developer login, not copied here). Path: Plan type (Individual(k) or Group), Partner Ascensus, Valuation (Daily or Balance Forward), Channel (Daily only), Installation (Startup or Transfer), sponsor name and email, Generate welcome email. Group 2.2 sends **template A**.

## APIs and neighbours (not Unqork screens)

| What | DEV | QA | PRODUCTION |
| --- | --- | --- | --- |
| Onboarding API (Swagger). Also serves IST investments | [open](https://internal-api-dev.ascensus.com/onboarding/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html) and [developer portal](https://developer-qa.ascensus.com/onboarding/api) | Swagger not listed. The Hangfire Production link is on `internal-api.ascensus.com/onboarding/api/hangfire`, so the Production host is probably `internal-api.ascensus.com`. **Inferred, not confirmed.** Ask Aashay Bhargava, Himanshu Mishra or Erik Youdal |
| Onboarding Workflow API (Swagger) | [open](https://internal-api-dev.ascensus.com/onboarding/workflow/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/onboarding/workflow/api/swagger/index.html) | not listed |
| Sales API (Swagger). Sales Portal back end | [open](https://internal-api-dev.ascensus.com/sales/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/sales/api/swagger/index.html) | not listed |
| Hangfire (background jobs) | [open](https://internal-api-dev.ascensus.com/onboarding/api/hangfire) | [open](https://internal-api-qa.ascensus.com/onboarding/api/hangfire) | [open](https://internal-api.ascensus.com/onboarding/api/hangfire) (Swapnil only) |
| IST advisor app | `https://retsupport-devx.unqork.io/app/ist?style=ist-ascensus` (shape only, not opened) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus` | not known |
| ARK | [ark-dev](https://ark-dev.ascensus.com) | [ark-qa](https://ark-qa.ascensus.com) | not in source |
| Cliff (documents) | not in source | [open](http://cliff.qa.internal.ascensus.com/edms/Main.aspx) | not in source |
| Database `Msvc_Onboarding` | `RDRE1-DDBBE01,2895` (access needs a ticket) | `RDRE1-QDBBEC02,5100` (works with Windows login) | **Not available. Production SQL Server access is a request to make.** |

## Open items

- Group 2 Dev links (ShareBuilder simulator, BAML) are not on the SharePoint page. Ask Team White.
- Production database read access. Ask Aashay Bhargava or the DBA (Scott Kirkpatrick is named on the Team White page for the QA and Dev servers).
- Whether the Group 1 Dev environment is kept current. Verify one landing loads before using it.
