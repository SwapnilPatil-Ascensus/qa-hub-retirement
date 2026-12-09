<#
.SYNOPSIS
  Mirrors a Confluence Data Center space to local files (read-only GETs only).

.DESCRIPTION
  Confluence at confluence.ascensus.com is read-only and shuts down 2026-12-31.
  This script saves every page in a space so we can mimic it in SharePoint later.
  For each page it writes:  <slug>.html (rendered body), <slug>.meta.json, and attachments.
  It also writes _index.csv and _index.md (page tree order, with ids and dates).
  No credentials are used or stored. Nothing is written to Confluence.

.EXAMPLE
  .\Export-ConfluenceSpace.ps1 -SpaceKey MTP -OutDir ..\confluence-mirror\MTP
#>
param(
  [string]$SpaceKey = 'MTP',
  [string]$Base = 'https://confluence.ascensus.com',
  [Parameter(Mandatory)][string]$OutDir,
  [switch]$SkipAttachments,
  [int]$MaxAttachmentMB = 25
)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$pagesDir = Join-Path $OutDir 'pages'; $attDir = Join-Path $OutDir 'attachments'
New-Item -ItemType Directory -Force -Path $pagesDir, $attDir | Out-Null

function Get-Json($url) {
  for ($i=0; $i -lt 3; $i++) {
    try { return (Invoke-RestMethod -UseBasicParsing -UseDefaultCredentials -Uri $url -TimeoutSec 60) }
    catch { if ($i -eq 2) { throw }; Start-Sleep -Seconds 2 }
  }
}
function Safe-Name($s, $max=80) {
  $n = ($s -replace '[\\/:*?"<>|\[\]]', '-' -replace '\s+', '-' -replace '-{2,}', '-').Trim('-')
  if ($n.Length -gt $max) { $n = $n.Substring(0,$max).Trim('-') }
  if (-not $n) { $n = 'untitled' }
  $n
}

# 1. list all pages (id, title, ancestors, version)
$all = @(); $start = 0
do {
  $u = "$Base/rest/api/content?spaceKey=$SpaceKey&type=page&limit=100&start=$start&expand=ancestors,version,history"
  $r = Get-Json $u
  $all += $r.results
  $start += $r.size
  Write-Host "listed $($all.Count)"
} while ($r.size -gt 0 -and $r._links.next)
Write-Host "Total pages: $($all.Count)"

$rows = @()
$n = 0
foreach ($p in $all) {
  $n++
  $id = $p.id
  $slug = '{0}-{1}' -f $id, (Safe-Name $p.title)
  $htmlPath = Join-Path $pagesDir "$slug.html"
  $metaPath = Join-Path $pagesDir "$slug.meta.json"
  if (-not (Test-Path $htmlPath)) {
    $full = Get-Json "$Base/rest/api/content/$id`?expand=body.export_view,version,history,ancestors"
    $body = $full.body.export_view.value
    $head = "<!-- source: $Base$($p._links.webui) | id $id | title: $($p.title) | version $($full.version.number) | modified $($full.version.when) by $($full.version.by.displayName) | created $($full.history.createdDate) by $($full.history.createdBy.displayName) -->`n"
    Set-Content -Path $htmlPath -Value ($head + "<h1>$([System.Net.WebUtility]::HtmlEncode($p.title))</h1>`n" + $body) -Encoding UTF8
    $meta = [ordered]@{
      id = $id; title = $p.title; url = "$Base$($p._links.webui)"
      version = $full.version.number; modified = $full.version.when; modifiedBy = $full.version.by.displayName
      created = $full.history.createdDate; createdBy = $full.history.createdBy.displayName
      ancestors = @($full.ancestors | ForEach-Object { $_.title })
    }
    $meta | ConvertTo-Json -Depth 4 | Set-Content -Path $metaPath -Encoding UTF8
  } else {
    $meta = Get-Content $metaPath -Raw | ConvertFrom-Json
  }
  $attCount = 0
  if (-not $SkipAttachments) {
    try {
      $att = Get-Json "$Base/rest/api/content/$id/child/attachment?limit=200"
      foreach ($a in $att.results) {
        $size = [int64]$a.extensions.fileSize
        if ($size -gt ($MaxAttachmentMB*1MB)) { Write-Host "  skip big attachment $($a.title) ($([int]($size/1MB)) MB)"; continue }
        $dir = Join-Path $attDir $id; New-Item -ItemType Directory -Force -Path $dir | Out-Null
        $dest = Join-Path $dir (Safe-Name $a.title 120)
        if (-not (Test-Path $dest)) {
          Invoke-WebRequest -UseBasicParsing -UseDefaultCredentials -Uri ($Base + $a._links.download) -OutFile $dest -TimeoutSec 120
        }
        $attCount++
      }
    } catch { Write-Host "  attachment error on $id : $($_.Exception.Message)" }
  }
  $rows += [pscustomobject]@{
    id = $id; title = $p.title; modified = $meta.modified; modifiedBy = $meta.modifiedBy
    created = $meta.created; createdBy = $meta.createdBy
    path = (($meta.ancestors) -join ' > '); attachments = $attCount; file = "pages/$slug.html"; url = "$Base$($p._links.webui)"
  }
  if ($n % 10 -eq 0) { Write-Host "saved $n / $($all.Count)" }
}
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 -Path (Join-Path $OutDir '_index.csv')
$md = @("# Confluence space $SpaceKey mirror", "", "Mirrored $(Get-Date -Format 'yyyy-MM-dd HH:mm'). $($rows.Count) pages. Source $Base/display/$SpaceKey.", "", "| Page | Path | Modified | By | Att |", "| --- | --- | --- | --- | --- |")
foreach ($r in ($rows | Sort-Object path, title)) {
  $md += "| [$($r.title -replace '\|','/')]($($r.file -replace ' ','%20')) | $($r.path -replace '\|','/') | $(([string]$r.modified).Substring(0,[Math]::Min(10,([string]$r.modified).Length))) | $($r.modifiedBy) | $($r.attachments) |"
}
Set-Content -Path (Join-Path $OutDir '_index.md') -Value $md -Encoding UTF8
Write-Host "DONE. $($rows.Count) pages in $OutDir"
