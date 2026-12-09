<#
.SYNOPSIS
  Builds the Review combo catalog: one entry per distinct Review "shape" in the command center.
.DESCRIPTION
  A shape is the set of flags that decide what the flow and the Review screen show: fund list, models,
  plan default, managed account type, FFR, AFCA, satellite funds, model default type.
  The command center has 314 rows but only a few dozen shapes. Testing one row per shape covers the screens.
  Output (no links, no tokens):
    Docs\scenarios\combos\catalog.json   read by QA Hub (Review combos tab)
    Docs\scenarios\combos\REVIEW-COMBOS.md   readable table
  Status and notes are kept by hand in Docs\scenarios\combos\notes.json (matched to a shape by CC id).
.EXAMPLE
  .\scripts\Build-ComboCatalog.ps1
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$j = Get-Content (Join-Path $root 'IstStudio\App_Data\command-center.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$rows = @($j.rows); if (-not $rows) { $rows = @($j) }
$outDir = Join-Path $root 'Docs\scenarios\combos'
New-Item -ItemType Directory -Force $outDir | Out-Null

$preferred = @(23, 160, 189, 42, 107, 161, 63, 41, 97)   # rows already walked or discussed come first
function S($v) { if ($null -eq $v) { '' } else { "$v" } }

$groups = $rows | Group-Object { "{0}|{1}|{2}/{3}|{4}|{5}|{6}|{7}|{8}" -f (S $_.fundListExperience), (S $_.modelExperience), (S $_.planDefaultExperience), (S $_.planDefaultType), (S $_.managedAccountType), (S $_.planElectionExperienceFFR), (S $_.planElectionExperienceAFCA), (S $_.satelliteFundExperience), (S $_.modelDefaultType) }
$top = ($groups | Sort-Object Count -Descending | Select-Object -First 6 | ForEach-Object { $_.Name })

function Pick-Rep($grp) {
  $ids = @($grp | ForEach-Object { [int]$_.id } | Sort-Object)
  foreach ($p in $preferred) { if ($ids -contains $p) { return ($grp | Where-Object { [int]$_.id -eq $p } | Select-Object -First 1) } }
  $noBand = $grp | Where-Object { -not $_.estimatedAssets } | Sort-Object { [int]$_.id } | Select-Object -First 1
  if ($noBand) { return $noBand }
  return ($grp | Sort-Object { [int]$_.id } | Select-Object -First 1)
}

$list = @()
foreach ($g in ($groups | Sort-Object { ($_.Group | ForEach-Object { [int]$_.id } | Measure-Object -Minimum).Minimum })) {
  $rep = Pick-Rep $g.Group
  $ids = @($g.Group | ForEach-Object { [int]$_.id } | Sort-Object)
  $r = $rep
  $model = S $r.modelExperience
  $dtype = S $r.planDefaultType
  $prio = 'P3'
  if ($model -ne 'NotAllowed') { $prio = 'P1' }
  elseif ($dtype -in 'Hybrid QDIA', 'Managed account' -or $top -contains $g.Name) { $prio = 'P2' }

  $fund = switch (S $r.fundListExperience) {
    'Fixed'   { 'Fund lineup is fixed. Review it, nothing to build.' }
    'PickOne' { 'Pick one fund list from the choices offered' + $(if (S $r.fundListName) { ': ' + (S $r.fundListName) } else { '' }) + '. Other choices belong to other CC rows of this shape.' }
    'Custom'  { 'Build the lineup: Start with a blank fund list, add at least 3 funds.' }
    default   { 'See the flow.' } }
  $mod = switch ($model) {
    'Custom'     { 'Answer Yes to models. Fill the model grid (every column totals 100%). Pick a rebalance frequency.' }
    'Fixed'      { 'Models are predefined. No grid. ' + $(if (S $r.modelDefaultType) { 'Model default: ' + (S $r.modelDefaultType) + '.' } else { '' }) }
    'PickOne'    { 'Pick one model set from the dropdown (for example Global Market, Global Tilt, Global Tilt Plus). Then Back, change the set, continue to Review.' }
    'NotAllowed' { 'No models step.' }
    default      { '' } }
  $def = switch (S $r.planDefaultExperience) {
    'Custom' { 'Choose the plan default (target date series, model portfolio or individual fund).' }
    'Fixed'  { 'Plan default is set' + $(if ($dtype) { ': ' + $dtype } else { '' }) + '.' + $(if ($dtype -eq 'Hybrid QDIA') { ' Set a trigger age.' } else { '' }) }
    default  { '' } }
  $elec = 'FFR: ' + (S $r.planElectionExperienceFFR) + ', AFCA: ' + (S $r.planElectionExperienceAFCA) + '.'
  $cards = @('Fund Lineup')
  if ($model -ne 'NotAllowed') { $cards += 'Model Portfolios' }
  $cards += 'Plan Default'
  if (-not ((S $r.planElectionExperienceFFR) -in '', 'NotApplicable' -and (S $r.planElectionExperienceAFCA) -in '', 'NotApplicable')) { $cards += 'Designated Investment Account(s)' }
  $checks = @('Header row on every table, same style as Fund Lineup', 'Tickers not clipped, nothing sticks out of its card', 'Download a copy PDF matches the screen', 'Back then Save and continue keeps the tables', 'Change an earlier answer, come back to Review: tables still filled')
  if ($model -eq 'PickOne') { $checks += 'Change the model set, then Review: tickers, percentages and model names must show (bug on CC 42, 2026-11-20)' }
  if ($model -eq 'Custom') { $checks += 'Edit button on Model Portfolios: see the 893804 rule for CC 160 (hidden for Startup and small Takeover)' }
  if ($dtype -eq 'Hybrid QDIA') { $checks += 'Hybrid QDIA table headers: Target date default funds, Start year, End year (Ticker is in the story text, not on Review)' }

  $payload = [ordered]@{
    productName = S $r.productName; planType = $(if (S $r.planType) { S $r.planType } else { $null }); channel = S $r.channel
    advisorCompensationModel = S $r.advisorCompensationModel
    levelCompensationBPS = $(if (S $r.levelCompensationBPS) { S $r.levelCompensationBPS } else { $null })
    fiduciaryServiceType = $(if (S $r.fiduciaryServiceType) { S $r.fiduciaryServiceType } else { $null })
    fiduciaryServiceProvider = $(if (S $r.fiduciaryServiceProvider) { S $r.fiduciaryServiceProvider } else { $null })
    managedAccountProvider = $(if (S $r.managedAccountProvider) { S $r.managedAccountProvider } else { $null })
    managedAccountType = $(if (S $r.managedAccountType) { S $r.managedAccountType } else { $null })
    fundListCrm = $(if (S $r.fundListCrm) { S $r.fundListCrm } else { $null })
    custodialStructure = $(if (S $r.custodialStructure) { S $r.custodialStructure } else { $null })
  }
  $list += [ordered]@{
    key = ('R{0:00}' -f ($list.Count + 1)); priority = $prio; rows = $ids.Count; ccIds = $ids; repCc = [int]$r.id
    fundList = S $r.fundListExperience; models = $model; planDefault = (S $r.planDefaultExperience); planDefaultType = $dtype
    managedAccountType = (S $r.managedAccountType); ffr = (S $r.planElectionExperienceFFR); afca = (S $r.planElectionExperienceAFCA)
    satellite = (S $r.satelliteFundExperience); modelDefaultType = (S $r.modelDefaultType)
    product = (S $r.productName); channel = (S $r.channel); comp = (S $r.advisorCompensationModel)
    fiduciary = ((S $r.fiduciaryServiceType) + ' ' + (S $r.fiduciaryServiceProvider)).Trim()
    fundListName = (S $r.fundListName)
    steps = @($fund, $mod, $def, $elec) | Where-Object { $_ }
    reviewCards = $cards; checks = $checks; payload = $payload
    assetBand = (S $r.estimatedAssets)
  }
}
($list | ConvertTo-Json -Depth 6) | Set-Content (Join-Path $outDir 'catalog.json') -Encoding UTF8

$md = @("# Review combos (one entry per distinct Review shape)", "", "Generated by ``scripts\Build-ComboCatalog.ps1`` from ``IstStudio\App_Data\command-center.json`` ($($rows.Count) rows, $($list.Count) shapes). Status and notes live in ``notes.json``. Make links in QA Hub (IST > Review combos) or with the Studio. Links carry tokens, so they are never stored here.", "", "P1 = has a models step (Custom, Fixed or PickOne). P2 = Hybrid QDIA, managed account, or one of the six biggest shapes. P3 = the rest.", "", "| Key | Pri | Rows | Rep CC | Fund list | Models | Plan default | FFR / AFCA | Product / fiduciary |", "| --- | --- | --- | --- | --- | --- | --- | --- | --- |")
foreach ($c in $list) { $md += ('| {0} | {1} | {2} | {3} | {4} | {5} | {6} {7} | {8} / {9} | {10} / {11} |' -f $c.key, $c.priority, $c.rows, $c.repCc, $c.fundList, $c.models, $c.planDefault, $c.planDefaultType, $c.ffr, $c.afca, $c.product, $c.fiduciary) }
$md | Set-Content (Join-Path $outDir 'REVIEW-COMBOS.md') -Encoding UTF8
"shapes: $($list.Count)   P1: $(@($list | Where-Object priority -eq 'P1').Count)   P2: $(@($list | Where-Object priority -eq 'P2').Count)   P3: $(@($list | Where-Object priority -eq 'P3').Count)"
