<#
.SYNOPSIS
  Creates fresh QA investments for the model-table header / PDF test (stories 890148 and 891374). QA host only.
  Writes id, command center code and portal link to %TEMP%\modeltable-links.json (links carry a session token, so never saved in the repo).
  Also writes payloads\M*.json next to this script (no token).
#>
$ErrorActionPreference = "Stop"
$base = "https://internal-api-qa.ascensus.com/onboarding/api/"
$dir = Split-Path $MyInvocation.MyCommand.Path
$pdir = Join-Path $dir "payloads"
New-Item -ItemType Directory -Force $pdir | Out-Null
$cases = @(
  @{ Key="M1"; Expect="23";  Note="Custom models (Create grid), Ascensus, no fiduciary, Startup";            Product="Ascensus"; Fid="None";  Prov=$null;               Map="None"; Plan="401(k)"; Install="Startup";  Assets=500000 },
  @{ Key="M2"; Expect="23";  Note="Custom models, Ascensus, Transfer 2,000,000";                              Product="Ascensus"; Fid="None";  Prov=$null;               Map="None"; Plan="401(k)"; Install="Transfer"; Assets=2000000 },
  @{ Key="M3"; Expect="160"; Note="Custom models, ML 3(21), Transfer 2,000,000 (893804 rule: models shown)";  Product="ML";       Fid="3(21)"; Prov="Merrill Lynch";     Map=$null;  Plan="401(k)"; Install="Transfer"; Assets=2000000 },
  @{ Key="M4"; Expect="161"; Note="Custom models, ML 3(38), pick-one fund list";                             Product="ML";       Fid="3(38)"; Prov="Merrill Lynch";     Map=$null;  Plan="401(k)"; Install="Startup";  Assets=500000 },
  @{ Key="M5"; Expect="63";  Note="Custom models, Ascensus 3(38) Mesirow, fixed fund list";                   Product="Ascensus"; Fid="3(38)"; Prov="Mesirow";           Map=$null;  Plan="401(k)"; Install="Startup";  Assets=500000 },
  @{ Key="M6"; Expect="41";  Note="Fixed (predefined) models, Ascensus 3(38) Creative Planning";              Product="Ascensus"; Fid="3(38)"; Prov="Creative Planning, LLC"; Map=$null; Plan="401(k)"; Install="Startup"; Assets=500000 },
  @{ Key="M7"; Expect="42";  Note="Pick-one model, Ascensus 3(38) Focus Partners";                            Product="Ascensus"; Fid="3(38)"; Prov="Focus Partners";    Map=$null;  Plan="401(k)"; Install="Startup";  Assets=500000 },
  @{ Key="M8"; Expect="97";  Note="Fixed model with single model as default, Cetera Retire 3(38) Cetera";    Product="Cetera Retire"; Fid="3(38)"; Prov="Cetera";       Map="None"; Plan="401(k)"; Install="Startup";  Assets=500000 }
)
$out = @(); $n = 0
foreach ($c in $cases) {
  $n++
  $prop = (Get-Date).AddSeconds($n).ToString("yyMMddHHmmss")
  $payload = [ordered]@{
    businessName = "QA 891374 $($c.Key) $prop"
    salesProposalId = $prop
    productName = $c.Product
    planType = $c.Plan
    installationType = $c.Install
    estimatedAssets = $c.Assets
    channel = "Advisor Sold"
    advisorCompensationModel = "Fee Based"
    fiduciaryServiceType = $c.Fid
    fiduciaryServiceProvider = $c.Prov
    managedAccountProvider = $c.Map
    advisorFirstName = "Swapnil"; advisorLastName = "Patil"; advisorEmailAddress = "swapnil.patil@ascensus.com"
  }
  $json = $payload | ConvertTo-Json
  $json | Set-Content (Join-Path $pdir "$($c.Key).json") -Encoding UTF8
  try {
    $created = Invoke-RestMethod -Uri ($base + "investments") -Method Post -Body $json -ContentType "application/json"
    $got = Invoke-RestMethod -Uri ($base + "investments/" + $created.investmentId) -Method Get
    $out += [pscustomobject]@{ Key=$c.Key; Expect=$c.Expect; Got=$got.data.commandCenterCode; Note=$c.Note; Install=$c.Install; Assets=$c.Assets; InvestmentId=$created.investmentId; Proposal=$prop; PortalLink=$got.data.portalLink; Error=$null }
  } catch {
    $out += [pscustomobject]@{ Key=$c.Key; Expect=$c.Expect; Got=$null; Note=$c.Note; Install=$c.Install; Assets=$c.Assets; InvestmentId=$null; Proposal=$prop; PortalLink=$null; Error=$_.Exception.Message }
  }
  Start-Sleep -Seconds 1
}
$out | ConvertTo-Json | Set-Content "$env:TEMP\modeltable-links.json" -Encoding UTF8
$out | Select-Object Key,Expect,Got,Install,Assets,Proposal,Error | Format-Table -AutoSize | Out-String -Width 300
