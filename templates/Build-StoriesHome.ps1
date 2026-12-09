<#
.SYNOPSIS
  Scans stories across QA Hub (or a single repo), merges lifecycle status (Current vs Archived),
  updates hub-data/stories-catalog.json, and generates the calm Launchpad + Collapsible Stories Homepage HTML.

.EXAMPLE
  .\Build-StoriesHome.ps1
#>
param(
  [string]$RootDir = '',
  [string]$OutHtml = '',
  [string]$ProductFilter = ''
)
$ErrorActionPreference = 'Stop'

if (-not $RootDir) {
  $p1 = Split-Path -Parent $PSScriptRoot
  if (Test-Path (Join-Path $p1 'hub.config.json')) { $RootDir = $p1 }
  elseif (Test-Path (Join-Path $PSScriptRoot 'hub.config.json')) { $RootDir = $PSScriptRoot }
  else { $RootDir = $p1 }
}
$RootDir = [IO.Path]::GetFullPath($RootDir)
$isHub = Test-Path (Join-Path $RootDir 'hub.config.json')
if (-not $OutHtml) { $OutHtml = Join-Path $RootDir $(if ($isHub) { 'stories-home.html' } else { 'index.html' }) }

$statusFile = if ($isHub) { Join-Path $RootDir 'hub-data\story-status.json' } else { Join-Path $RootDir 'story-status.json' }
$statusMap = @{}
if (Test-Path $statusFile) {
  $raw = Get-Content $statusFile -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($prop in $raw.PSObject.Properties) { $statusMap[$prop.Name] = $prop.Value }
}

function Esc([string]$s) { if ($null -eq $s) { return '' }; [System.Net.WebUtility]::HtmlEncode($s) }

function Get-StoryRoots {
  $list = @()
  if ($isHub) {
    foreach ($pair in @(@{ p='DOE'; d=(Join-Path $RootDir 'products\doe') }, @{ p='IST'; d=(Join-Path $RootDir 'products\ist') }, @{ p='LogRocket'; d=(Join-Path $RootDir 'products\logrocket') })) {
      if (Test-Path (Join-Path $pair.d 'releases')) { $list += $pair }
    }
  } else {
    $pname = if ($ProductFilter) { $ProductFilter } elseif ($RootDir -match 'IST') { 'IST' } elseif ($RootDir -match 'logPocket') { 'LogRocket' } else { 'DOE' }
    if (Test-Path (Join-Path $RootDir 'releases')) { $list += @{ p=$pname; d=$RootDir } }
  }
  return $list
}

function Pick-PrimaryFile($files, [string[]]$patterns) {
  foreach ($pat in $patterns) {
    $hit = $files | Where-Object { $_.Name -match $pat } | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($hit) { return $hit }
  }
  return $null
}

$entries = New-Object System.Collections.Generic.List[object]
foreach ($sr in (Get-StoryRoots)) {
  $relRoot = Join-Path $sr.d 'releases'
  $dirs = Get-ChildItem $relRoot -Recurse -Directory -Depth 3 -ErrorAction SilentlyContinue |
    Where-Object { $_.Parent.Name -eq 'stories' -or ($_.Parent.Name -like 'sprint-*' -and $_.Name -ne 'stories') }
  foreach ($dir in $dirs) {
    $full = $dir.FullName
    $folder = $dir.Name
    $storyKey = if ($folder -match '^(\d+)-') { $Matches[1] } else { $folder }
    $sprintDir = if ($dir.Parent.Name -eq 'stories') { $dir.Parent.Parent } else { $dir.Parent }
    $yearDir = $sprintDir.Parent
    $sprintNum = if ($sprintDir.Name -match 'sprint-(\d+)') { "Sprint $($Matches[1])" } else { $sprintDir.Name }

    $meta = if ($statusMap.ContainsKey($storyKey)) { $statusMap[$storyKey] } elseif ($statusMap.ContainsKey($folder)) { $statusMap[$folder] } else { $null }

    $readmePath = Join-Path $full 'README.md'
    $readmeTitle = $folder
    $readmeSummary = ''
    if (Test-Path $readmePath) {
      $lines = [IO.File]::ReadAllLines($readmePath, [Text.Encoding]::UTF8)
      $h1 = $lines | Where-Object { $_ -match '^#\s+' } | Select-Object -First 1
      if ($h1) { $readmeTitle = ($h1 -replace '^#\s+', '').Trim() }
      $bodyLines = $lines | Where-Object { $_ -and $_ -notmatch '^#' -and $_ -notmatch '^\|' -and $_ -notmatch '^---' -and $_ -notmatch '^>' }
      if ($bodyLines) {
        $joined = ($bodyLines | Select-Object -First 3) -join ' '
        if ($joined.Length -gt 240) { $joined = $joined.Substring(0, 237) + '...' }
        $readmeSummary = $joined
      }
    }

    $allFiles = @(Get-ChildItem $full -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notmatch '\\archive\\|\\source\\' })
    $allHtml = @($allFiles | Where-Object { $_.Extension -eq '.html' -and $_.FullName -notmatch '\\evidence\\' })
    $allDocx = @($allFiles | Where-Object { $_.Extension -eq '.docx' })

    $reportHtml = Pick-PrimaryFile $allHtml @('-QA-Report\.html$', '^story-report\.html$', 'day-of\.html$', 'Coverage-and-Results.*\.html$', 'revalidation-report\.html$', 'RESULT-.*\.html$', 'QA-Report\.html$')
    if (-not $reportHtml) { $reportHtml = $allHtml | Where-Object { $_.Name -notmatch 'comment|ado-comment|PAYLOADS|STEPS' } | Sort-Object LastWriteTime -Descending | Select-Object -First 1 }
    $reportDocx = Pick-PrimaryFile $allDocx @('-QA-Report\.docx$', 'qa-summary\.docx$', 'revalidation\.docx$', 'Coverage-and-Results.*\.docx$')
    if (-not $reportDocx) { $reportDocx = $allDocx | Sort-Object LastWriteTime -Descending | Select-Object -First 1 }
    $commentHtml = Pick-PrimaryFile $allHtml @('tfs-comment\.html$', 'ado-comment.*\.html$', '^\d{6}-.*\.html$')

    $evCount = 0
    $evDir = Join-Path $full 'evidence'
    if (Test-Path $evDir) { $evCount = @(Get-ChildItem $evDir -Recurse -File -ErrorAction SilentlyContinue).Count }

    $minD = if ($allFiles.Count -gt 0) { ($allFiles | Sort-Object LastWriteTime | Select-Object -First 1).LastWriteTime.ToString('yyyy-MM-dd') } else { $dir.CreationTime.ToString('yyyy-MM-dd') }
    $maxD = if ($allFiles.Count -gt 0) { ($allFiles | Sort-Object LastWriteTime -Descending | Select-Object -First 1).LastWriteTime.ToString('yyyy-MM-dd') } else { $dir.LastWriteTime.ToString('yyyy-MM-dd') }

    $relPath = $full.Substring($RootDir.Length).TrimStart('\') -replace '\\', '/'
    $prodRootRel = $full.Substring($sr.d.Length).TrimStart('\') -replace '\\', '/'
    $toRel = { param($f) if ($f) { $f.FullName.Substring($RootDir.Length).TrimStart('\') -replace '\\', '/' } else { '' } }

    $title = if ($meta -and $meta.title) { [string]$meta.title } else { $readmeTitle }
    $summary = if ($meta -and $meta.summary) { [string]$meta.summary } else { $readmeSummary }
    $product = if ($meta -and $meta.product) { [string]$meta.product } else { $sr.p }
    $sprint = if ($meta -and $meta.sprint) { [string]$meta.sprint } else { $sprintNum }
    $created = if ($meta -and $meta.created) { [string]$meta.created } else { $minD }
    $lastTested = if ($meta -and $meta.lastTested) { [string]$meta.lastTested } else { $maxD }
    $verdict = if ($meta -and $meta.verdict) { [string]$meta.verdict } else { 'IN PROGRESS' }
    $verdictNote = if ($meta -and $meta.verdictNote) { [string]$meta.verdictNote } else { '' }
    $archived = if ($meta -and $null -ne $meta.archived) { [bool]$meta.archived } else { $false }
    $archivedAt = if ($meta -and $meta.archivedAt) { [string]$meta.archivedAt } else { '' }
    $archiveNote = if ($meta -and $meta.archiveNote) { [string]$meta.archiveNote } else { '' }
    $inProduction = if ($meta -and $null -ne $meta.inProduction) { [bool]$meta.inProduction } else { $false }
    $inProductionAt = if ($meta -and $meta.inProductionAt) { [string]$meta.inProductionAt } else { '' }

    $entries.Add([pscustomobject]@{
      key         = $storyKey
      taskId      = if ($meta -and $meta.taskId) { [string]$meta.taskId } else { '' }
      folder      = $folder
      product     = $product
      prodId      = $sr.p.ToLower()
      year        = $yearDir.Name
      sprint      = $sprint
      title       = $title
      summary     = $summary
      created     = $created
      lastTested  = $lastTested
      verdict     = $verdict
      verdictNote = $verdictNote
      archived    = $archived
      archivedAt  = $archivedAt
      archiveNote = $archiveNote
      inProduction = $inProduction
      inProductionAt = $inProductionAt
      path        = $relPath
      prodRelPath = $prodRootRel
      reportHtml  = (& $toRel $reportHtml)
      reportDocx  = (& $toRel $reportDocx)
      commentHtml = (& $toRel $commentHtml)
      readme      = $(if (Test-Path $readmePath) { (& $toRel (Get-Item $readmePath)) } else { '' })
      evidence    = $evCount
      allHtmls    = @($allHtml | ForEach-Object { [pscustomobject]@{ name=$_.Name; path=(& $toRel $_) } })
      allDocxs    = @($allDocx | ForEach-Object { [pscustomobject]@{ name=$_.Name; path=(& $toRel $_) } })
    })
  }
}

# Status-only stories (no folder yet) — still show on home when marked In Production / archived
$seenKeys = @{}
foreach ($e in $entries) { $seenKeys[$e.key] = $true }
foreach ($kv in $statusMap.GetEnumerator()) {
  $k = [string]$kv.Key
  if ($seenKeys.ContainsKey($k)) { continue }
  if ($k -match '^(prod-checkout|TrakIT)') { continue }
  $meta = $kv.Value
  if (-not $meta) { continue }
  $inProduction = if ($null -ne $meta.inProduction) { [bool]$meta.inProduction } else { $false }
  $archived = if ($null -ne $meta.archived) { [bool]$meta.archived } else { $false }
  if (-not $inProduction -and -not $archived) { continue }
  $entries.Add([pscustomobject]@{
    key = $k
    taskId = if ($meta.taskId) { [string]$meta.taskId } else { '' }
    folder = $k
    product = if ($meta.product) { [string]$meta.product } else { 'IST' }
    prodId = ''
    year = if ($meta.year) { [string]$meta.year } else { '2026' }
    sprint = if ($meta.sprint) { [string]$meta.sprint } else { '' }
    title = if ($meta.title) { [string]$meta.title } else { $k }
    summary = if ($meta.summary) { [string]$meta.summary } else { '' }
    created = if ($meta.created) { [string]$meta.created } else { '' }
    lastTested = if ($meta.lastTested) { [string]$meta.lastTested } else { '' }
    verdict = if ($meta.verdict) { [string]$meta.verdict } else { 'IN PRODUCTION' }
    verdictNote = if ($meta.verdictNote) { [string]$meta.verdictNote } else { '' }
    archived = $archived
    archivedAt = if ($meta.archivedAt) { [string]$meta.archivedAt } else { '' }
    archiveNote = if ($meta.archiveNote) { [string]$meta.archiveNote } else { '' }
    inProduction = $inProduction
    inProductionAt = if ($meta.inProductionAt) { [string]$meta.inProductionAt } else { '' }
    path = ''
    prodRelPath = ''
    reportHtml = ''
    reportDocx = ''
    commentHtml = ''
    readme = ''
    evidence = 0
    allHtmls = @()
    allDocxs = @()
  })
}

$sorted = @($entries | Sort-Object @{e={$_.lastTested};Descending=$true}, @{e={$_.key};Descending=$true})
if ($isHub) {
  $catPath = Join-Path $RootDir 'hub-data\stories-catalog.json'
  [IO.File]::WriteAllText($catPath, ($sorted | ConvertTo-Json -Depth 6), (New-Object Text.UTF8Encoding($false)))
  Write-Host "Wrote catalog: $catPath ($($sorted.Count) items)"
}

$jsonData = ($sorted | ConvertTo-Json -Depth 6).Replace('</', '<\/')
$genDate = (Get-Date).ToString('yyyy-MM-dd HH:mm')
$repoTitle = if ($isHub) { 'QA Hub — Bookmark Launchpad & Stories' } else { "$(Split-Path -Leaf $RootDir) — Stories Launchpad" }

$htmlTemplate = @'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__</title>
<style>
  :root {
    --bg:#fbf8ef; --surface:#fffdf7; --soft:#f3eedd; --ink:#1e2533; --muted:#4b5563; --line:#d9d1bc;
    --navy:#16304b; --accent:#1d4ed8; --green:#1e7348; --green-bg:#dff3e8; --amber:#92400e; --amber-bg:#fef3c7;
    --pass-bg:#dcfce7; --pass-fg:#166534; --fail-bg:#fee2e2; --fail-fg:#991b1b;
    --obs-bg:#fef3c7; --obs-fg:#92400e; --prog-bg:#dbeafe; --prog-fg:#1e3a8a; --nr-bg:#e5e7eb; --nr-fg:#374151;
  }
  body.crisp { --bg:#f3f6fa; --surface:#ffffff; --soft:#e6ecf3; --line:#cfd8e3; }
  * { box-sizing:border-box; }
  body { margin:0; background:var(--bg); color:var(--ink); font-family:Verdana,"Segoe UI",Tahoma,sans-serif; font-size:17px; line-height:1.7; letter-spacing:0.015em; }
  header.hero { background:linear-gradient(135deg,#142b44 0%,#234d76 100%); color:#fff; padding:26px 28px; border-bottom:4px solid #38bdf8; }
  .hero-in { max-width:1180px; margin:0 auto; display:flex; flex-wrap:wrap; gap:18px; justify-content:space-between; align-items:center; }
  .hero h1 { margin:0 0 6px; font-size:27px; }
  .hero p { margin:0; color:#d8e5f3; font-size:14.5px; max-width:62ch; }
  main { max-width:1180px; margin:0 auto; padding:24px 22px 72px; }

  .launch-panel { background:var(--surface); border:2px solid var(--line); border-radius:18px; padding:22px 24px; margin-bottom:20px; box-shadow:0 4px 16px rgba(22,48,75,0.07); }
  .status-row { display:flex; flex-wrap:wrap; gap:10px; align-items:center; justify-content:space-between; margin-bottom:16px; }
  .pill { display:inline-flex; align-items:center; gap:7px; padding:5px 13px; border-radius:999px; font-size:13px; font-weight:700; border:1px solid var(--line); background:var(--soft); }
  .pill.on { background:var(--green-bg); color:var(--green); border-color:#8fd4ae; }
  .pill.off { background:var(--amber-bg); color:var(--amber); border-color:#f4c76b; }
  .pill.info { background:#e7f0fa; color:#1e40af; border-color:#a5c7ee; }

  .big-actions { display:flex; flex-wrap:wrap; gap:12px; align-items:center; margin-bottom:16px; }
  button, a.btn { font:inherit; font-size:15px; font-weight:700; padding:11px 20px; border-radius:11px; border:2px solid var(--navy); background:#fff; color:var(--navy); cursor:pointer; text-decoration:none; display:inline-flex; align-items:center; gap:8px; transition:transform .12s, box-shadow .12s, background .12s; }
  button:hover, a.btn:hover { background:#eff6ff; transform:translateY(-1px); box-shadow:0 3px 10px rgba(22,48,75,.14); }
  a.btn.run, button.run { background:var(--green); border-color:var(--green); color:#fff; font-size:16px; padding:13px 24px; }
  a.btn.run:hover { background:#165b38; }
  a.btn.pri, button.pri { background:var(--navy); border-color:var(--navy); color:#fff; font-size:16px; padding:13px 24px; }
  a.btn.pri:hover { background:#234d76; }
  a.btn.sm, button.sm { font-size:13.5px; padding:7px 13px; border-width:1.5px; border-radius:9px; }

  .jump-row { display:flex; flex-wrap:wrap; gap:8px; padding-top:14px; border-top:1.5px dashed var(--line); }
  .stats { display:grid; grid-template-columns:repeat(auto-fit,minmax(130px,1fr)); gap:12px; margin:16px 0 20px; }
  .stat { background:var(--surface); border:1.5px solid var(--line); border-radius:14px; padding:13px 16px; }
  .stat .n { font-size:26px; font-weight:800; color:var(--navy); line-height:1.2; }
  .stat .l { font-size:13px; color:var(--muted); margin-top:3px; }

  /* Collapsible Stories Drawer (Closed by Default!) */
  details.drawer { background:var(--surface); border:2px solid var(--line); border-radius:16px; margin-bottom:18px; overflow:hidden; box-shadow:0 2px 10px rgba(22,48,75,0.05); }
  details.drawer > summary {
    padding:16px 22px; font-size:18px; font-weight:700; color:var(--navy); cursor:pointer;
    background:var(--soft); list-style:none; display:flex; flex-wrap:wrap; align-items:center; justify-content:space-between; gap:10px;
  }
  details.drawer > summary::-webkit-details-marker { display:none; }
  details.drawer > summary::after { content:"+ Expand Stories"; font-size:14px; color:var(--accent); }
  details.drawer[open] > summary::after { content:"− Collapse Stories"; }
  .drawer-body { padding:18px 22px 24px; border-top:1.5px solid var(--line); }

  .bar { background:var(--bg); border:1.5px solid var(--line); border-radius:12px; padding:12px 14px; margin-bottom:16px; display:flex; flex-wrap:wrap; gap:12px; align-items:center; justify-content:space-between; }
  .tabs { display:flex; gap:8px; }
  .tabbtn { padding:8px 16px; border-radius:9px; border:2px solid var(--line); background:#fff; font-weight:700; cursor:pointer; font-size:14.5px; color:var(--ink); }
  .tabbtn.active { background:var(--navy); color:#fff; border-color:var(--navy); }
  .filters { display:flex; flex-wrap:wrap; gap:8px; align-items:center; }
  input[type=search], select { font:inherit; font-size:14px; padding:8px 11px; border:1.5px solid var(--line); border-radius:8px; background:#fff; color:var(--ink); }
  .story-jump { background:var(--surface); border:2px solid var(--navy); border-radius:14px; padding:14px 16px; margin:4px 0 18px; display:flex; flex-wrap:wrap; gap:10px; align-items:center; box-shadow:0 2px 10px rgba(22,48,75,0.06); }
  .story-jump label { font-weight:700; color:var(--navy); font-size:14.5px; }
  .story-jump input[type=search] { flex:1 1 260px; min-width:200px; font-size:15px; padding:10px 12px; border:2px solid var(--navy); }
  .story-jump .hint { flex:1 1 100%; font-size:12.5px; color:var(--muted); margin:0; }
  .cards { display:grid; grid-template-columns:repeat(auto-fill,minmax(350px,1fr)); gap:16px; }
  .card { background:#fff; border:1.5px solid var(--line); border-radius:14px; padding:16px 18px; display:flex; flex-direction:column; gap:10px; }
  .card-top { display:flex; flex-wrap:wrap; gap:6px; align-items:center; justify-content:space-between; }
  .badge { display:inline-block; padding:2px 10px; border-radius:999px; font-size:12px; font-weight:700; }
  .v-PASS { background:var(--pass-bg); color:var(--pass-fg); }
  .v-FAIL { background:var(--fail-bg); color:var(--fail-fg); }
  .v-OBS { background:var(--obs-bg); color:var(--obs-fg); }
  .v-INPROGRESS { background:var(--prog-bg); color:var(--prog-fg); }
  .v-NOTRUN { background:var(--nr-bg); color:var(--nr-fg); }
  /* Distinct from PASS green / OBS amber / INFO blue — copper/rust for live PRO */
  .v-INPRODUCTION { background:#ffedd5; color:#9a3412; border:1px solid #ea580c; }
  .tabbtn.pro-tab.active { background:#9a3412; border-color:#9a3412; color:#fff; }
  .card.pro-live { border-color:#fdba74; background:linear-gradient(180deg,#fff7ed 0%,#ffffff 42%); box-shadow:inset 4px 0 0 #ea580c; }
  .card.pro-live h2 { font-size:15px; }
  .card.pro-live p.sum { font-size:13px; color:#7c2d12; }
  .card.compact .dates, .card.compact .note-line { display:none; }
  .prod { background:#e0f2fe; color:#075985; }
  .sp { background:#f3e8ff; color:#6b21a8; }
  .card h2 { margin:0; font-size:16.5px; color:var(--navy); line-height:1.35; }
  .card p.sum { margin:0; font-size:14px; color:#334155; }
  .dates { font-size:12.5px; color:var(--muted); display:flex; flex-wrap:wrap; gap:12px; background:#faf8f3; border-radius:8px; padding:6px 10px; }
  .actions { display:flex; flex-wrap:wrap; gap:7px; margin-top:auto; padding-top:4px; }
  .note-banner { background:#fffbeb; border:1.5px solid #fcd34d; border-radius:10px; padding:10px 14px; font-size:13.5px; margin-bottom:14px; }
  code { background:var(--soft); border:1px solid var(--line); padding:1px 6px; border-radius:5px; font-family:Consolas,monospace; font-size:0.88em; }
</style>
</head>
<body>
<header class="hero">
  <div class="hero-in">
    <div>
      <h1>__TITLE__</h1>
      <p>Bookmark this page in Chrome or Edge. Start QA Hub in one click, jump straight to any tool, or expand Stories below when needed. QA only (Non-PROD) · Press <b>Ctrl+Shift+U</b> in Edge for Read Aloud.</p>
    </div>
    <div aria-hidden="true">
      <button class="sm" onclick="document.body.classList.toggle('crisp')">Warm Cream / Crisp Theme</button>
    </div>
  </div>
</header>

<main>
  <article>
    <section class="launch-panel">
      <div class="status-row">
        <div id="srv-status"><span class="pill info">Checking QA Hub server (qahub.localhost &amp; ports 5090–5095)...</span></div>
        <div id="srv-urls" class="status-row" style="margin:0;gap:8px"></div>
      </div>

      <div class="big-actions" aria-hidden="true">
        <a class="btn run" id="btn-start-app" href="qahub://start" onclick="handleStartClick()">&#9654; Run / Start QA Hub App</a>
        <a class="btn pri" id="btn-open-hub" href="http://localhost:5090/" target="_blank" rel="noopener">Open QA Hub App</a>
        <a class="btn sm" href="qahub://setup-domain" title="One-time Administrator setup so http://qahub.localhost/ works">Enable http://qahub.localhost/ (Admin Once)</a>
        <a class="btn sm" href="qahub://stop" onclick="handleStopClick()">Stop App</a>
      </div>

      <div id="launch-msg" class="note-banner" style="display:none"></div>

      <div class="jump-row" aria-hidden="true">
        <strong style="font-size:14px;align-self:center;margin-right:4px">Quick Open:</strong>
        <a class="btn sm jump-link" data-hash="#/home" href="http://localhost:5090/#/home" target="_blank">Home</a>
        <a class="btn sm jump-link" data-hash="#/doe/overview" href="http://localhost:5090/#/doe/overview" target="_blank">DOE Hub</a>
        <a class="btn sm jump-link" data-hash="#/ist/overview" href="http://localhost:5090/#/ist/overview" target="_blank">IST Hub</a>
        <a class="btn sm jump-link" data-hash="#/ist/combos" href="http://localhost:5090/#/ist/combos" target="_blank">IST Make QA Link</a>
        <a class="btn sm jump-link" data-hash="#/logrocket/overview" href="http://localhost:5090/#/logrocket/overview" target="_blank">LogRocket</a>
        <a class="btn sm jump-link" data-hash="#/systems" href="http://localhost:5090/#/systems" target="_blank">Systems, APIs &amp; DBs</a>
        <a class="btn sm jump-link" data-hash="#/recordings" href="http://localhost:5090/#/recordings" target="_blank">Recordings &amp; Gaps</a>
        <a class="btn sm jump-link" data-hash="#/access" href="http://localhost:5090/#/access" target="_blank">Bookmarks &amp; Logins</a>
        <a class="btn sm jump-link" data-hash="#/standards/blueprint" href="http://localhost:5090/#/standards/blueprint" target="_blank">Agents &amp; AI Rebuild</a>
      </div>
    </section>

    <section class="stats" id="stats"></section>

    <section class="story-jump" aria-label="Find a story by ID">
      <label for="jumpQ">Find story</label>
      <input type="search" id="jumpQ" placeholder="Type story or task ID (e.g. 895865) or title words..." autocomplete="off" onkeydown="if(event.key==='Enter'){event.preventDefault();jumpToStory(true);}">
      <button class="btn pri sm" type="button" onclick="jumpToStory(true)">Open report</button>
      <button class="btn sm" type="button" onclick="jumpToStory(false)">Show in list</button>
      <p class="hint">Always visible. Enter a story ID and press <b>Open report</b> (or Enter) to jump straight to the HTML report. <b>Show in list</b> expands Stories and filters.</p>
    </section>

    <!-- Collapsed by default so homepage stays calm and clean -->
    <details class="drawer" id="stories-drawer">
      <summary>
        <span>Stories (<span id="sumCur">0</span> Current · <span id="sumPro">0</span> In Production · <span id="sumArc">0</span> Archived)</span>
      </summary>
      <div class="drawer-body">
        <div class="bar">
          <div class="tabs" role="tablist">
            <button class="tabbtn active" id="tabCurrent" onclick="setTab('current')">Current (<span id="cntCur">0</span>)</button>
            <button class="tabbtn pro-tab" id="tabPro" onclick="setTab('pro')">In Production (<span id="cntPro">0</span>)</button>
            <button class="tabbtn" id="tabArchived" onclick="setTab('archived')">Archived (<span id="cntArc">0</span>)</button>
          </div>
          <div class="filters">
            <input type="search" id="q" placeholder="Search ID, title..." oninput="renderStories()">
            <select id="prodSel" onchange="renderStories()"><option value="">All Products</option></select>
            <select id="verdictSel" onchange="renderStories()">
              <option value="">All Verdicts</option>
              <option value="PASS">PASS</option>
              <option value="FAIL">FAIL</option>
              <option value="OBS">OBS</option>
              <option value="IN PROGRESS">IN PROGRESS</option>
              <option value="IN PRODUCTION">IN PRODUCTION</option>
              <option value="NOT RUN">NOT RUN</option>
            </select>
          </div>
        </div>
        <div id="syncNote" class="note-banner" style="display:none"></div>
        <section class="cards" id="grid"></section>
      </div>
    </details>

    <details class="drawer">
      <summary><span>How One-Click Launch &amp; Custom Domain (qahub.localhost) Work</span></summary>
      <div class="drawer-body">
        <ul>
          <li><strong>Run / Start QA Hub App:</strong> Uses the registered Windows URL handler (<code>qahub://start</code>) to start <code>Start-QaHub.ps1</code>, stop any stale QA Hub process cleanly, pick the next open port in <code>5090–5095</code>, and bind <code>http://qahub.localhost/</code>. First time in Chrome/Edge, tick <em>"Always allow..."</em> when prompted.</li>
          <li><strong>Enable http://qahub.localhost/:</strong> Click <strong>Enable http://qahub.localhost/ (Admin Once)</strong> above (or run <code>.\Setup-QaHubDomain.ps1</code> once as Administrator). Once configured, QA Hub runs on <code>http://qahub.localhost/</code> without UAC prompts.</li>
          <li><strong>Fallback Desktop / File Launcher:</strong> Double-click <code>QA Hub</code> on your Desktop or <code>C:\Development\workspace\qa-hub\Launch-QA-Hub.bat</code>.</li>
          <li><strong>Updated:</strong> __GENERATED__</li>
        </ul>
      </div>
    </details>
  </article>
</main>

<script id="storiesJson" type="application/json">__DATA_JSON__</script>
<script>
const ITEMS = JSON.parse(document.getElementById('storiesJson').textContent);
const LS_KEY = 'qahub_story_archive_overrides_v1';
const PORTS = [5090, 5091, 5092, 5093, 5094, 5095];
let activeBaseUrl = 'http://localhost:5090';
let tab = 'current';
let overrides = {};
try { overrides = JSON.parse(localStorage.getItem(LS_KEY) || '{}'); } catch(e){}

function effArchived(x){ return overrides.hasOwnProperty(x.key) ? overrides[x.key] : !!x.archived; }
function effInProd(x){ return !!x.inProduction || String(x.verdict||'').toUpperCase()==='IN PRODUCTION'; }
function bucketOf(x){ if(effInProd(x)) return 'pro'; if(effArchived(x)) return 'archived'; return 'current'; }
function esc(s){ return String(s==null?'':s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;'); }
function vCls(v){ return 'v-' + String(v||'IN PROGRESS').replace(/\s+/g,'').toUpperCase(); }
function shortSum(s){ s=String(s||''); return s.length>110 ? s.slice(0,107)+'…' : s; }

function setActiveBase(cfg, urlUsed){
  const primary = (cfg && cfg.domainBound) ? cfg.domainUrl : (cfg && cfg.localhostUrl ? cfg.localhostUrl : urlUsed);
  activeBaseUrl = primary.replace(/\/$/, '');
  const openBtn = document.getElementById('btn-open-hub');
  openBtn.href = activeBaseUrl + '/';
  document.querySelectorAll('.jump-link').forEach(a => {
    a.href = activeBaseUrl + '/' + a.getAttribute('data-hash');
  });

  const st = document.getElementById('srv-status');
  const urls = document.getElementById('srv-urls');
  st.innerHTML = '<span class="pill on">QA Hub Online · Port ' + esc(cfg.port || '5090') + '</span>';
  let badges = '<a class="btn sm" href="' + esc(cfg.localhostUrl || ('http://localhost:' + cfg.port)) + '/" target="_blank">http://localhost:' + esc(cfg.port) + '</a>';
  if(cfg && cfg.domainBound){
    badges = '<a class="btn sm" href="http://' + esc(cfg.domain) + '/" target="_blank">http://' + esc(cfg.domain) + '/</a> ' + badges;
  }
  urls.innerHTML = badges;
}

async function probeEndpoint(base){
  const ctrl = new AbortController();
  const t = setTimeout(() => ctrl.abort(), 750);
  try {
    const r = await fetch(base + '/api/config', { signal: ctrl.signal });
    clearTimeout(t);
    if(!r.ok) return null;
    const cfg = await r.json();
    if(!cfg || typeof cfg.port !== 'number' || !cfg.hubRoot) return null;
    return { base, cfg };
  } catch(e){ clearTimeout(t); return null; }
}

async function detectServer(){
  const candidates = ['http://qahub.localhost'].concat(PORTS.map(p => 'http://localhost:' + p));
  const results = await Promise.all(candidates.map(probeEndpoint));
  const hit = results.find(x => x && x.cfg && x.cfg.domainBound) || results.find(x => x !== null);
  if(hit){
    setActiveBase(hit.cfg, hit.base);
    return true;
  } else {
    document.getElementById('srv-status').innerHTML = '<span class="pill off">QA Hub Offline — Click "Run / Start QA Hub App"</span>';
    document.getElementById('srv-urls').innerHTML = '';
    return false;
  }
}

function handleStartClick(){
  const msg = document.getElementById('launch-msg');
  msg.style.display = 'block';
  msg.innerHTML = 'Starting QA Hub server across ports <code>5090–5095</code> and binding <code>qahub.localhost</code>... waiting for response.';
  let attempts = 0;
  const iv = setInterval(async () => {
    attempts++;
    const ok = await detectServer();
    if(ok){
      clearInterval(iv);
      msg.innerHTML = '<strong>QA Hub is Online!</strong> Click <strong>Open QA Hub App</strong> above (or use the auto-opened browser tab).';
    } else if(attempts > 16){
      clearInterval(iv);
      msg.innerHTML = 'If Chrome did not run <code>qahub://start</code> automatically, double-click <code>Launch-QA-Hub.bat</code> inside <code>C:\\Development\\workspace\\qa-hub</code> or Desktop shortcut <strong>QA Hub</strong>.';
    }
  }, 1000);
}

function handleStopClick(){
  setTimeout(() => {
    detectServer();
    const msg = document.getElementById('launch-msg');
    msg.style.display = 'block';
    msg.textContent = 'Sent stop signal to QA Hub server.';
  }, 1200);
}

// Populate products
const prods = [...new Set(ITEMS.map(x=>x.product))].sort();
const ps = document.getElementById('prodSel');
prods.forEach(p=>{ const o=document.createElement('option'); o.value=p; o.textContent=p; ps.appendChild(o); });

function setTab(t){
  tab = t;
  document.getElementById('tabCurrent').classList.toggle('active', t==='current');
  document.getElementById('tabPro').classList.toggle('active', t==='pro');
  document.getElementById('tabArchived').classList.toggle('active', t==='archived');
  renderStories();
}

function toggleArchive(key){
  const cur = ITEMS.find(x=>x.key===key);
  const next = !effArchived(cur);
  overrides[key] = next;
  try { localStorage.setItem(LS_KEY, JSON.stringify(overrides)); } catch(e){}
  const postBase = location.protocol.startsWith('http') ? '' : activeBaseUrl;
  fetch(postBase + '/api/stories/status', {
    method:'POST', headers:{'Content-Type':'application/json','X-QaHub':'1'},
    body: JSON.stringify({ key: key, archived: next })
  }).then(r=>r.json()).then(res=>{
    if(res && res.ok){
      const n=document.getElementById('syncNote');
      n.style.display='block';
      n.textContent = (next?'Archived ':'Restored ') + 'story ' + key + ' on disk (story-status.json updated).';
    }
  }).catch(()=>{
    const n=document.getElementById('syncNote');
    n.style.display='block';
    n.innerHTML = 'Saved in browser. Start QA Hub to persist change directly to disk.';
  });
  renderStatsAndStories();
}

function renderStatsAndStories(){
  const curList = ITEMS.filter(x=>bucketOf(x)==='current');
  const proList = ITEMS.filter(x=>bucketOf(x)==='pro');
  const arcList = ITEMS.filter(x=>bucketOf(x)==='archived');
  document.getElementById('cntCur').textContent = curList.length;
  document.getElementById('cntPro').textContent = proList.length;
  document.getElementById('cntArc').textContent = arcList.length;
  document.getElementById('sumCur').textContent = curList.length;
  document.getElementById('sumPro').textContent = proList.length;
  document.getElementById('sumArc').textContent = arcList.length;

  document.getElementById('stats').innerHTML = [
    ['Current', curList.length],
    ['In Production', proList.length],
    ['Archived', arcList.length],
    ['HTML Reports', ITEMS.filter(x=>x.reportHtml).length]
  ].map(s=>'<div class="stat"><div class="n">'+s[1]+'</div><div class="l">'+s[0]+'</div></div>').join('');
  renderStories();
}

function findStoryMatches(raw){
  const q = (raw||'').toLowerCase().trim();
  if(!q) return [];
  const exact = ITEMS.filter(x => String(x.key).toLowerCase()===q || String(x.taskId||'').toLowerCase()===q);
  if(exact.length) return exact;
  return ITEMS.filter(x => (x.key+' '+x.taskId+' '+x.title+' '+x.summary+' '+x.sprint+' '+x.product).toLowerCase().indexOf(q)>=0);
}

function jumpToStory(openReport){
  const box = document.getElementById('jumpQ');
  const raw = (box && box.value)||'';
  const matches = findStoryMatches(raw);
  const drawer = document.getElementById('stories-drawer');
  const qBox = document.getElementById('q');
  if(qBox) qBox.value = raw.trim();
  if(drawer) drawer.open = true;
  if(!matches.length){
    // Prefer current tab unless only archived matches later
    setTab('current');
    renderStories();
    return;
  }
  const hit = matches[0];
  setTab(bucketOf(hit));
  renderStories();
  if(openReport){
    const href = hit.reportHtml || hit.readme || hit.commentHtml;
    if(href) window.open(href, '_blank');
  }
  try { document.getElementById('grid').scrollIntoView({behavior:'smooth', block:'start'}); } catch(e) {}
}

function renderStories(){
  const q = (document.getElementById('q').value||'').toLowerCase().trim();
  const pf = document.getElementById('prodSel').value;
  const vf = document.getElementById('verdictSel').value;
  const base = ITEMS.filter(x => bucketOf(x)===tab);
  const list = base.filter(x => (!pf || x.product===pf) && (!vf || x.verdict===vf) && (!q || (x.key+' '+x.taskId+' '+x.title+' '+x.summary+' '+x.sprint+' '+x.product).toLowerCase().indexOf(q)>=0));
  const compact = tab==='pro';

  const grid = document.getElementById('grid');
  if(!list.length){
    grid.innerHTML = '<div class="card"><h2>No matching stories</h2><p class="sum">Try Current, In Production, or Archived.</p></div>';
    return;
  }
  grid.innerHTML = list.map(x => {
    const isPro = bucketOf(x)==='pro';
    const isArc = bucketOf(x)==='archived';
    let links = '';
    if(x.reportHtml) links += '<a class="btn pri sm" href="'+esc(x.reportHtml)+'" target="_blank">HTML</a>';
    if(x.reportDocx) links += '<a class="btn sm" href="'+esc(x.reportDocx)+'" target="_blank">Word</a>';
    if(!compact && x.commentHtml) links += '<a class="btn sm" href="'+esc(x.commentHtml)+'" target="_blank">TFS Draft</a>';
    if(!compact && x.readme) links += '<a class="btn sm" href="'+esc(x.readme)+'" target="_blank">README</a>';
    if(!isPro) links += '<button class="sm" onclick="toggleArchive(\''+esc(x.key)+'\')">'+(isArc?'Restore':'Archive')+'</button>';

    let extra = '';
    if(!compact && ((x.allHtmls && x.allHtmls.length > 1) || (x.allDocxs && x.allDocxs.length > 1))){
      const subs = (x.allHtmls||[]).map(f=>'<li><a href="'+esc(f.path)+'" target="_blank">'+esc(f.name)+'</a></li>').join('') +
                   (x.allDocxs||[]).map(f=>'<li><a href="'+esc(f.path)+'" target="_blank">'+esc(f.name)+'</a></li>').join('');
      extra = '<details><summary>All files ('+((x.allHtmls||[]).length+(x.allDocxs||[]).length)+')</summary><ul>'+subs+'</ul></details>';
    }
    const sumTxt = esc(shortSum(x.summary || x.verdictNote || x.folder || ''));
    const titleBits = compact
      ? ('#'+esc(x.key)+' — '+esc(x.title))
      : ('#'+esc(x.key)+(x.taskId && x.taskId!==x.key ? ' (Task '+esc(x.taskId)+')' : '')+' — '+esc(x.title));
    return '<article class="card'+(isPro?' pro-live compact':'')+'">' +
      '<div class="card-top"><div><span class="badge prod">'+esc(x.product)+'</span> <span class="badge sp">'+esc(x.sprint||x.year)+'</span></div>' +
      '<span class="badge '+vCls(x.verdict)+'">'+esc(x.verdict)+'</span></div>' +
      '<h2>'+titleBits+'</h2>' +
      '<p class="sum">'+sumTxt+'</p>' +
      (compact ? '' : '<div class="dates"><span><b>Created:</b> '+esc(x.created)+'</span><span><b>Last tested:</b> '+esc(x.lastTested)+'</span><span><b>Evidence:</b> '+x.evidence+' files</span></div>') +
      (compact || !x.verdictNote ? '' : '<div class="note-line" style="font-size:12.5px;color:#334155"><b>Note:</b> '+esc(x.verdictNote)+'</div>') +
      (isPro && x.inProductionAt ? '<div style="font-size:12px;color:#9a3412"><b>In PRO since:</b> '+esc(x.inProductionAt)+'</div>' : '') +
      extra +
      '<div class="actions" aria-hidden="true">'+links+'</div>' +
    '</article>';
  }).join('');
}

renderStatsAndStories();
detectServer();
</script>
</body>
</html>
'@

$outContent = $htmlTemplate.Replace('__TITLE__', (Esc $repoTitle)).Replace('__GENERATED__', $genDate).Replace('__DATA_JSON__', $jsonData)
[IO.File]::WriteAllText($OutHtml, $outContent, (New-Object Text.UTF8Encoding($false)))
Write-Host "Wrote homepage: $OutHtml ($($sorted.Count) stories)"
