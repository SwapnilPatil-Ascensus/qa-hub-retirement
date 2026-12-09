<#
.SYNOPSIS
  Picks the smallest set of IST "shapes" that still covers every pair of screen-driving options.

.DESCRIPTION
  Reads Docs\scenarios\combos\catalog.json (65 Review shapes built from the 314 command center rows).
  Greedy pairwise cover over: fundList, models, planDefaultType, ffr, afca, satellite.
  A "pair" is two option values that appear together in at least one real shape.
  Output:
    Docs\scenarios\combos\pairwise-set.csv   (machine readable, order = pick order)
    Docs\scenarios\combos\PAIRWISE-SET.md    (readable table with tiers)
  Re-run after the command center changes (Build-ComboCatalog.ps1 first).
#>
param(
  [string]$Root = (Split-Path -Parent $PSScriptRoot)
)
$ErrorActionPreference = 'Stop'
$cat = Join-Path $Root 'Docs\scenarios\combos\catalog.json'
$s = Get-Content $cat -Raw | ConvertFrom-Json
$dims = 'fundList','models','planDefaultType','ffr','afca','satellite'

function Get-Pairs($r) {
  $out = @()
  for ($i=0; $i -lt $dims.Count; $i++) { for ($j=$i+1; $j -lt $dims.Count; $j++) {
    $out += "$($dims[$i])=$($r.($dims[$i]))|$($dims[$j])=$($r.($dims[$j]))"
  } }
  $out
}

$all = @{}
foreach ($r in $s) { foreach ($p in (Get-Pairs $r)) { $all[$p] = 1 } }
$total = $all.Count
$unc = @{}; $all.Keys | ForEach-Object { $unc[$_] = 1 }
$picked = @(); $avail = @($s); $order = 0
while ($unc.Count -gt 0) {
  $best = $null; $bn = -1
  foreach ($r in $avail) {
    $n = 0; foreach ($p in (Get-Pairs $r)) { if ($unc.ContainsKey($p)) { $n++ } }
    if ($n -gt $bn -or ($n -eq $bn -and $r.priority -lt $best.priority)) { $bn = $n; $best = $r }
  }
  $order++
  foreach ($p in (Get-Pairs $best)) { $unc.Remove($p) }
  $covered = $total - $unc.Count
  $picked += [pscustomobject]@{
    order = $order; key = $best.key; priority = $best.priority; repCc = $best.repCc; rows = $best.rows
    fundList = $best.fundList; models = $best.models; planDefaultType = $best.planDefaultType
    ffr = $best.ffr; afca = $best.afca; satellite = $best.satellite
    product = $best.product; fiduciary = $best.fiduciary
    newPairs = $bn; coveredPairs = $covered; coveragePct = [math]::Round(100.0*$covered/$total,0)
  }
  $avail = $avail | Where-Object { $_.key -ne $best.key }
}
$picked | Export-Csv (Join-Path $Root 'Docs\scenarios\combos\pairwise-set.csv') -NoTypeInformation -Encoding UTF8

$md = @()
$md += '# Pairwise set: the fewest shapes that cover every pair'
$md += ''
$md += "Built $(Get-Date -Format 'yyyy-MM-dd HH:mm') by ``scripts\Build-PairwiseSet.ps1`` from ``catalog.json`` ($($s.Count) shapes, $total real option pairs)."
$md += ''
$md += 'Options compared: fund list, models, plan default type, forfeiture (FFR), AFCA, satellite. A pair is two option values that really occur together in the command center. Walking the set below shows every pair at least once.'
$md += ''
$md += '| Tier | Walk this many (in order) | Pairs covered |'
$md += '| --- | --- | --- |'
foreach ($t in @(@('Smoke',3),@('Core',10),@('Full',$picked.Count))) {
  $row = $picked[[math]::Min($t[1],$picked.Count)-1]
  $md += "| $($t[0]) | first $($t[1]) | $($row.coveredPairs) of $total ($($row.coveragePct)%) |"
}
$md += ''
$md += '| # | Shape | Priority | Rep CC | CC rows | Fund list | Models | Plan default | FFR | AFCA | Satellite | Product / fiduciary | Covered so far |'
$md += '| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |'
foreach ($p in $picked) {
  $tier = if ($p.order -le 3) { 'Smoke' } elseif ($p.order -le 10) { 'Core' } else { 'Full' }
  $md += "| $($p.order) ($tier) | $($p.key) | $($p.priority) | $($p.repCc) | $($p.rows) | $($p.fundList) | $($p.models) | $($p.planDefaultType) | $($p.ffr) | $($p.afca) | $($p.satellite) | $($p.product) / $($p.fiduciary) | $($p.coveragePct)% |"
}
$md += ''
$md += 'Notes'
$md += ''
$md += '- Each shape is walked on a Startup. Walk the Transfer (Takeover) variant of the Smoke and Core shapes too. Installation type is set when the investment is created, so it needs its own link.'
$md += '- This set covers option pairs on the screens. It does not cover the Back, change, Forward moves. Those are in `REGRESSION-NAV-MATRIX.md` and run on top of these shapes.'
$md += '- Shapes the story touches are added to the tier on top of this set.'
Set-Content -Path (Join-Path $Root 'Docs\scenarios\combos\PAIRWISE-SET.md') -Value $md -Encoding UTF8
Write-Host "Picked $($picked.Count) of $($s.Count) shapes covering $total pairs."
