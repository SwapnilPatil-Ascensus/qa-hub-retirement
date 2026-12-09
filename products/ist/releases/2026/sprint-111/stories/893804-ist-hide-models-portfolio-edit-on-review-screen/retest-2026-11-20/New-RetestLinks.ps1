<#
.SYNOPSIS
  Creates fresh QA investments for the 893804 retest. QA host only. Each link gets a new proposal id.
  Writes id and portal link to a TEMP file (the link carries a session token, so it is never saved in the repo).
.EXAMPLE
  .\New-RetestLinks.ps1
#>
$ErrorActionPreference = "Stop"
$base = "https://internal-api-qa.ascensus.com/onboarding/api/"
$cases = @(
  @{ Key="S1";  Row="160"; Install="Startup";  Assets=500000;  Plan=$null },
  @{ Key="S2";  Row="160"; Install="Startup";  Assets=2000000; Plan=$null },
  @{ Key="S3";  Row="160"; Install="Transfer"; Assets=500000;  Plan="401(k)" },
  @{ Key="S4";  Row="160"; Install="Transfer"; Assets=2000000; Plan="401(k)" },
  @{ Key="S5";  Row="160"; Install="Transfer"; Assets=2000000; Plan="401(k)" },
  @{ Key="B1";  Row="160"; Install="Transfer"; Assets=1000000; Plan="401(k)" },
  @{ Key="C23"; Row="23";  Install="Startup";  Assets=500000;  Plan="401(k)" }
)
$ml = @{ productName="ML"; channel="Advisor Sold"; advisorCompensationModel="Fee Based"; fiduciaryServiceType="3(21)"; fiduciaryServiceProvider="Merrill Lynch"; managedAccountProvider=$null }
$asc = @{ productName="Ascensus"; channel="Advisor Sold"; advisorCompensationModel="Fee Based"; fiduciaryServiceType="None"; fiduciaryServiceProvider=$null; managedAccountProvider="None" }
$out = @()
$n = 0
foreach ($c in $cases) {
  $n++
  $prop = (Get-Date).AddSeconds($n).ToString("yyMMddHHmmss")
  $r = if ($c.Row -eq "23") { $asc } else { $ml }
  $payload = [ordered]@{
    businessName = "Swapnil Retest 893804 $($c.Key) $prop"
    salesProposalId = $prop
    productName = $r.productName
    planType = $c.Plan
    installationType = $c.Install
    estimatedAssets = $c.Assets
    channel = $r.channel
    advisorCompensationModel = $r.advisorCompensationModel
    fiduciaryServiceType = $r.fiduciaryServiceType
    fiduciaryServiceProvider = $r.fiduciaryServiceProvider
    managedAccountProvider = $r.managedAccountProvider
    advisorFirstName = "Swapnil"; advisorLastName = "Patil"; advisorEmailAddress = "swapnil.patil@ascensus.com"
  }
  $json = $payload | ConvertTo-Json
  $created = Invoke-RestMethod -Uri ($base + "investments") -Method Post -Body $json -ContentType "application/json"
  $got = Invoke-RestMethod -Uri ($base + "investments/" + $created.investmentId) -Method Get
  $out += [pscustomobject]@{ Key=$c.Key; Row=$c.Row; Install=$c.Install; Assets=$c.Assets; InvestmentId=$created.investmentId; Proposal=$prop; PortalLink=$got.data.portalLink }
  Start-Sleep -Seconds 1
}
$out | ConvertTo-Json | Set-Content "$env:TEMP\retest893804-links.json" -Encoding UTF8
$out | Select-Object Key,Row,Install,Assets,InvestmentId,Proposal | Format-Table -AutoSize
