<#
.SYNOPSIS
  Creates fresh QA investments from the saved scenario payloads in Docs\scenarios\payloads. QA host only.
.DESCRIPTION
  Each key (M1, S4, C23, ...) is a saved payload. The script gives it a new unique salesProposalId, POSTs it,
  GETs the investment, and prints key, command center code, proposal id and (with -ShowLinks) the portal link.
  Links carry a session token, so they are written only to %TEMP%\ist-scenario-links.json, never to the repo.
.EXAMPLE
  .\scripts\New-ScenarioLinks.ps1 -Keys M1,M2,M3 -ShowLinks
  .\scripts\New-ScenarioLinks.ps1 -All
  .\scripts\New-ScenarioLinks.ps1 -Show          # reprint the last links without creating anything
  .\scripts\New-ScenarioLinks.ps1 -List          # list the saved scenarios
#>
param(
  [string[]]$Keys = @(),
  [switch]$All,
  [switch]$Show,
  [switch]$List,
  [switch]$ShowLinks
)
$ErrorActionPreference = 'Stop'
$base = 'https://internal-api-qa.ascensus.com/onboarding/api/'
$pdir = Join-Path (Split-Path $PSScriptRoot -Parent) 'Docs\scenarios\payloads'
$store = Join-Path $env:TEMP 'ist-scenario-links.json'

if ($List) {
  Get-ChildItem $pdir -Filter *.json | Where-Object { $_.BaseName -ne 'Template' } | ForEach-Object {
    $j = Get-Content $_.FullName -Raw | ConvertFrom-Json
    '{0,-4} {1,-14} {2,-9} {3,10} {4} / {5} / {6}' -f $_.BaseName, $j.productName, $j.installationType, $j.estimatedAssets, $j.advisorCompensationModel, $j.fiduciaryServiceType, $j.fiduciaryServiceProvider
  }
  return
}
if ($Show) {
  if (-not (Test-Path $store)) { 'No saved links. Run with -Keys or -All.'; return }
  Get-Content $store -Raw | ConvertFrom-Json | ForEach-Object { "$($_.Key) | CC $($_.CommandCenterCode) | proposal $($_.Proposal) | made $($_.Made)`n$($_.PortalLink)" }
  return
}
if ($All) { $Keys = (Get-ChildItem $pdir -Filter *.json | Where-Object { $_.BaseName -ne 'Template' }).BaseName }
if (-not $Keys.Count) { throw 'Pass -Keys M1,M2 or -All. Use -List to see the keys.' }

$out = @(); $n = 0
foreach ($k in $Keys) {
  $f = Join-Path $pdir "$k.json"
  if (-not (Test-Path $f)) { Write-Warning "No payload for $k"; continue }
  $n++
  $p = Get-Content $f -Raw | ConvertFrom-Json
  $prop = (Get-Date).AddSeconds($n * 2).ToString('yyMMddHHmmss')
  $p.salesProposalId = $prop
  $p.businessName = (($p.businessName -replace '\s*\d{12}\s*$', '') + ' ' + $prop).Trim()
  $created = Invoke-RestMethod -Uri ($base + 'investments') -Method Post -Body ($p | ConvertTo-Json) -ContentType 'application/json'
  $got = Invoke-RestMethod -Uri ($base + 'investments/' + $created.investmentId) -Method Get
  $out += [pscustomobject]@{ Key = $k; CommandCenterCode = $got.data.commandCenterCode; Matched = ($got.data.matchedCommandCenterCodes -join ','); Proposal = $prop; InvestmentId = $created.investmentId; PortalLink = $got.data.portalLink; Made = (Get-Date -Format 'yyyy-MM-dd HH:mm') }
  Start-Sleep -Seconds 1
}
$out | ConvertTo-Json | Set-Content $store -Encoding UTF8
$out | ForEach-Object {
  "{0,-4} CC {1,-4} matched [{2}] proposal {3}" -f $_.Key, $_.CommandCenterCode, $_.Matched, $_.Proposal
  if ($ShowLinks) { "     $($_.PortalLink)" }
}
"Saved to $store (not in the repo). Use -Show to print the links again."
