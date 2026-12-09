<#
.SYNOPSIS
  Checks that each combo payload lands in its own Command Center shape on QA.
.DESCRIPTION
  Calls the running QA Hub (http://localhost:5090) /api/makelink once per combo (new QA investment each).
  Writes Docs\scenarios\combos\match-check.md with key, wanted CC ids, matched CC, and pass/miss.
  Links are NOT written (they carry tokens).
.EXAMPLE
  .\scripts\Test-ComboMatches.ps1            # all shapes
  .\scripts\Test-ComboMatches.ps1 -Keys R11,R30
#>
param([string[]]$Keys, [string]$Hub = 'http://localhost:5090')
$root = Split-Path $PSScriptRoot -Parent
$combos = Invoke-RestMethod "$Hub/api/combos"
if ($Keys) { $combos = $combos | Where-Object { $Keys -contains $_.key } }
$h = @{ 'X-QaHub' = '1' }
$res = @()
foreach ($c in $combos) {
  try {
    $r = Invoke-RestMethod "$Hub/api/makelink" -Method Post -Headers $h -Body (@{ key = $c.key; installationType = 'Startup'; estimatedAssets = 500000 } | ConvertTo-Json) -TimeoutSec 120
    if ($r.ok) {
      $m = @($r.matched | ForEach-Object { [int]$_ })
      $inShape = @($m | Where-Object { @($c.ccIds) -contains $_ }).Count -gt 0
      $result = if ($r.commandCenterCode) { if (@($c.ccIds) -contains [int]$r.commandCenterCode) { 'in shape' } else { 'OTHER SHAPE' } }
                elseif ($inShape) { 'pick fund list in flow: ' + $c.fundListName } else { 'OTHER SHAPE (multi)' }
      $res += [pscustomobject]@{ Key = $c.key; Rep = $c.repCc; Wanted = ($c.ccIds -join ','); Got = $r.commandCenterCode; Matched = ($r.matched -join ','); Result = $result }
    } else { $res += [pscustomobject]@{ Key = $c.key; Rep = $c.repCc; Wanted = ($c.ccIds -join ','); Got = ''; Matched = ''; Result = 'ERROR: ' + ($r.error -replace '\s+', ' ') } }
  } catch { $res += [pscustomobject]@{ Key = $c.key; Rep = $c.repCc; Wanted = ($c.ccIds -join ','); Got = ''; Matched = ''; Result = 'ERROR: ' + $_.Exception.Message } }
  Write-Host ("{0} {1}" -f $c.key, $res[-1].Result)
}
$md = @("# Combo match check", "", "Run $(Get-Date -Format 'yyyy-MM-dd HH:mm') on QA, Startup 500,000, by ``scripts\Test-ComboMatches.ps1``. 'in shape' means the payload landed on exactly one CC row of that shape. 'pick fund list in flow' means several rows matched (they differ only by fund list), and the flow asks which fund list. Pick the one named. Links are not stored.", "", "| Key | Rep CC | Landed on CC | Also matched | Result |", "| --- | --- | --- | --- | --- |")
foreach ($x in $res) { $md += "| $($x.Key) | $($x.Rep) | $($x.Got) | $($x.Matched) | $($x.Result) |" }
$md | Set-Content (Join-Path $root 'Docs\scenarios\combos\match-check.md') -Encoding UTF8
