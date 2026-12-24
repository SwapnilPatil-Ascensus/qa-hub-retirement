#Requires -Version 5.1
<#
  Builds SharePoint-safe sprint index + story evidence HTML (no repo paths).
  Sources: products/ist|doe/releases/<year>/sprint-<n>/stories/*
#>
param(
    [int[]] $Sprints = @(110, 111, 112, 113),
    [int] $Year = 2026,
    [switch] $IncludeStoryPages
)

$ErrorActionPreference = "Stop"
$siteRoot = Split-Path $PSScriptRoot -Parent
$hubRoot = (Resolve-Path (Join-Path $siteRoot "..\..\..")).Path
if (-not (Test-Path (Join-Path $hubRoot "products"))) { throw "QA Hub root not found at $hubRoot" }
$outRoot = Join-Path $siteRoot "pages\sprint-evidence\$Year"
$TfsWorkItemBase = "https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit"
if (Test-Path $outRoot) { Remove-Item $outRoot -Recurse -Force }
New-Item -ItemType Directory -Path $outRoot -Force | Out-Null

function Get-StoryFolders {
    param([int] $Sprint, [int] $Year)
    $list = @()
    foreach ($prod in @("ist", "doe", "logrocket")) {
        $base = Join-Path $hubRoot "products\$prod\releases\$Year\sprint-$Sprint\stories"
        if (-not (Test-Path $base)) { continue }
        Get-ChildItem $base -Directory | ForEach-Object {
            $list += [pscustomobject]@{ Product = $prod.ToUpper(); Path = $_.FullName; Slug = $_.Name }
        }
    }
    $list | Sort-Object Slug
}

function Get-StoryIdFromSlug { param([string]$Slug) if ($Slug -match '^(\d{6})') { return $Matches[1] } return $null }

function ConvertTo-SafeHtml { param([string]$t) [System.Net.WebUtility]::HtmlEncode($t) }

function New-StoryEvidencePage {
    param($Story, [string] $OutDir, [string] $RelEvidencePrefix)
    $tcPath = Join-Path $Story.Path "test-cases.md"
    if (-not (Test-Path $tcPath)) { return $null }
    $id = Get-StoryIdFromSlug $Story.Slug
    if (-not $id) { return $null }
    $title = ($Story.Slug -replace "^\d+-", "") -replace '-', ' '
    $tc = Get-Content $tcPath -Raw
    $evSrc = Join-Path $Story.Path "evidence"
    $evDest = Join-Path $OutDir "evidence\$id"
    if (Test-Path $evSrc) {
        New-Item -ItemType Directory -Path $evDest -Force | Out-Null
        Get-ChildItem $evSrc -Filter "*.png" -File | ForEach-Object {
            Copy-Item $_.FullName (Join-Path $evDest $_.Name) -Force
        }
    }
    $imgs = @{}
    if (Test-Path $evDest) {
        Get-ChildItem $evDest -Filter "*.png" | ForEach-Object { $imgs[$_.Name] = "evidence/$id/$($_.Name)" }
    }
    $body = @()
    $body += "<h2>Story $id</h2>"
    $body += "<p><strong>Product:</strong> $($Story.Product) · <strong>TFS:</strong> <a href=`"$TfsWorkItemBase/$id`">$id</a></p>"
    $body += "<p class=`"note`">QA environment only. Screenshots are masked; no portal tokens on this page.</p>"
    $sections = [regex]::Split($tc, '(?=## TC-)')
    foreach ($sec in $sections) {
        if ($sec -notmatch '^## (TC-\d+-\d+)') { continue }
        $body += "<article class=`"case`"><h3>$($Matches[1])</h3>"
        $plain = $sec -replace 'evidence/', ''
        $plain = $plain -replace '\*\*([^*\r\n]+)\*\*', '{{B:$1}}'
        $esc = (ConvertTo-SafeHtml $plain) -replace "`r?`n", "<br/>"
        $esc = $esc -replace '\{\{B:([^}]+)\}\}', '<strong>$1</strong>'
        $body += "<div class=`"steps`">$esc</div>"
        foreach ($kv in $imgs.GetEnumerator()) {
            if ($sec -match [regex]::Escape($kv.Key)) {
                $body += "<figure><img src=`"$($kv.Value)`" alt=`"Evidence $($kv.Key)`" loading=`"lazy`"/><figcaption>$($kv.Key)</figcaption></figure>"
            }
        }
        $body += "</article>"
    }
    $attached = @{}
    foreach ($m in [regex]::Matches($tc, 'evidence/([A-Za-z0-9_.-]+\.png)')) {
        $fn = $m.Groups[1].Value
        if ($imgs.ContainsKey($fn) -and -not $attached[$fn]) {
            $body += "<figure><img src=`"$($imgs[$fn])`" alt=`"$fn`" loading=`"lazy`"/><figcaption>$fn</figcaption></figure>"
            $attached[$fn] = $true
        }
    }
    $fileName = "$id-" + (($title.Substring(0, [Math]::Min(40, $title.Length)) -replace '[^a-zA-Z0-9]+','-').Trim('-')) + ".html"
    $html = Get-PageShell -Title "Sprint evidence — $id" -Body ($body -join "`n") -BackHref "Sprint-$($Story.Sprint)-Index.html" -DepthFromStaging 3
    $outPath = Join-Path $OutDir $fileName
    [System.IO.File]::WriteAllText($outPath, $html, (New-Object System.Text.UTF8Encoding $false))
    return $fileName
}

function Get-PageShell {
    param([string]$Title, [string]$Body, [string]$BackHref, [int]$DepthFromStaging = 3)
    $up = if ($DepthFromStaging -le 0) { "." } else { (@("..") * $DepthFromStaging) -join "/" }
    $hub = "$up/00 - Start Here"
    $guide = "$up/01 - QA Guides"
    @"
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8"/><meta name="viewport" content="width=device-width, initial-scale=1"/>
<title>$Title</title>
<style>
:root{--bg:#fbf8ef;--card:#fffdf8;--ink:#1c2430;--line:#d9d0bc;--nav:#17324d;--blue:#1d4f82;--muted:#3e4a5a}
body{margin:0;background:var(--bg);font-family:Verdana,"Segoe UI",sans-serif;font-size:17px;line-height:1.65;color:var(--ink)}
.wrap{max-width:980px;margin:0 auto;padding:18px 16px 48px}a{color:var(--blue)}
.top{background:var(--nav);color:#f4f7fb;padding:18px 16px} h1{font-size:26px;margin:0}
.nav{margin:14px 0;display:flex;flex-wrap:wrap;gap:8px}
.nav a{font-size:14px;padding:6px 12px;background:#efe8d6;border-radius:8px;text-decoration:none;color:var(--ink)}
.case{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:14px;margin:14px 0}
.case img{max-width:100%;height:auto;border:1px solid var(--line);border-radius:8px}
.note{font-size:15px;color:var(--muted)} figure{margin:12px 0}
.meta{font-size:14px;color:var(--muted);margin-top:20px;border-top:1px solid var(--line);padding-top:12px}
table{width:100%;border-collapse:collapse;background:var(--card);font-size:15px}
th,td{padding:8px 10px;border-bottom:1px solid var(--line);text-align:left} th{background:#efe8d6}
</style>
</head>
<body>
<header class="top"><div class="wrap"><p style="margin:0;font-size:13px;color:#c5d4e4">Team Ravens · Sprint evidence</p>
<h1>$Title</h1></div></header>
<div class="wrap">
<nav class="nav">
<a href="$BackHref">← Back</a>
<a href="$hub/QA-Home.html">QA Home</a>
<a href="$hub/Application-Home.html">Application Home</a>
<a href="$guide/QA-Sprint-Release-Evidence.html">Sprint guide</a>
<a href="$up/03 - Sprint QA Evidence/2026/Sprint-Evidence-Home.html">All sprints</a>
</nav>
$Body
<p class="meta"><strong>Author:</strong> Swapnil Patil · Team Ravens · Generated for SharePoint — no internal tool paths.</p>
</div>
</body>
</html>
"@
}

foreach ($sp in $Sprints) {
    $spName = "Sprint-$sp"
    $outDir = Join-Path $outRoot $spName
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
    $stories = Get-StoryFolders -Sprint $sp -Year $Year
    $rows = @()
    $storyPages = @()
    foreach ($st in $stories) {
        $id = Get-StoryIdFromSlug $st.Slug
        if (-not $id) { continue }
        $st | Add-Member -NotePropertyName Sprint -NotePropertyValue $sp -Force
        $page = $null
        if ($IncludeStoryPages) {
            $page = New-StoryEvidencePage -Story $st -OutDir $outDir -RelEvidencePrefix ""
        }
        $note = if ($page) { "Proof pack" } elseif (Test-Path (Join-Path $st.Path "test-cases.md")) { "Pending publish" } else { "—" }
        $proofCell = if ($page) { "<a href=`"$page`">$note</a>" } else { $note }
        $tfsCell = "<a href=`"$TfsWorkItemBase/$id`">$id</a>"
        $rows += "<tr><td>$($st.Product)</td><td>$tfsCell</td><td>$(ConvertTo-SafeHtml ($st.Slug -replace '^\d+-',''))</td><td>$proofCell</td></tr>"
    }
    $indexBody = @"
<h2>Sprint $sp ($Year) — QA evidence index</h2>
<p>Evergreen regression stays in <a href="https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&amp;suiteId=910113">TFS plan 910112</a>. This folder is <strong>sprint-specific proof</strong> (cases + screenshots).</p>
<table><thead><tr><th>Product</th><th>TFS</th><th>Story</th><th>SharePoint proof</th></tr></thead><tbody>
$($rows -join "`n")
</tbody></table>
"@
    $indexHtml = Get-PageShell -Title "Sprint $sp evidence index" -Body $indexBody -BackHref "../Sprint-Evidence-Home.html" -DepthFromStaging 3
    [System.IO.File]::WriteAllText((Join-Path $outDir "Sprint-$sp-Index.html"), $indexHtml, (New-Object System.Text.UTF8Encoding $false))
    Write-Host "Built $spName index ($($stories.Count) stories)"
}

$homeBody = @"
<p class="note">Story proof packs (steps + screenshots). Evergreen regression: <a href="https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&amp;suiteId=910113">TFS 910112</a>.</p>
<div class="dash">
<a class="tile" href="Sprint-113/Sprint-113-Index.html"><strong>Sprint 113</strong><span>Current</span></a>
<a class="tile" href="Sprint-112/Sprint-112-Index.html"><strong>Sprint 112</strong></a>
<a class="tile" href="Sprint-111/Sprint-111-Index.html"><strong>Sprint 111</strong></a>
<a class="tile" href="Sprint-110/Sprint-110-Index.html"><strong>Sprint 110</strong></a>
</div>
"@
$homeHtml = Get-PageShell -Title "Sprint evidence — 2026" -Body $homeBody -BackHref "../../01 - QA Guides/QA-Sprint-Release-Evidence.html" -DepthFromStaging 2
$homeHtml = $homeHtml -replace '</style>', @"
.dash{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:12px;margin:16px 0}
.tile{display:block;padding:16px;border-radius:12px;border:1px solid var(--line);background:var(--card);text-decoration:none;color:var(--ink)}
.tile strong{display:block;font-size:20px}.tile span{font-size:14px;color:var(--muted)}
</style>
"@
[System.IO.File]::WriteAllText((Join-Path $outRoot "Sprint-Evidence-Home.html"), $homeHtml, (New-Object System.Text.UTF8Encoding $false))
Write-Host "Done: $outRoot"