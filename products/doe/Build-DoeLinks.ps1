<#
.SYNOPSIS
  Builds Docs\DOE-LINKS-DEV-QA-PRO.md: DOE links for Group 1, Group 2, Group 2.2 in Dev, QA and Production.

.DESCRIPTION
  Group 1 and Group 2.2 URLs share one pattern across environments, taken from the SharePoint page
  "DOE - Product Links" (KB copy: qa-automation-kb\retirement\team-ravens\02-doe-product\DOE-Product-Links-source.md).
  Only the host changes:  Dev = retsupport-devx   QA = retsupport-qax   Production = retsupport
  Group 2.2 Dev is retsupport-dev2x (the page calls it DEV2).
  Links the source does not list are marked "not in source". They are never guessed.
  No passwords. The shared logins on the SharePoint page are not copied here.

  The agent never opens a Production link. Swapnil opens those himself.
#>
$ErrorActionPreference = 'Stop'
$out = Join-Path $PSScriptRoot 'Docs\DOE-LINKS-DEV-QA-PRO.md'
$hosts = [ordered]@{ DEV = 'retsupport-devx.unqork.io'; QA = 'retsupport-qax.unqork.io'; PRO = 'retsupport.unqork.io' }

$g1 = @(
  @{ name='Victory';                     style='amundi';       partner='amundi';     product='AmundiDailyIk' },
  @{ name='Ameriprise';                  style='ascensus';     partner='ameriprise'; product='AmeripriseBalFwdIk' },
  @{ name='Pershing';                    style='bny-pershing'; partner='pershing';   product='PershingBalFwdIk' },
  @{ name='J.P. Morgan';                 style='jpm';          partner='jpmorgan';   product='JPMorganBalFwdIk' },
  @{ name='Ascensus (Balance Forward)';  style='ascensus';     partner='ascensus';   product='AscensusBalFwdIk' },
  @{ name='Ascensus (Daily LC)';         style='ascensus';     partner='ascensus';   product='AscensusDailyLCIk' },
  @{ name='Ascensus (Daily Fee Based)';  style='ascensus';     partner='ascensus';   product='AscensusDailyFBIk' },
  @{ name='State Farm';                  style='statefarm';    partner='statefarm';  product='StateFarmDailyIk' }
)
function G1Url($h, $r) { "https://$h/app/eapp-1737642567136?style=$($r.style)#/display/67cf10aae89cad5001b1cdac?partner=$($r.partner)&product=$($r.product)" }
function SalesFlow($h) { "https://$h/?preview=true&style=ascensus#/display/67dadee2e7eb910c4bfe3c27" }
function Dashboard($h) { "https://$h/app/dashboard?style=ascensus#/display/67c088b3e3ea28649aee6d79" }
function SalesPortal($h) { "https://$h/?style=Ascensus#/display/691ed077ede9587f69036d74" }

$m = New-Object System.Collections.Generic.List[string]
$m.Add('# DOE links: Group 1, Group 2, Group 2.2 in Dev, QA and Production')
$m.Add('')
$m.Add("Built $(Get-Date -Format 'yyyy-MM-dd HH:mm') by ``Build-DoeLinks.ps1`` from the SharePoint page *DOE - Product Links* (Team White, last edited 2026-06-30, copy in the knowledge base). Rebuild the page if the source changes.")
$m.Add('')
$m.Add('Rules')
$m.Add('')
$m.Add('- **Dev** and **QA** are for testing. **Production (PRO)** is for the release checkout that Swapnil runs himself. The agent never opens a PRO link.')
$m.Add('- No passwords here. The shared test logins on the SharePoint page are not copied. Ask Swapnil or the Team White page.')
$m.Add('- `not in source` means the SharePoint page does not list it. It is not guessed. Ask Team White (Anitha Moturi) and add it.')
$m.Add('- Data in Production follows `PROD-TEST-DATA-STANDARD.md`.')
$m.Add('')
$m.Add('## At a glance')
$m.Add('')
$m.Add('| Group | What it is | Dev | QA | Production |')
$m.Add('| --- | --- | --- | --- | --- |')
$m.Add('| **1** | Individual(k), eight partner and product landings, Unqork only | yes | yes | yes |')
$m.Add('| **2** | ShareBuilder and BAML (Merrill Edge), through partner sites and the onboarding portal | not in source | yes | BAML only |')
$m.Add('| **2.2** | Sales Portal, Ascensus staff create a plan and send the welcome email | yes (DEV2) | yes | yes |')
$m.Add('')
$m.Add('Host per environment: Dev `retsupport-devx.unqork.io`, QA `retsupport-qax.unqork.io`, Production `retsupport.unqork.io`. Group 2.2 Dev is `retsupport-dev2x.unqork.io`.')
$m.Add('')

# ---------- Group 1
$m.Add('## Group 1: Individual(k)')
$m.Add('')
$m.Add('| Partner / product | DEV | QA | PRODUCTION (Swapnil only) |')
$m.Add('| --- | --- | --- | --- |')
foreach ($r in $g1) {
  $m.Add("| **$($r.name)** | [open]($(G1Url $hosts.DEV $r)) | [open]($(G1Url $hosts.QA $r)) | [open]($(G1Url $hosts.PRO $r)) |")
}
$m.Add("| **Sales Flow** | [open]($(SalesFlow $hosts.DEV)) | [open]($(SalesFlow $hosts.QA)) | [open]($(SalesFlow $hosts.PRO)) |")
$m.Add("| **Dashboard** | [open]($(Dashboard $hosts.DEV)) | [open]($(Dashboard $hosts.QA)) | [open]($(Dashboard $hosts.PRO)) |")
$m.Add('')
$m.Add('Valuation: Ameriprise, Pershing, J.P. Morgan, and Ascensus Balance Forward are **Balance Forward**. Ascensus Daily LC, Daily Fee Based, Victory, and State Farm are **Daily**. Template B Welcome mail goes to every Group 1 plan.')
$m.Add('')

# ---------- Group 2
$m.Add('## Group 2: ShareBuilder and BAML')
$m.Add('')
$m.Add('| Item | DEV | QA | PRODUCTION (Swapnil only) |')
$m.Add('| --- | --- | --- | --- |')
$m.Add('| **ShareBuilder purchase-site simulator** (Unqork) | not in source | [open](https://retsupport-qax.unqork.io/app/partner-site) | not in source |')
$m.Add('| **ShareBuilder 401k site** (third party) | not in source | [open](https://portal-p1.sharebuilder401k.com/) | not opened by us |')
$m.Add('| **BAML Individual(k)**, onboarding portal to Unqork | not in source | [open](https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik) | [open](https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik) |')
$m.Add('| **BAML Group**, onboarding portal to Unqork | not in source | [open](https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group) | [open](https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group) |')
$m.Add('| **Merrill Edge to onboarding portal, Individual(k)** (demo front) | not in source | [open](https://demo-merrilledge.ascensus.com/customize/?plandesigntype=Individual%28k%29%20Plan) | n/a |')
$m.Add('| **Merrill Edge to onboarding portal, Group** (demo front) | not in source | [open](https://demo-merrilledge.ascensus.com/customize/?plandesigntype=Group%20Plan) | n/a |')
$m.Add('')
$m.Add('ShareBuilder: pick **SoloK Plus**. A credit-card request means the wrong product was picked. Reset and pick again. The login and the test bank details are on the SharePoint page (not copied here). The real ShareBuilder site is a third-party site.')
$m.Add('')
$m.Add('**Group 2 dashboard (QA).** Open `https://testboss.newportgroup.com`, choose *Test Environment*, then *Test Sponsor Access*. Once in the dashboard, replace the address with `https://qa.newportgroup.com/partner/dashboard`.')
$m.Add('')

# ---------- Group 2.2
$m.Add('## Group 2.2: Sales Portal')
$m.Add('')
$m.Add('| Environment | Link |')
$m.Add('| --- | --- |')
$m.Add("| **DEV (DEV2)** | [open](https://retsupport-dev2x.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74) |")
$m.Add("| **QA** | [open]($(SalesPortal $hosts.QA)) |")
$m.Add("| **PRODUCTION (Swapnil only)** | [open]($(SalesPortal $hosts.PRO)) |")
$m.Add('')
$m.Add('Sales Portal needs an Unqork login (the SharePoint page lists a shared Team White developer login, not copied here). Path: Plan type (Individual(k) or Group), Partner Ascensus, Valuation (Daily or Balance Forward), Channel (Daily only), Installation (Startup or Transfer), sponsor name and email, Generate welcome email. Group 2.2 sends **template A**.')
$m.Add('')

# ---------- APIs and neighbours
$m.Add('## APIs and neighbours (not Unqork screens)')
$m.Add('')
$m.Add('| What | DEV | QA | PRODUCTION |')
$m.Add('| --- | --- | --- | --- |')
$m.Add('| Onboarding API (Swagger). Also serves IST investments | [open](https://internal-api-dev.ascensus.com/onboarding/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html) and [developer portal](https://developer-qa.ascensus.com/onboarding/api) | Swagger not listed. The Hangfire Production link is on `internal-api.ascensus.com/onboarding/api/hangfire`, so the Production host is probably `internal-api.ascensus.com`. **Inferred, not confirmed.** Ask Aashay Bhargava, Himanshu Mishra or Erik Youdal |')
$m.Add('| Onboarding Workflow API (Swagger) | [open](https://internal-api-dev.ascensus.com/onboarding/workflow/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/onboarding/workflow/api/swagger/index.html) | not listed |')
$m.Add('| Sales API (Swagger). Sales Portal back end | [open](https://internal-api-dev.ascensus.com/sales/api/swagger/index.html) | [open](https://internal-api-qa.ascensus.com/sales/api/swagger/index.html) | not listed |')
$m.Add('| Hangfire (background jobs) | [open](https://internal-api-dev.ascensus.com/onboarding/api/hangfire) | [open](https://internal-api-qa.ascensus.com/onboarding/api/hangfire) | [open](https://internal-api.ascensus.com/onboarding/api/hangfire) (Swapnil only) |')
$m.Add('| IST advisor app | `https://retsupport-devx.unqork.io/app/ist?style=ist-ascensus` (shape only, not opened) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus` | not known |')
$m.Add('| ARK | [ark-dev](https://ark-dev.ascensus.com) | [ark-qa](https://ark-qa.ascensus.com) | not in source |')
$m.Add('| Cliff (documents) | not in source | [open](http://cliff.qa.internal.ascensus.com/edms/Main.aspx) | not in source |')
$m.Add('| Database `Msvc_Onboarding` | `RDRE1-DDBBE01,2895` (access needs a ticket) | `RDRE1-QDBBEC02,5100` (works with Windows login) | **Not available. Production SQL Server access is a request to make.** |')
$m.Add('')
$m.Add('## Open items')
$m.Add('')
$m.Add('- Group 2 Dev links (ShareBuilder simulator, BAML) are not on the SharePoint page. Ask Team White.')
$m.Add('- Production database read access. Ask Aashay Bhargava or the DBA (Scott Kirkpatrick is named on the Team White page for the QA and Dev servers).')
$m.Add('- Whether the Group 1 Dev environment is kept current. Verify one landing loads before using it.')
Set-Content -Path $out -Value $m -Encoding UTF8
Write-Host "Wrote $out ($($m.Count) lines)"
