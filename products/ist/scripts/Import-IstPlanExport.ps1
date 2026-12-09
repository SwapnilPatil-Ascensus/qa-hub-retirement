<#
  Import-IstPlanExport.ps1
  Reads the CSV that the company Partner Dashboard exports (Digital IST Plans tab, "Export All Data to CSV")
  and writes two files that IST Studio reads:

    IstStudio\App_Data\dashboard-profile.json   aggregates only (value counts, popular combinations, command center usage)
    IstStudio\App_Data\dashboard-snapshot.json  one line per plan: proposal id, status, product, dates (NO business or advisor names, NO emails)

  The CSV itself has business names and advisor emails. Do not copy it into the repo.

  Usage:  .\scripts\Import-IstPlanExport.ps1 -Csv C:\Users\swpatil\Downloads\ist-plan-export-2026-12-04-22-15-43.csv
#>
param(
  [Parameter(Mandatory = $true)][string]$Csv
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$app  = Join-Path $root 'IstStudio\App_Data'
$rows = @(Import-Csv -LiteralPath $Csv -Encoding UTF8)
if (-not $rows.Count) { throw "No rows in $Csv" }
$cc = (Get-Content (Join-Path $app 'command-center.json') -Raw -Encoding UTF8 | ConvertFrom-Json).rows

function Norm([string]$s) {
  if ($null -eq $s) { return '' }
  $t = $s.Trim().ToLowerInvariant()
  if ($t -eq 'none' -or $t -eq '--') { return '' }
  $t = $t -replace '401k$', '401(k)' -replace '^3_21$', '3(21)' -replace '^3_38$', '3(38)'
  return $t
}
function Count-By($list, $name) {
  $list | Group-Object { $v = $_.$name; if ([string]::IsNullOrWhiteSpace($v)) { '(blank)' } else { $v } } |
    Sort-Object Count -Descending | ForEach-Object { [pscustomobject]@{ value = $_.Name; count = $_.Count } }
}

# which command center rows could this dashboard plan have landed on (lenient: blank on the sheet means any)
function Match-Rows($p) {
  $out = @()
  foreach ($r in $cc) {
    if ((Norm $r.productName) -ne (Norm $p.Product)) { continue }
    if ((Norm $r.channel) -ne (Norm $p.Channel)) { continue }
    if ((Norm $r.advisorCompensationModel) -ne (Norm $p.'Compensation Type')) { continue }
    if ((Norm $r.fiduciaryServiceType) -ne (Norm $p.'Fiduciary Service Type')) { continue }
    if ($r.fiduciaryServiceProvider -and (Norm $r.fiduciaryServiceProvider) -ne (Norm $p.'Fiduciary Service Provider')) { continue }
    if ($r.planType -and (Norm $r.planType) -ne (Norm $p.'Plan Type')) { continue }
    if ($r.managedAccountProvider -and (Norm $r.managedAccountProvider) -ne (Norm $p.'Managed Account')) { continue }
    $out += [int]$r.id
  }
  return $out
}

$good = @($rows | Where-Object { $_.Status -ne 'Error' -and $_.Status -ne 'Disabled' -and $_.Product })
$comboKey = { param($p) (@($p.Product, $p.'Plan Type', $p.'Installation Type', $p.Channel, $p.'Fiduciary Service Type', $p.'Fiduciary Service Provider', $p.'Managed Account', $p.'Compensation Type') | ForEach-Object { if ([string]::IsNullOrWhiteSpace($_)) { '-' } else { $_ } }) -join ' | ' }

$combos = @{}
foreach ($p in $rows) {
  $k = & $comboKey $p
  if (-not $combos.ContainsKey($k)) {
    $combos[$k] = [pscustomobject]@{
      key = $k; product = $p.Product; planType = $p.'Plan Type'; installation = $p.'Installation Type'; channel = $p.Channel
      fiduciaryType = $p.'Fiduciary Service Type'; fiduciaryProvider = $p.'Fiduciary Service Provider'; managedAccount = $p.'Managed Account'
      compensation = $p.'Compensation Type'; total = 0; inProgress = 0; complete = 0; error = 0; disabled = 0
      fundLists = @{}; commandCenterRows = $null
    }
  }
  $c = $combos[$k]; $c.total++
  switch ($p.Status) { 'In Progress' { $c.inProgress++ } 'Complete' { $c.complete++ } 'Error' { $c.error++ } 'Disabled' { $c.disabled++ } }
  if ($p.'Fund List') { $c.fundLists[$p.'Fund List'] = 1 + [int]$c.fundLists[$p.'Fund List'] }
}
$comboList = @($combos.Values | Sort-Object total -Descending)
foreach ($c in $comboList) {
  $fake = [pscustomobject]@{ Product = $c.product; 'Plan Type' = $c.planType; Channel = $c.channel; 'Compensation Type' = $c.compensation; 'Fiduciary Service Type' = $c.fiduciaryType; 'Fiduciary Service Provider' = $c.fiduciaryProvider; 'Managed Account' = $c.managedAccount }
  $c.commandCenterRows = @(Match-Rows $fake)
  $c.fundLists = @($c.fundLists.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 4 | ForEach-Object { $_.Key })
}

# command center usage: how many working (non-error) dashboard plans could land on each row
$usage = @{}
foreach ($c in $comboList) {
  $working = $c.inProgress + $c.complete
  if ($working -le 0) { continue }
  foreach ($id in $c.commandCenterRows) { $usage[$id] = [int]$usage[$id] + $working }
}
$usageList = @($usage.GetEnumerator() | Sort-Object Value -Descending | ForEach-Object {
  $key = [int]$_.Key; $val = $_.Value
  $rr = $cc | Where-Object { [int]$_.id -eq $key } | Select-Object -First 1
  [pscustomobject]@{ commandCenterId = $key; plansThatCouldLandHere = $val; product = $rr.productName; channel = $rr.channel; fiduciary = $rr.fiduciaryServiceType; planType = $rr.planType; models = $rr.modelExperience }
})
$unusedRows = @($cc | Where-Object { -not $usage.ContainsKey([int]$_.id) } | ForEach-Object { [int]$_.id })

$errors = @($comboList | Where-Object { $_.error -gt 0 -and $_.complete -eq 0 -and $_.inProgress -eq 0 } | Select-Object -First 15)

$starts = @($rows | ForEach-Object { try { [datetime]::Parse($_.'Start Date') } catch { $null } } | Where-Object { $_ })
$profile = [ordered]@{
  generatedOn = (Get-Date).ToString('yyyy-MM-dd HH:mm')
  source = 'Partner Dashboard > Digital IST Plans > Export All Data to CSV (aggregates only, no names or emails)'
  planCount = $rows.Count
  firstStart = ($starts | Sort-Object | Select-Object -First 1).ToString('yyyy-MM-dd')
  lastStart = ($starts | Sort-Object | Select-Object -Last 1).ToString('yyyy-MM-dd')
  byStatus = @(Count-By $rows 'Status')
  byProduct = @(Count-By $rows 'Product' | Select-Object -First 25)
  byPlanType = @(Count-By $rows 'Plan Type')
  byInstallationType = @(Count-By $rows 'Installation Type')
  byChannel = @(Count-By $rows 'Channel')
  byFiduciaryServiceType = @(Count-By $rows 'Fiduciary Service Type')
  byFiduciaryServiceProvider = @(Count-By $rows 'Fiduciary Service Provider' | Select-Object -First 20)
  byManagedAccount = @(Count-By $rows 'Managed Account')
  byManagedAccountType = @(Count-By $rows 'Managed Account Type')
  byCompensationType = @(Count-By $rows 'Compensation Type')
  byFundList = @(Count-By $rows 'Fund List' | Select-Object -First 25)
  completedWithPlanId = @($rows | Where-Object { $_.'Plan ID' }).Count
  documentsSentToCliff = @($rows | Where-Object { $_.'Documents Sent To Cliff At' }).Count
  fundsWrittenToArk = @($rows | Where-Object { $_.'Funds Written To Ark At' }).Count
  topCombinations = @($comboList | Select-Object -First 40)
  errorOnlyCombinations = $errors
  commandCenterUsage = $usageList
  commandCenterRowsNoDashboardPlan = $unusedRows
  note = 'commandCenterRows is a lenient match on product, channel, compensation, fiduciary type, and the provider, plan type and managed account when the sheet row has one. The real code comes from the API (data.commandCenterCode).'
}
$profile | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath (Join-Path $app 'dashboard-profile.json') -Encoding UTF8

$snap = @($rows | ForEach-Object {
  [ordered]@{
    proposalId = $_.'Proposal ID'; status = $_.Status; product = $_.Product; planType = $_.'Plan Type'; installation = $_.'Installation Type'
    start = $_.'Start Date'; complete = $_.'Complete Date'; planId = [bool]$_.'Plan ID'; cliff = [bool]$_.'Documents Sent To Cliff At'; ark = [bool]$_.'Funds Written To Ark At'
  }
})
[ordered]@{ generatedOn = (Get-Date).ToString('yyyy-MM-dd HH:mm'); count = $snap.Count; plans = $snap } |
  ConvertTo-Json -Depth 5 -Compress | Set-Content -LiteralPath (Join-Path $app 'dashboard-snapshot.json') -Encoding UTF8

Write-Host ("Plans: {0}. Combinations: {1}. Command center rows with at least one dashboard plan: {2} of {3}." -f $rows.Count, $comboList.Count, $usage.Count, @($cc).Count)
Write-Host ("Wrote {0}" -f (Join-Path $app 'dashboard-profile.json'))
Write-Host ("Wrote {0}" -f (Join-Path $app 'dashboard-snapshot.json'))
