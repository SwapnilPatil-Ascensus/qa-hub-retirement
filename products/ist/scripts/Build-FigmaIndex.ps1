<#
.SYNOPSIS
  Builds Docs\figma\FRAME-INDEX.md from Docs\figma\frames\_manifest-all.csv.

.DESCRIPTION
  The manifest lists every screen frame in the IST Figma file (name, node id, size, section).
  This script turns it into a readable index with a link that opens each frame in Figma
  and a column that says whether an exported image is already saved in Docs\figma\frames\.
  Re-run it after you export more frames.
#>
param([string]$Root = (Split-Path -Parent $PSScriptRoot))
$ErrorActionPreference = 'Stop'
$fileKey = 'zm6zJ9ziHuHbXoF7hhnNx2'
$base = "https://www.figma.com/design/$fileKey/IST---FROM-SPARK"
$framesDir = Join-Path $Root 'Docs\figma\frames'
$rows = Import-Csv (Join-Path $framesDir '_manifest-all.csv')

$have = 0; $out = @()
$out += '# IST Figma frame index'
$out += ''
$out += "Built $(Get-Date -Format 'yyyy-MM-dd HH:mm') by ``scripts\Build-FigmaIndex.ps1``. File: [IST - FROM SPARK]($base) (view and comment access only). Page: SmartStart Standalone - IN PROGRESS (node 11235:15380)."
$out += ''
$out += 'Each row is one screen frame. **Open** goes to that frame in Figma. **Local** is the exported image in `Docs\figma\frames\` when we have it. A dash means it is not exported yet. See `IST-REGRESSION-STRATEGY.md` section "Figma export, how to finish".'
$out += ''
$sections = $rows | Group-Object section
$total = $rows.Count
foreach ($sec in $sections) { foreach ($r in $sec.Group) { if (Test-Path (Join-Path $framesDir $r.file)) { $have++ } } }
$out += "Frames indexed: **$total**. Images saved locally: **$have**."
$out += ''
foreach ($sec in $sections) {
  $out += "## $($sec.Name) ($($sec.Count))"
  $out += ''
  $out += '| # | Frame | Size | Open | Local |'
  $out += '| --- | --- | --- | --- | --- |'
  foreach ($r in $sec.Group) {
    $nid = $r.nodeId -replace ':','-'
    $local = if (Test-Path (Join-Path $framesDir $r.file)) { '[image](frames/' + ($r.file -replace '\\','/') + ')' } else { '-' }
    $nm = ($r.name -replace '\|','/')
    $out += "| $($r.seq) | $nm | $($r.w) x $($r.h) | [$($r.nodeId)]($base`?node-id=$nid) | $local |"
  }
  $out += ''
}
Set-Content -Path (Join-Path $Root 'Docs\figma\FRAME-INDEX.md') -Value $out -Encoding UTF8
Write-Host "Index written. $total frames, $have images saved."
