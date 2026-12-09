<#
.SYNOPSIS
  Opens one QA DOE application. No PRO links. No passwords.

.EXAMPLE
  .\Open-QaApp.ps1 -List
  .\Open-QaApp.ps1 -Group 1 -App AscensusBF
  .\Open-QaApp.ps1 -Group 2 -App BamlIk
  .\Open-QaApp.ps1 -Group 2.2 -App SalesPortal
#>
param(
    [string]$Group,
    [string]$App,
    [switch]$List
)

$ErrorActionPreference = "Stop"
$apps = @(
    @{ Group = "1";   App = "Victory";       Name = "Victory Individual(k)";           Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk" },
    @{ Group = "1";   App = "Ameriprise";    Name = "Ameriprise Balance Forward";      Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk" },
    @{ Group = "1";   App = "Pershing";      Name = "Pershing Balance Forward";       Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk" },
    @{ Group = "1";   App = "JPMorgan";      Name = "J.P. Morgan Balance Forward";    Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk" },
    @{ Group = "1";   App = "AscensusBF";    Name = "Ascensus Balance Forward";       Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk" },
    @{ Group = "1";   App = "AscensusLC";    Name = "Ascensus Daily Level Comp";      Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk" },
    @{ Group = "1";   App = "AscensusFB";    Name = "Ascensus Daily Fee Based";       Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk" },
    @{ Group = "1";   App = "StateFarm";     Name = "State Farm";                     Url = "https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk" },
    @{ Group = "2";   App = "ShareBuilder";  Name = "ShareBuilder purchase simulator"; Url = "https://retsupport-qax.unqork.io/app/partner-site" },
    @{ Group = "2";   App = "BamlIk";        Name = "BAML Individual(k)";             Url = "https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik" },
    @{ Group = "2";   App = "BamlGroup";     Name = "BAML Group";                     Url = "https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group" },
    @{ Group = "2.2"; App = "SalesPortal";   Name = "Sales Portal";                   Url = "https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74" }
)

if ($List -or -not $Group -or -not $App) {
    $apps | ForEach-Object { "{0,-5} {1,-14} {2}" -f $_.Group, $_.App, $_.Name }
    if (-not $List) { Write-Host "Pass -Group and -App. Example: .\Open-QaApp.ps1 -Group 1 -App AscensusBF" }
    return
}

$g = $Group.Trim()
if ($g -eq "2.2" -or $g -eq "22") { $g = "2.2" }
$hit = $apps | Where-Object { $_.Group -eq $g -and $_.App -eq $App } | Select-Object -First 1
if (-not $hit) { throw "No QA app for Group $Group / $App. Run -List." }
Write-Host "Opening Group $($hit.Group) $($hit.Name)"
Write-Host $hit.Url
Start-Process $hit.Url
