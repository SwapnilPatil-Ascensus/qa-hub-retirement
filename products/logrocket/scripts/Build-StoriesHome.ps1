<#
.SYNOPSIS
  Scans stories across QA Hub (or a single repo), merges lifecycle status (Current vs Archived),
  updates hub-data/stories-catalog.json, and generates the standalone root Stories Homepage HTML (index.html).

.EXAMPLE
  .\Build-StoriesHome.ps1
  .\Build-StoriesHome.ps1 -RootDir C:\Development\workspace\qa-hub -ProductFilter DOE
#>
param(
  [string]$RootDir = '',
  [string]$OutHtml = '',
  [string]$ProductFilter = ''
)
$ErrorActionPreference = 'Stop'

if (-not $RootDir) {
  # Detect whether called from qa-hub/templates or a standalone repo's tools/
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

    $topFiles = @(Get-ChildItem $full -File -ErrorAction SilentlyContinue)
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

$sorted = @($entries | Sort-Object @{e={$_.lastTested};Descending=$true}, @{e={$_.key};Descending=$true})
if ($isHub) {
  $catPath = Join-Path $RootDir 'hub-data\stories-catalog.json'
  [IO.File]::WriteAllText($catPath, ($sorted | ConvertTo-Json -Depth 6), (New-Object Text.UTF8Encoding($false)))
  Write-Host "Wrote catalog: $catPath ($($sorted.Count) items)"
}

$jsonData = ($sorted | ConvertTo-Json -Depth 6).Replace('</', '<\/')
$genDate = (Get-Date).ToString('yyyy-MM-dd HH:mm')
$repoTitle = if ($isHub) { 'QA Hub — Retirement Stories Homepage' } else { "$(Split-Path -Leaf $RootDir) — Stories Homepage" }

$htmlTemplate = @'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>__TITLE__</title>
<style>
  :root {
    --bg:#fbf8ef; --surface:#ffffff; --ink:#1e2533; --muted:#4b5563; --line:#ded6c3;
    --navy:#0f2942; --accent:#1d4ed8; --pill-bg:#eef2ff;
    --pass-bg:#dcfce7; --pass-fg:#166534; --fail-bg:#fee2e2; --fail-fg:#991b1b;
    --obs-bg:#fef3c7; --obs-fg:#92400e; --prog-bg:#dbeafe; --prog-fg:#1e3a8a; --nr-bg:#e5e7eb; --nr-fg:#374151;
  }
  body.crisp { --bg:#f4f6f9; --line:#d5dde6; }
  * { box-sizing:border-box; }
  body { margin:0; background:var(--bg); color:var(--ink); font-family:Verdana,"Segoe UI",Tahoma,sans-serif; font-size:16px; line-height:1.65; letter-spacing:0.015em; }
  header.hero { background:linear-gradient(135deg,#0f2942 0%,#1d3b5c 100%); color:#fff; padding:22px 28px; border-bottom:4px solid #38bdf8; }
  .hero-in { max-width:1280px; margin:0 auto; display:flex; flex-wrap:wrap; gap:16px; justify-content:space-between; align-items:center; }
  .hero h1 { margin:0 0 4px; font-size:24px; letter-spacing:0; }
  .hero p { margin:0; color:#cbd5e1; font-size:14px; }
  .controls { display:flex; flex-wrap:wrap; gap:8px; align-items:center; }
  button, a.btn { font:inherit; font-size:13.5px; font-weight:600; padding:7px 13px; border-radius:8px; border:1px solid #cbd5e1; background:#fff; color:var(--navy); cursor:pointer; text-decoration:none; display:inline-flex; align-items:center; gap:6px; transition:transform .12s, box-shadow .12s, background .12s; }
  button:hover, a.btn:hover { background:#eff6ff; transform:translateY(-1px); box-shadow:0 2px 6px rgba(15,41,66,.12); }
  a.btn.pri, button.pri { background:var(--accent); border-color:var(--accent); color:#fff; }
  a.btn.pri:hover, button.pri:hover { background:#1e40af; }
  main { max-width:1280px; margin:0 auto; padding:20px 24px 64px; }
  .bar { background:var(--surface); border:1.5px solid var(--line); border-radius:12px; padding:14px 16px; margin-bottom:18px; display:flex; flex-wrap:wrap; gap:12px; align-items:center; justify-content:space-between; }
  .tabs { display:flex; gap:8px; }
  .tabbtn { padding:9px 18px; border-radius:10px; border:2px solid var(--line); background:#f8f5ec; font-weight:700; cursor:pointer; font-size:15px; }
  .tabbtn.active { background:var(--navy); color:#fff; border-color:var(--navy); }
  .filters { display:flex; flex-wrap:wrap; gap:8px; align-items:center; }
  input[type=search], select { font:inherit; font-size:14.5px; padding:8px 12px; border:1.5px solid #cbd5e1; border-radius:8px; background:#fff; color:var(--ink); }
  .stats { display:grid; grid-template-columns:repeat(auto-fit,minmax(160px,1fr)); gap:12px; margin-bottom:18px; }
  .stat { background:var(--surface); border:1.5px solid var(--line); border-radius:12px; padding:12px 16px; }
  .stat .n { font-size:26px; font-weight:800; color:var(--navy); line-height:1.2; }
  .stat .l { font-size:13px; color:var(--muted); }
  .cards { display:grid; grid-template-columns:repeat(auto-fill,minmax(370px,1fr)); gap:16px; }
  .card { background:var(--surface); border:1.5px solid var(--line); border-radius:14px; padding:16px 18px; display:flex; flex-direction:column; gap:10px; box-shadow:0 2px 6px rgba(15,41,66,.05); transition:box-shadow .15s, border-color .15s; }
  .card:hover { box-shadow:0 6px 16px rgba(15,41,66,.1); border-color:#93c5fd; }
  .card-top { display:flex; flex-wrap:wrap; gap:6px; align-items:center; justify-content:space-between; }
  .badge { display:inline-block; padding:2px 10px; border-radius:999px; font-size:12px; font-weight:700; }
  .v-PASS { background:var(--pass-bg); color:var(--pass-fg); }
  .v-FAIL { background:var(--fail-bg); color:var(--fail-fg); }
  .v-OBS { background:var(--obs-bg); color:var(--obs-fg); }
  .v-INPROGRESS { background:var(--prog-bg); color:var(--prog-fg); }
  .v-NOTRUN { background:var(--nr-bg); color:var(--nr-fg); }
  .prod { background:#e0f2fe; color:#075985; }
  .sp { background:#f3e8ff; color:#6b21a8; }
  .card h2 { margin:0; font-size:17px; color:var(--navy); line-height:1.35; }
  .card p.sum { margin:0; font-size:14px; color:#334155; }
  .dates { font-size:12.5px; color:var(--muted); display:flex; flex-wrap:wrap; gap:12px; background:#faf8f3; border-radius:8px; padding:6px 10px; }
  .actions { display:flex; flex-wrap:wrap; gap:7px; margin-top:auto; padding-top:4px; }
  details { font-size:13px; }
  summary { cursor:pointer; font-weight:600; color:var(--accent); }
  .note-banner { background:#fffbeb; border:1.5px solid #fcd34d; border-radius:10px; padding:10px 14px; font-size:13.5px; margin-bottom:16px; }
</style>
</head>
<body>
<header class="hero">
  <div class="hero-in">
    <div>
      <h1>__TITLE__</h1>
      <p>QA only (Non-PROD). Updated __GENERATED__. Press <b>Ctrl+Shift+U</b> in Microsoft Edge for Read Aloud.</p>
    </div>
    <div class="controls" aria-hidden="true">
      <button id="themeBtn" onclick="document.body.classList.toggle('crisp')">Calm / Crisp Theme</button>
      <a class="btn" href="http://localhost:5090/" target="_blank">Open QA Hub App</a>
    </div>
  </div>
</header>
<main>
  <article>
    <section class="stats" id="stats"></section>
    <div class="bar">
      <div class="tabs" role="tablist">
        <button class="tabbtn active" id="tabCurrent" onclick="setTab('current')">Current Stories (<span id="cntCur">0</span>)</button>
        <button class="tabbtn" id="tabArchived" onclick="setTab('archived')">Archived (<span id="cntArc">0</span>)</button>
      </div>
      <div class="filters" aria-hidden="true">
        <input type="search" id="q" placeholder="Search ID, title, summary..." oninput="render()">
        <select id="prodSel" onchange="render()"><option value="">All Products</option></select>
        <select id="verdictSel" onchange="render()">
          <option value="">All Verdicts</option>
          <option value="PASS">PASS</option>
          <option value="FAIL">FAIL</option>
          <option value="OBS">OBS</option>
          <option value="IN PROGRESS">IN PROGRESS</option>
          <option value="NOT RUN">NOT RUN</option>
        </select>
      </div>
    </div>
    <div id="syncNote" class="note-banner" style="display:none"></div>
    <section class="cards" id="grid"></section>
  </article>
</main>
<script id="storiesJson" type="application/json">__DATA_JSON__</script>
<script>
const ITEMS = JSON.parse(document.getElementById('storiesJson').textContent);
const LS_KEY = 'qahub_story_archive_overrides_v1';
let tab = 'current';
let overrides = {};
try { overrides = JSON.parse(localStorage.getItem(LS_KEY) || '{}'); } catch(e){}

function effArchived(x){ return overrides.hasOwnProperty(x.key) ? overrides[x.key] : !!x.archived; }
function esc(s){ return String(s==null?'':s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;'); }
function vCls(v){ return 'v-' + String(v||'IN PROGRESS').replace(/\s+/g,'').toUpperCase(); }

// Populate products
const prods = [...new Set(ITEMS.map(x=>x.product))].sort();
const ps = document.getElementById('prodSel');
prods.forEach(p=>{ const o=document.createElement('option'); o.value=p; o.textContent=p; ps.appendChild(o); });

function setTab(t){
  tab = t;
  document.getElementById('tabCurrent').classList.toggle('active', t==='current');
  document.getElementById('tabArchived').classList.toggle('active', t==='archived');
  render();
}

function toggleArchive(key){
  const cur = ITEMS.find(x=>x.key===key);
  const next = !effArchived(cur);
  overrides[key] = next;
  try { localStorage.setItem(LS_KEY, JSON.stringify(overrides)); } catch(e){}
  if(location.protocol.startsWith('http')){
    fetch('/api/stories/status', {
      method:'POST', headers:{'Content-Type':'application/json','X-QaHub':'1'},
      body: JSON.stringify({ key: key, archived: next })
    }).then(r=>r.json()).then(res=>{
      if(res && res.ok){
        const n=document.getElementById('syncNote');
        n.style.display='block';
        n.textContent = (next?'Archived ':'Restored ') + 'story ' + key + ' on disk (story-status.json updated).';
      }
    }).catch(()=>{});
  } else {
    const n=document.getElementById('syncNote');
    n.style.display='block';
    n.innerHTML = 'Saved in this browser. To persist to disk, open via <b>QA Hub</b> or ask your agent to mark story <b>' + esc(key) + '</b> as ' + (next?'archived':'current') + '.';
  }
  render();
}

function render(){
  const curList = ITEMS.filter(x=>!effArchived(x));
  const arcList = ITEMS.filter(x=>effArchived(x));
  document.getElementById('cntCur').textContent = curList.length;
  document.getElementById('cntArc').textContent = arcList.length;

  document.getElementById('stats').innerHTML = [
    ['Total Stories', ITEMS.length],
    ['Current', curList.length],
    ['Archived', arcList.length],
    ['With HTML Report', ITEMS.filter(x=>x.reportHtml).length],
    ['With Word (.docx)', ITEMS.filter(x=>x.reportDocx).length]
  ].map(s=>'<div class="stat"><div class="n">'+s[1]+'</div><div class="l">'+s[0]+'</div></div>').join('');

  const q = (document.getElementById('q').value||'').toLowerCase().trim();
  const pf = document.getElementById('prodSel').value;
  const vf = document.getElementById('verdictSel').value;
  const base = tab==='current' ? curList : arcList;
  const list = base.filter(x => (!pf || x.product===pf) && (!vf || x.verdict===vf) && (!q || (x.key+' '+x.taskId+' '+x.title+' '+x.summary+' '+x.sprint+' '+x.product).toLowerCase().indexOf(q)>=0));

  const grid = document.getElementById('grid');
  if(!list.length){
    grid.innerHTML = '<div class="card"><h2>No matching stories</h2><p class="sum">Try clearing filters or switching between Current and Archived tabs.</p></div>';
    return;
  }
  grid.innerHTML = list.map(x => {
    const isArc = effArchived(x);
    let links = '';
    if(x.reportHtml) links += '<a class="btn pri" href="'+esc(x.reportHtml)+'" target="_blank">HTML Report</a>';
    if(x.reportDocx) links += '<a class="btn" href="'+esc(x.reportDocx)+'" target="_blank">Word (.docx)</a>';
    if(x.commentHtml) links += '<a class="btn" href="'+esc(x.commentHtml)+'" target="_blank">TFS Draft</a>';
    if(x.readme) links += '<a class="btn" href="'+esc(x.readme)+'" target="_blank">README</a>';
    links += '<button onclick="toggleArchive(\''+esc(x.key)+'\')">'+(isArc?'Restore to Current':'Archive')+'</button>';

    let extra = '';
    if((x.allHtmls && x.allHtmls.length > 1) || (x.allDocxs && x.allDocxs.length > 1)){
      const subs = (x.allHtmls||[]).map(f=>'<li><a href="'+esc(f.path)+'" target="_blank">'+esc(f.name)+'</a></li>').join('') +
                   (x.allDocxs||[]).map(f=>'<li><a href="'+esc(f.path)+'" target="_blank">'+esc(f.name)+'</a></li>').join('');
      extra = '<details><summary>All report files ('+((x.allHtmls||[]).length+(x.allDocxs||[]).length)+')</summary><ul>'+subs+'</ul></details>';
    }
    return '<article class="card">' +
      '<div class="card-top"><div><span class="badge prod">'+esc(x.product)+'</span> <span class="badge sp">'+esc(x.year+' · '+x.sprint)+'</span></div>' +
      '<span class="badge '+vCls(x.verdict)+'">'+esc(x.verdict)+'</span></div>' +
      '<h2>#'+esc(x.key)+(x.taskId && x.taskId!==x.key ? ' (Task '+esc(x.taskId)+')' : '')+' — '+esc(x.title)+'</h2>' +
      '<p class="sum">'+esc(x.summary || x.verdictNote || x.folder)+'</p>' +
      '<div class="dates"><span><b>Created:</b> '+esc(x.created)+'</span><span><b>Last tested:</b> '+esc(x.lastTested)+'</span><span><b>Evidence:</b> '+x.evidence+' files</span></div>' +
      (x.verdictNote ? '<div style="font-size:12.5px;color:#334155"><b>Status note:</b> '+esc(x.verdictNote)+'</div>' : '') +
      extra +
      '<div class="actions" aria-hidden="true">'+links+'</div>' +
    '</article>';
  }).join('');
}
render();
</script>
</body>
</html>
'@

$outContent = $htmlTemplate.Replace('__TITLE__', (Esc $repoTitle)).Replace('__GENERATED__', $genDate).Replace('__DATA_JSON__', $jsonData)
[IO.File]::WriteAllText($OutHtml, $outContent, (New-Object Text.UTF8Encoding($false)))
Write-Host "Wrote homepage: $OutHtml ($($sorted.Count) stories)"
