<#
.SYNOPSIS
  QA Hub: unified local web application & server for Retirement QA (DOE, IST, LogRocket, Systems KB, Story Lifecycle).
.DESCRIPTION
  Stops any stale QA Hub background listener cleanly, picks the first free port in 5090..5095,
  and binds http://qahub.localhost/ (when configured via Setup-QaHubDomain.ps1) alongside http://localhost:<port>/.
  QA only. Never opens PRO or modifies TFS. Windows PowerShell 5.1, zero external installs.
.EXAMPLE
  .\Start-QaHub.ps1
  .\Start-QaHub.ps1 -NoBrowser
#>
param(
  [int]$Port = 0,
  [int[]]$Ports = @(5090, 5091, 5092, 5093, 5094, 5095),
  [switch]$NoBrowser,
  [switch]$OpenBoth
)
$ErrorActionPreference = 'Stop'
$hubRoot = $PSScriptRoot
$cfgPath = Join-Path $hubRoot 'hub.config.json'
$cfg = Get-Content $cfgPath -Raw -Encoding UTF8 | ConvertFrom-Json
$ui = Join-Path $hubRoot 'ui'
$dataDir = Join-Path $hubRoot 'hub-data'
$runtimeFile = Join-Path $dataDir 'runtime.json'

$skipDirs = '^(\.git|node_modules|\.venv|venv|bin|obj|__pycache__|\.pytest_cache|_probe)$'
$denyFile = '(^\.env$|runs\.json$|storage_state\.json$|\.pem$|\.pfx$|\.key$|password|secret)'
$mime = @{
  '.html' = 'text/html; charset=utf-8'; '.htm' = 'text/html; charset=utf-8'; '.css' = 'text/css; charset=utf-8'
  '.js' = 'application/javascript; charset=utf-8'; '.json' = 'application/json; charset=utf-8'
  '.md' = 'text/plain; charset=utf-8'; '.txt' = 'text/plain; charset=utf-8'; '.ps1' = 'text/plain; charset=utf-8'
  '.csv' = 'text/csv; charset=utf-8'
  '.png' = 'image/png'; '.jpg' = 'image/jpeg'; '.jpeg' = 'image/jpeg'; '.gif' = 'image/gif'; '.svg' = 'image/svg+xml'; '.webp' = 'image/webp'
  '.mp4' = 'video/mp4'; '.webm' = 'video/webm'
  '.woff2' = 'font/woff2'; '.woff' = 'font/woff'
  '.pdf' = 'application/pdf'; '.xlsx' = 'application/octet-stream'; '.docx' = 'application/octet-stream'; '.fig' = 'application/octet-stream'
}

# Cleanly stop any prior Start-QaHub.ps1 PowerShell listeners so stale terminals never collide
try {
  $oldProcs = Get-CimInstance Win32_Process -Filter "Name='powershell.exe' OR Name='pwsh.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.ProcessId -ne $PID -and $_.CommandLine -match 'Start-QaHub\.ps1' }
  foreach ($op in $oldProcs) {
    try { Stop-Process -Id $op.ProcessId -Force -ErrorAction SilentlyContinue } catch { }
  }
  if ($oldProcs) { Start-Sleep -Milliseconds 350 }
} catch { }

function Test-PortFree([int]$p) {
  try {
    $active = [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()
    foreach ($ep in $active) {
      if ($ep.Port -eq $p) { return $false }
    }
    return $true
  } catch {
    return $true
  }
}

$candidatePorts = New-Object System.Collections.Generic.List[int]
if ($Port -gt 0) { $candidatePorts.Add($Port) }
foreach ($cp in $Ports) { if (-not $candidatePorts.Contains($cp)) { $candidatePorts.Add($cp) } }

$chosenPort = 0
foreach ($cp in $candidatePorts) {
  if (Test-PortFree $cp) { $chosenPort = $cp; break }
}
if ($chosenPort -le 0) {
  throw "All reserved QA Hub ports ($($candidatePorts -join ', ')) are currently in use by another application."
}
$Port = $chosenPort

function Get-ProductRootPath([string]$rawRoot) {
  if ([IO.Path]::IsPathRooted($rawRoot)) { return [IO.Path]::GetFullPath($rawRoot) }
  return [IO.Path]::GetFullPath((Join-Path $hubRoot $rawRoot))
}

function Get-Root([string]$id) {
  if ($id -eq 'hub') { return $hubRoot }
  $p = $cfg.products | Where-Object { $_.id -eq $id } | Select-Object -First 1
  if ($p) { return (Get-ProductRootPath $p.root) }
  return $null
}

function Resolve-Safe([string]$id, [string]$rel) {
  $root = Get-Root $id
  if (-not $root) { return $null }
  $rel = ($rel -replace '/', '\').TrimStart('\')
  $full = [IO.Path]::GetFullPath((Join-Path $root $rel))
  $rootFull = [IO.Path]::GetFullPath($root).TrimEnd('\')
  if (-not ($full -eq $rootFull -or $full.StartsWith($rootFull + '\', [StringComparison]::OrdinalIgnoreCase))) { return $null }
  foreach ($seg in ($full.Substring($rootFull.Length).Split('\') | Where-Object { $_ })) {
    if ($seg -match '^\.git$|^\.venv$|^node_modules$|^_probe$') { return $null }
  }
  if ((Split-Path $full -Leaf) -match $denyFile) { return $null }
  return $full
}

function Get-ListeningPortsSet {
  $set = New-Object 'System.Collections.Generic.HashSet[int]'
  try {
    foreach ($ep in [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()) {
      [void]$set.Add($ep.Port)
    }
  } catch { }
  return $set
}

function Test-Port([int]$p, $listeningSet = $null) {
  try {
    if ($listeningSet) { return $listeningSet.Contains($p) }
    foreach ($ep in [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()) {
      if ($ep.Port -eq $p) { return $true }
    }
    return $false
  } catch { return $false }
}

function Test-DomainMapped([string]$domainName) {
  # *.localhost names are resolved to this PC by Edge/Chrome themselves: no hosts-file entry needed
  # (the hosts file on this company PC is locked to the RSD\FILE_Modify_HOSTS group).
  if ($domainName -like '*.localhost') { return $true }
  try {
    $hostsPath = "$env:SystemRoot\System32\drivers\etc\hosts"
    if (Test-Path $hostsPath) {
      $lines = [IO.File]::ReadAllLines($hostsPath)
      foreach ($ln in $lines) {
        if ($ln -match "^\s*127\.0\.0\.1\s+.*\b$([Regex]::Escape($domainName))\b") { return $true }
      }
    }
  } catch { }
  return $false
}

function Add-CorsHeaders($ctx) {
  $ctx.Response.Headers['Access-Control-Allow-Origin'] = '*'
  $ctx.Response.Headers['Access-Control-Allow-Methods'] = 'GET, POST, OPTIONS'
  $ctx.Response.Headers['Access-Control-Allow-Headers'] = 'Content-Type, X-QaHub'
}

function Send-Json($ctx, $obj, [int]$code = 200) {
  $json = ConvertTo-Json -InputObject $obj -Depth 10 -Compress
  $b = [Text.Encoding]::UTF8.GetBytes($json)
  $ctx.Response.StatusCode = $code
  $ctx.Response.ContentType = 'application/json; charset=utf-8'
  $ctx.Response.ContentLength64 = $b.Length
  $ctx.Response.OutputStream.Write($b, 0, $b.Length)
}

function Send-File($ctx, [string]$full) {
  $ext = [IO.Path]::GetExtension($full).ToLower()
  $ct = $mime[$ext]; if (-not $ct) { $ct = 'application/octet-stream' }
  $ctx.Response.ContentType = $ct
  if ($ext -in '.html', '.htm', '.css', '.js', '.json') {
    $ctx.Response.Headers['Cache-Control'] = 'no-store'
  }
  $fi = New-Object IO.FileInfo($full)
  $total = $fi.Length

  $rangeHeader = $ctx.Request.Headers['Range']
  if ($rangeHeader -and $rangeHeader -match '^bytes=(\d*)-(\d*)$' -and $total -gt 0) {
    $start = if ($Matches[1]) { [long]$Matches[1] } else { 0L }
    $end = if ($Matches[2]) { [long]$Matches[2] } else { [Math]::Min($start + 2097151L, $total - 1) }
    if ($end -ge $total) { $end = $total - 1 }
    if ($start -gt $end -or $start -lt 0) {
      $ctx.Response.StatusCode = 416
      $ctx.Response.AddHeader('Content-Range', "bytes */$total")
      return
    }
    $len = ($end - $start) + 1
    $ctx.Response.StatusCode = 206
    $ctx.Response.AddHeader('Accept-Ranges', 'bytes')
    $ctx.Response.AddHeader('Content-Range', "bytes $start-$end/$total")
    $ctx.Response.ContentLength64 = $len
    $fs = [IO.File]::Open($full, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
    try {
      $fs.Seek($start, [IO.SeekOrigin]::Begin) | Out-Null
      $buf = New-Object byte[] 65536
      $rem = $len
      while ($rem -gt 0) {
        $toRead = [int][Math]::Min($buf.Length, $rem)
        $read = $fs.Read($buf, 0, $toRead)
        if ($read -le 0) { break }
        $ctx.Response.OutputStream.Write($buf, 0, $read)
        $rem -= $read
      }
    } finally { $fs.Close() }
    return
  }

  $ctx.Response.AddHeader('Accept-Ranges', 'bytes')
  $ctx.Response.ContentLength64 = $total
  $fs = [IO.File]::Open($full, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
  try {
    $fs.CopyTo($ctx.Response.OutputStream)
  } finally { $fs.Close() }
}

function List-Dir([string]$id, [string]$rel) {
  $full = Resolve-Safe $id $rel
  if (-not $full -or -not (Test-Path $full -PathType Container)) { return $null }
  $root = (Get-Root $id).TrimEnd('\')
  $items = @()
  foreach ($d in (Get-ChildItem $full -Directory | Where-Object { $_.Name -notmatch $skipDirs } | Sort-Object Name)) {
    $items += [pscustomobject]@{ name = $d.Name; type = 'dir'; path = $d.FullName.Substring($root.Length).TrimStart('\') -replace '\\', '/'; size = 0; modified = $d.LastWriteTime.ToString('yyyy-MM-dd HH:mm') }
  }
  foreach ($f in (Get-ChildItem $full -File | Where-Object { $_.Name -notmatch $denyFile } | Sort-Object Name)) {
    $items += [pscustomobject]@{ name = $f.Name; type = 'file'; path = $f.FullName.Substring($root.Length).TrimStart('\') -replace '\\', '/'; size = $f.Length; modified = $f.LastWriteTime.ToString('yyyy-MM-dd HH:mm') }
  }
  return $items
}

function Get-Stories([string]$id) {
  $root = Get-Root $id
  $out = @()
  if (-not $root) { return $out }
  $rel = Join-Path $root 'releases'
  if (-not (Test-Path $rel)) { return $out }
  foreach ($year in (Get-ChildItem $rel -Directory | Sort-Object Name -Descending)) {
    foreach ($sp in (Get-ChildItem $year.FullName -Directory | Where-Object { $_.Name -like 'sprint-*' } | Sort-Object Name -Descending)) {
      $cand = @()
      $sd = Join-Path $sp.FullName 'stories'
      if (Test-Path $sd) { $cand += Get-ChildItem $sd -Directory }
      $cand += Get-ChildItem $sp.FullName -Directory | Where-Object { $_.Name -ne 'stories' }
      foreach ($s in $cand) {
        $files = Get-ChildItem $s.FullName -File -ErrorAction SilentlyContinue
        $ev = Join-Path $s.FullName 'evidence'
        $evCount = 0
        if (Test-Path $ev) { $evCount = @(Get-ChildItem $ev -Recurse -File -ErrorAction SilentlyContinue).Count }
        $r = $s.FullName.Substring($root.Length).TrimStart('\') -replace '\\', '/'
        $docs = @($files | Where-Object { $_.Extension -in '.md', '.html', '.docx', '.pdf' } | ForEach-Object { [pscustomobject]@{ name = $_.Name; path = $r + '/' + $_.Name } })
        $htmlRep = $files | Where-Object { $_.Extension -eq '.html' -and ($_.Name -like '*QA-Report*' -or $_.Name -eq 'story-report.html' -or $_.Name -eq 'prod-checkout-day-of.html' -or $_.Name -like '*Masking-Audit*') } | Select-Object -First 1
        $out += [pscustomobject]@{
          year = $year.Name; sprint = $sp.Name; folder = $s.Name; path = $r
          kind = $(if ($s.Parent.Name -eq 'stories') { 'story' } else { 'release-day' })
          hasReport = [bool]$htmlRep
          reportPath = $(if ($htmlRep) { $r + '/' + $htmlRep.Name } else { '' })
          evidence = $evCount; docs = $docs; modified = $s.LastWriteTime.ToString('yyyy-MM-dd HH:mm')
        }
      }
    }
  }
  return $out
}

function Get-StoriesCatalog {
  $catFile = Join-Path $dataDir 'stories-catalog.json'
  if (-not (Test-Path $catFile)) {
    $builder = Join-Path $hubRoot 'templates\Build-StoriesHome.ps1'
    if (Test-Path $builder) { & $builder -RootDir $hubRoot | Out-Null }
  }
  if (-not (Test-Path $catFile)) { return @() }
  $raw = ConvertFrom-Json ([IO.File]::ReadAllText($catFile, [Text.Encoding]::UTF8))
  $items = @($raw | ForEach-Object { $_ })
  $statusFile = Join-Path $dataDir 'story-status.json'
  $statusMap = @{}
  if (Test-Path $statusFile) {
    $sj = ConvertFrom-Json ([IO.File]::ReadAllText($statusFile, [Text.Encoding]::UTF8))
    foreach ($p in $sj.PSObject.Properties) { $statusMap[$p.Name] = $p.Value }
  }
  foreach ($it in $items) {
    $st = $null
    if ($it.key -and $statusMap.ContainsKey($it.key)) { $st = $statusMap[$it.key] }
    elseif ($it.folder -and $statusMap.ContainsKey($it.folder)) { $st = $statusMap[$it.folder] }
    if ($st) {
      $it.archived = [bool]$st.archived
      if ($null -ne $st.archivedAt) { $it.archivedAt = $st.archivedAt }
      if ($null -ne $st.archiveNote) { $it.archiveNote = $st.archiveNote }
      if ($st.verdict) { $it.verdict = $st.verdict }
      if ($st.verdictNote) { $it.verdictNote = $st.verdictNote }
    }
  }
  return $items
}

function Update-StoryStatus($body) {
  $key = [string]$body.key
  $folder = [string]$body.folder
  $targetKey = if ($key) { $key } else { $folder }
  if (-not $targetKey) { return @{ ok = $false; error = 'key or folder required' } }
  $statusFile = Join-Path $dataDir 'story-status.json'
  $sj = if (Test-Path $statusFile) { ConvertFrom-Json ([IO.File]::ReadAllText($statusFile, [Text.Encoding]::UTF8)) } else { [pscustomobject]@{} }
  $entry = if ($key -and $sj.PSObject.Properties[$key]) { $sj.PSObject.Properties[$key] }
           elseif ($folder -and $sj.PSObject.Properties[$folder]) { $sj.PSObject.Properties[$folder] }
           else { $null }
  if (-not $entry) {
    $newObj = [pscustomobject]@{
      id = $targetKey; taskId = [string]($body.taskId); product = [string]($body.product)
      title = [string]($body.title); summary = [string]($body.summary); sprint = [string]($body.sprint)
      year = [string]($body.year); created = (Get-Date).ToString('yyyy-MM-dd'); lastTested = (Get-Date).ToString('yyyy-MM-dd')
      verdict = $(if ($body.verdict) { [string]$body.verdict } else { 'IN PROGRESS' })
      verdictNote = [string]($body.verdictNote)
      archived = [bool]($body.archived)
      archivedAt = $(if ($body.archived) { (Get-Date).ToString('yyyy-MM-dd') } else { '' })
      archiveNote = [string]($body.archiveNote)
    }
    $sj | Add-Member -NotePropertyName $targetKey -NotePropertyValue $newObj -Force
  } else {
    $v = $entry.Value
    if ($null -ne $body.archived) {
      $v.archived = [bool]$body.archived
      $v.archivedAt = if ($v.archived) { (Get-Date).ToString('yyyy-MM-dd') } else { '' }
    }
    if ($null -ne $body.archiveNote) { $v.archiveNote = [string]$body.archiveNote }
    if ($null -ne $body.verdict -and [string]$body.verdict) { $v.verdict = [string]$body.verdict }
    if ($null -ne $body.verdictNote) { $v.verdictNote = [string]$body.verdictNote }
  }
  [IO.File]::WriteAllText($statusFile, ($sj | ConvertTo-Json -Depth 8), [Text.UTF8Encoding]::new($false))
  $builder = Join-Path $hubRoot 'templates\Build-StoriesHome.ps1'
  if (Test-Path $builder) {
    try { & $builder -RootDir $hubRoot | Out-Null } catch { }
  }
  return @{ ok = $true; key = $targetKey; folder = $folder; archived = [bool]$body.archived }
}

$mdCache = @{}
function Get-MdFiles([string]$id) {
  $c = $mdCache[$id]
  if ($c -and ((Get-Date) - $c.at).TotalMinutes -lt 5) { return $c.files }
  $root = (Get-Root $id).TrimEnd('\')
  $files = New-Object System.Collections.Generic.List[string]
  if ($id -eq 'hub') {
    foreach ($sub in 'docs', 'runbooks', 'templates') {
      $sd = Join-Path $root $sub
      if (Test-Path $sd) {
        foreach ($f in [IO.Directory]::EnumerateFiles($sd, '*.md', [IO.SearchOption]::AllDirectories)) { $files.Add($f) }
      }
    }
  } else {
    $stack = New-Object System.Collections.Generic.Stack[string]
    $stack.Push($root)
    while ($stack.Count -gt 0) {
      $d = $stack.Pop()
      try {
        foreach ($f in [IO.Directory]::EnumerateFiles($d, '*.md')) { $files.Add($f) }
        foreach ($sd in [IO.Directory]::EnumerateDirectories($d)) {
          if ((Split-Path $sd -Leaf) -notmatch $skipDirs) { $stack.Push($sd) }
        }
      } catch { }
    }
  }
  $arr = $files.ToArray()
  $mdCache[$id] = @{ at = Get-Date; files = $arr }
  return $arr
}

function Search-All([string]$q) {
  $res = New-Object System.Collections.Generic.List[object]
  if (-not $q -or $q.Length -lt 2) { return @() }
  $scopes = @(@{ id = 'hub'; name = 'QA Hub Docs' })
  foreach ($p in $cfg.products) { $scopes += @{ id = $p.id; name = $p.name } }
  foreach ($sc in $scopes) {
    $root = (Get-Root $sc.id).TrimEnd('\')
    foreach ($f in (Get-MdFiles $sc.id)) {
      $rel = $f.Substring($root.Length).TrimStart('\') -replace '\\', '/'
      $nameHit = $rel -like "*$q*"
      $txt = ''
      try {
        if ((New-Object IO.FileInfo($f)).Length -gt 2097152) { continue }
        $txt = [IO.File]::ReadAllText($f)
      } catch { continue }
      $i = $txt.IndexOf($q, [StringComparison]::OrdinalIgnoreCase)
      if ($i -ge 0 -or $nameHit) {
        $snip = ''
        if ($i -ge 0) { $s = [Math]::Max(0, $i - 60); $snip = ($txt.Substring($s, [Math]::Min(180, $txt.Length - $s)) -replace '\s+', ' ') }
        $res.Add([pscustomobject]@{ product = $sc.id; productName = $sc.name; path = $rel; snippet = $snip })
        if ($res.Count -ge 100) { return $res.ToArray() }
      }
    }
  }
  return $res.ToArray()
}

function Get-QaLinks {
  $root = Get-Root 'doe'
  $f = Join-Path $root 'qa-links.md'
  $rows = @()
  if (-not (Test-Path $f)) { return $rows }
  foreach ($ln in (Get-Content $f -Encoding UTF8)) {
    if ($ln -match '^\|\s*([0-9.]+)\s*\|\s*([^|]+?)\s*\|\s*`([^`]+)`\s*\|') {
      $rows += [pscustomobject]@{ group = $Matches[1]; app = $Matches[2]; url = $Matches[3] }
    }
  }
  return $rows
}

function Get-MediaAssets {
  $kbRoot = Get-Root 'kb'
  $istRoot = Get-Root 'ist'
  $doeShots = @()
  $shotDir = Join-Path $kbRoot 'team-ravens\02-doe-product\assets\screenshots'
  if (Test-Path $shotDir) {
    foreach ($f in (Get-ChildItem $shotDir -Filter *.png | Sort-Object Name)) {
      $doeShots += [pscustomobject]@{
        name = $f.Name; url = '/f/kb/team-ravens/02-doe-product/assets/screenshots/' + [Uri]::EscapeDataString($f.Name)
      }
    }
  }
  $figmaFrames = @()
  $figDir = Join-Path $istRoot 'Docs\figma\frames'
  if (Test-Path $figDir) {
    foreach ($f in (Get-ChildItem $figDir -Recurse -Filter *.png | Sort-Object FullName)) {
      $rel = $f.FullName.Substring($istRoot.Length).TrimStart('\') -replace '\\', '/'
      $grp = Split-Path (Split-Path $rel -Parent) -Leaf
      $figmaFrames += [pscustomobject]@{
        group = $grp; name = $f.Name; path = $rel
        url = '/f/ist/' + (($rel.Split('/') | ForEach-Object { [Uri]::EscapeDataString($_) }) -join '/')
      }
    }
  }
  $recordings = @(
    [pscustomobject]@{
      id = 'russ-ist-kt'; title = 'IST Architecture, Test BOSS, Partner Dashboard & Command Center KT'
      speaker = 'Russ Holm & Swapnil Patil'; date = '2026-11-09'; product = 'IST'
      videoUrl = '/f/ist/Docs/IST%20-%20APP%2C%20Swagger%2C%20IST%20app%20KT%20-%20Russ/IST%20-%20Model%20section%20not%20displayed%20on%20review%20screen.-20261109_164212-Meeting%20Recording.mp4'
      transcriptRoot = 'kb'; transcriptPath = 'recordings/2026-11-09-russ-holm-ist-kt.md'
    },
    [pscustomobject]@{
      id = 'aashay-emma-doe-lr-kt'; title = 'DOE End-to-End Flow, Unqork & LogRocket Masking Audit KT'
      speaker = 'Aashay, Emma & Swapnil Patil'; date = '2026-11-09'; product = 'DOE / LogRocket'
      videoUrl = '/f/logrocket/docs/DOE%20%2B%20Logrocket%20KT%20-%20Aashay%20%26%20Emma/DOE%20%2B%20Logrocket%20KT%20-%20Aashay%20%26%20Emma%20-Call%20with%20Aashay%20and%201%20other-20261109_134957-Meeting%20Recording.mp4'
      transcriptRoot = 'kb'; transcriptPath = 'recordings/2026-11-09-aashay-emma-doe-logrocket-kt.md'
    }
  )
  return [pscustomobject]@{ doeScreenshots = $doeShots; figmaFrames = $figmaFrames; recordings = $recordings }
}

function Get-SqlStatus {
  $server = 'RDRE1-QDBBEC02,5100'
  $db = 'Msvc_Onboarding'
  $conn = New-Object System.Data.SqlClient.SqlConnection("Server=$server;Database=$db;Integrated Security=True;TrustServerCertificate=True;Connection Timeout=5")
  try {
    $conn.Open()
    $cmd = $conn.CreateCommand()
    $cmd.CommandText = @"
SELECT TOP 15
  o.Id AS OnboardingId,
  COALESCE(NULLIF(o.PlanId,''), s.ArkPlanId, '') AS PlanId,
  o.PlanType,
  o.ProductOfferingKey,
  COALESCE(s.CurrentState, cs.CurrentState, 'Unknown') AS CurrentState,
  CONVERT(varchar(19), o.UpdatedDateTime, 120) AS UpdatedAt,
  (SELECT COUNT(*) FROM dbo.Document d WHERE d.OnboardingId = o.Id) AS DocCount
FROM dbo.Onboarding o
LEFT JOIN dbo.OnboardingState s ON s.OnboardingId = o.Id
LEFT JOIN dbo.CommandState cs ON cs.CorrelationId = o.Id
ORDER BY o.UpdatedDateTime DESC
"@
    $da = New-Object System.Data.SqlClient.SqlDataAdapter($cmd)
    $dt = New-Object System.Data.DataTable
    [void]$da.Fill($dt)
    $rows = @()
    foreach ($r in $dt.Rows) {
      $rows += [pscustomobject]@{
        onboardingId = [string]$r['OnboardingId']
        planId = [string]$r['PlanId']
        planType = [string]$r['PlanType']
        offering = [string]$r['ProductOfferingKey']
        state = [string]$r['CurrentState']
        updated = [string]$r['UpdatedAt']
        docs = [int]$r['DocCount']
      }
    }
    return [pscustomobject]@{ ok = $true; server = $server; database = $db; plans = $rows }
  } catch {
    return [pscustomobject]@{ ok = $false; server = $server; database = $db; error = $_.Exception.Message; plans = @() }
  } finally {
    if ($conn.State -eq 'Open') { $conn.Close() }
  }
}

$domainName = if ($cfg.domain) { [string]$cfg.domain } else { 'qahub.localhost' }
$domainBound = $false

function Get-Config {
  $listenPorts = Get-ListeningPortsSet
  $prods = @()
  foreach ($p in $cfg.products) {
    $resolvedRoot = Get-ProductRootPath $p.root
    $apps = @()
    foreach ($a in @($p.apps)) {
      if (-not $a) { continue }
      $apps += [pscustomobject]@{ id = $a.id; name = $a.name; url = $a.url; port = $a.port; up = (Test-Port $a.port $listenPorts); canStart = [bool]$a.start; note = $a.note }
    }
    $prods += [pscustomobject]@{ id = $p.id; name = $p.name; short = $p.short; root = $resolvedRoot; exists = [bool](Test-Path $resolvedRoot); intro = $p.intro; tabs = $p.tabs; apps = $apps }
  }
  return [pscustomobject]@{
    hubRoot = $hubRoot
    products = $prods
    port = $Port
    portsPool = @($Ports)
    domain = $domainName
    domainMapped = (Test-DomainMapped $domainName)
    domainBound = $domainBound
    localhostUrl = "http://localhost:$Port"
    domainUrl = "http://$domainName"
    baseUrl = $(if ($domainBound) { "http://$domainName" } else { "http://localhost:$Port" })
  }
}

function Get-Combos {
  $istRoot = Get-Root 'ist'
  $d = Join-Path $istRoot 'Docs\scenarios\combos'
  $cf = Join-Path $d 'catalog.json'
  if (-not (Test-Path $cf)) { return @() }
  $tmp = ConvertFrom-Json ([IO.File]::ReadAllText($cf))
  $cat = @($tmp | ForEach-Object { $_ })
  $notes = @()
  $nf = Join-Path $d 'notes.json'
  if (Test-Path $nf) { $nj = ConvertFrom-Json ([IO.File]::ReadAllText($nf)); $notes = @($nj.notes | ForEach-Object { $_ }) }
  $rank = @{ bug = 4; issues = 3; partial = 2; ok = 1 }
  foreach ($c in $cat) {
    $mine = @($notes | Where-Object { $n = $_; @($n.cc | Where-Object { $c.ccIds -contains $_ }).Count -gt 0 })
    $st = 'untested'; $best = 0
    foreach ($n in $mine) { $r = $rank[[string]$n.status]; if ($r -gt $best) { $best = $r; $st = [string]$n.status } }
    $c | Add-Member -NotePropertyName status -NotePropertyValue $st -Force
    $c | Add-Member -NotePropertyName notes -NotePropertyValue @($mine | ForEach-Object { [pscustomobject]@{ cc = $_.cc; status = $_.status; date = $_.date; text = $_.text; finding = $_.finding } }) -Force
  }
  return $cat
}

$qaApi = 'https://internal-api-qa.ascensus.com/onboarding/api/'
function Invoke-StudioApi([string]$method, [string]$path, $body = $null) {
  if (-not (Test-Port 5088)) { return @{ ok = $false; error = 'IST local service is not running on port 5088.' } }
  $uri = "http://localhost:5088$path"
  $args = @{ Uri = $uri; Method = $method; TimeoutSec = 90; UseBasicParsing = $true }
  if ($null -ne $body) {
    $args['ContentType'] = 'application/json'
    $args['Body'] = ($body | ConvertTo-Json -Depth 8)
  }
  try {
    $resp = Invoke-WebRequest @args
    $txt = $resp.Content
    if ($txt) {
      $trimmed = $txt.Trim()
      if ($trimmed.StartsWith('{') -or $trimmed.StartsWith('[')) { return ($txt | ConvertFrom-Json) }
    }
    return @{ ok = $true; text = $txt }
  } catch {
    $msg = $_.Exception.Message
    try {
      $rs = $_.Exception.Response.GetResponseStream()
      $raw = (New-Object IO.StreamReader($rs)).ReadToEnd()
      if ($raw) {
        try { return ($raw | ConvertFrom-Json) } catch { $msg += ' ' + $raw }
      }
    } catch { }
    return @{ ok = $false; error = $msg }
  }
}

function New-ComboLink($body) {
  $combo = @(Get-Combos | Where-Object { $_.key -eq $body.key }) | Select-Object -First 1
  if (-not $combo) { return @{ ok = $false; error = 'unknown combo key' } }
  $inst = if ($body.installationType -eq 'Transfer') { 'Transfer' } else { 'Startup' }
  $assets = 500000; if ($body.estimatedAssets -as [double]) { $assets = [double]$body.estimatedAssets }
  $prop = (Get-Date).ToString('yyMMddHHmmss')
  $p = [ordered]@{}
  foreach ($k in $combo.payload.PSObject.Properties.Name) { $p[$k] = $combo.payload.$k }
  if ($combo.repCc -eq 23) { if (-not $p['planType']) { $p['planType'] = '401(k)' }; if (-not $p['managedAccountProvider']) { $p['managedAccountProvider'] = 'None' } }
  if (-not $p['planType']) { $p['planType'] = '401(k)' }
  if (-not $p['advisorCompensationModel']) { $p['advisorCompensationModel'] = 'Fee Based' }
  foreach ($k in 'managedAccountType', 'fundListCrm', 'levelCompensationBPS', 'custodialStructure') { if ($null -eq $p[$k]) { $p.Remove($k) } }
  $p['installationType'] = $inst
  $p['estimatedAssets'] = $assets
  $p['salesProposalId'] = $prop
  $p['businessName'] = "QA combo $($combo.key) $prop"
  $p['advisorFirstName'] = 'Swapnil'; $p['advisorLastName'] = 'Patil'; $p['advisorEmailAddress'] = 'swapnil.patil@ascensus.com'
  $json = $p | ConvertTo-Json -Depth 5
  try {
    $post = Invoke-RestMethod -Uri ($qaApi + 'investments') -Method Post -Body $json -ContentType 'application/json' -TimeoutSec 60
    $get = Invoke-RestMethod -Uri ($qaApi + 'investments/' + $post.investmentId) -Method Get -TimeoutSec 60
    return @{ ok = $true; key = $combo.key; portalLink = $get.data.portalLink; commandCenterCode = $get.data.commandCenterCode; matched = @($get.data.matchedCommandCenterCodes); wantedCc = @($combo.ccIds); proposal = $prop; installationType = $inst; estimatedAssets = $assets }
  } catch {
    $msg = $_.Exception.Message
    try { $rs = $_.Exception.Response.GetResponseStream(); $msg += ' ' + (New-Object IO.StreamReader($rs)).ReadToEnd() } catch { }
    return @{ ok = $false; error = $msg }
  }
}

# Try the richest prefix set first and fall back step by step, so one denied prefix never stops the whole hub.
# (http://localhost:<port>/ always works for a normal user; 127.0.0.1 and the domain need a urlacl from Setup-QaHubDomain.ps1.)
$domainWanted = Test-DomainMapped $domainName
$loopback  = "http://localhost:$Port/"
$ip        = "http://127.0.0.1:$Port/"
$domainSet = @("http://$domainName`:80/", "http://www.$domainName`:80/")
$attempts = @()
if ($domainWanted) {
  $attempts += ,@{ prefixes = @($loopback, $ip) + $domainSet; domain = $true }
  $attempts += ,@{ prefixes = @($loopback) + $domainSet;      domain = $true }
}
$attempts += ,@{ prefixes = @($loopback, $ip); domain = $false }
$attempts += ,@{ prefixes = @($loopback);      domain = $false }

$listener = $null
$lastErr = ''
foreach ($a in $attempts) {
  $try = New-Object Net.HttpListener
  foreach ($pfx in $a.prefixes) { $try.Prefixes.Add($pfx) }
  try {
    $try.Start()
    $listener = $try
    $domainBound = [bool]$a.domain
    break
  } catch {
    $lastErr = $_.Exception.Message
    try { $try.Close() } catch { }
  }
}
if (-not $listener) { throw "Cannot listen on port $Port ($lastErr). Try another port or run Setup-QaHubDomain.ps1." }

# Pre-warm search markdown cache once at startup
foreach ($scId in (@('hub') + @($cfg.products | ForEach-Object { $_.id }))) { try { $null = Get-MdFiles $scId } catch { } }

# Write active runtime metadata (non-sensitive port/URL status only)
try {
  $rt = [pscustomobject]@{
    pid = $PID
    port = $Port
    portsPool = @($Ports)
    localhostUrl = "http://localhost:$Port/"
    domainUrl = "http://$domainName/"
    domainBound = $domainBound
    startedAt = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
  }
  [IO.File]::WriteAllText($runtimeFile, ($rt | ConvertTo-Json -Depth 4), [Text.UTF8Encoding]::new($false))
} catch { }

$launchUrl = if ($domainBound) { "http://$domainName/" } else { "http://localhost:$Port/" }
Write-Host "QA Hub running at http://localhost:$Port/  (Port pool: $($Ports -join ', '))" -ForegroundColor Green
if ($domainBound) {
  Write-Host "Local Domain ACTIVE: http://$domainName/ (routed to active QA Hub listener)" -ForegroundColor Cyan
} else {
  Write-Host "Local Domain ($domainName) not bound yet - run Setup-QaHubDomain.ps1 once as Administrator to enable http://$domainName/" -ForegroundColor Yellow
}
foreach ($p in $cfg.products) {
  $rp = Get-ProductRootPath $p.root
  Write-Host ("  {0,-10} {1}  {2}" -f $p.id, $(if (Test-Path $rp) { 'found  ' } else { 'MISSING' }), $rp)
}
# Apps flagged "autostart": true in hub.config.json (IST Studio) come up with the hub.
foreach ($p in $cfg.products) {
  foreach ($a in @($p.apps)) {
    if (-not $a -or -not $a.autostart -or -not $a.start) { continue }
    try {
      if (Test-Port $a.port) { Write-Host "  autostart: $($a.id) already running on $($a.port)"; continue }
      $prodRootAuto = Get-ProductRootPath $p.root
      $scriptAuto = Join-Path $prodRootAuto $a.start
      if (-not (Test-Path $scriptAuto)) { Write-Host "  autostart: $($a.id) script missing: $scriptAuto" -ForegroundColor Yellow; continue }
      Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$scriptAuto`"" -WorkingDirectory $prodRootAuto -WindowStyle Minimized
      Write-Host "  autostart: $($a.id) starting on port $($a.port) (20 to 40 seconds)" -ForegroundColor Cyan
    } catch { Write-Host "  autostart: $($a.id) failed: $($_.Exception.Message)" -ForegroundColor Yellow }
  }
}
if (-not $NoBrowser) {
  Start-Process $launchUrl
  if ($OpenBoth -and $domainBound) { Start-Process "http://localhost:$Port/" }
}

while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  try {
    Add-CorsHeaders $ctx
    if ($ctx.Request.HttpMethod -eq 'OPTIONS') {
      $ctx.Response.StatusCode = 204
      continue
    }
    $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath)
    $qs = $ctx.Request.QueryString
    if ($path -eq '/' -or $path -eq '/index.html') { Send-File $ctx (Join-Path $ui 'index.html') }
    elseif ($path -eq '/stories-home' -or $path -eq '/stories-home.html') {
      $sh = Join-Path $hubRoot 'stories-home.html'
      if (Test-Path $sh) { Send-File $ctx $sh } else { $ctx.Response.StatusCode = 404 }
    }
    elseif ($path -eq '/onboarding-access' -or $path -eq '/onboarding-access.html') {
      $oa = Join-Path $hubRoot 'onboarding-access.html'
      if (Test-Path $oa) { Send-File $ctx $oa } else { $ctx.Response.StatusCode = 404 }
    }
    elseif ($path -eq '/api/config') { Send-Json $ctx (Get-Config) }
    elseif ($path -eq '/api/stories') { Send-Json $ctx @(Get-Stories $qs['p']) }
    elseif ($path -eq '/api/stories/catalog') { Send-Json $ctx @(Get-StoriesCatalog) }
    elseif ($path -eq '/api/stories/status' -and $ctx.Request.HttpMethod -eq 'POST') {
      if ($ctx.Request.Headers['X-QaHub'] -ne '1') { Send-Json $ctx @{ ok = $false; error = 'missing header' } 400 }
      else {
        $sr = New-Object IO.StreamReader($ctx.Request.InputStream, [Text.Encoding]::UTF8); $body = $sr.ReadToEnd() | ConvertFrom-Json
        Send-Json $ctx (Update-StoryStatus $body)
      }
    }
    elseif ($path -eq '/api/bookmarks') {
      $bf = Join-Path $dataDir 'bookmarks.json'
      if (Test-Path $bf) { Send-File $ctx $bf } else { Send-Json $ctx @{ groups = @() } }
    }
    elseif ($path -eq '/api/gaps' -and $ctx.Request.HttpMethod -eq 'GET') {
      $gf = Join-Path $dataDir 'knowledge-gaps.json'
      if (Test-Path $gf) { Send-File $ctx $gf } else { Send-Json $ctx @() }
    }
    elseif ($path -eq '/api/gaps' -and $ctx.Request.HttpMethod -eq 'POST') {
      if ($ctx.Request.Headers['X-QaHub'] -ne '1') { Send-Json $ctx @{ ok = $false; error = 'missing header' } 400 }
      else {
        $sr = New-Object IO.StreamReader($ctx.Request.InputStream, [Text.Encoding]::UTF8); $body = $sr.ReadToEnd() | ConvertFrom-Json
        $gf = Join-Path $dataDir 'knowledge-gaps.json'
        $arr = @(ConvertFrom-Json ([IO.File]::ReadAllText($gf, [Text.Encoding]::UTF8)) | ForEach-Object { $_ })
        $hit = $false
        foreach ($g in $arr) {
          if ($g.id -eq $body.id) {
            if ($null -ne $body.status) { $g.status = [string]$body.status }
            if ($null -ne $body.question) { $g.question = [string]$body.question }
            $hit = $true
          }
        }
        if (-not $hit -and $body.topic) {
          $arr += [pscustomobject]@{
            id = 'gap-' + (Get-Date).ToString('yyyyMMddHHmmss')
            topic = [string]$body.topic; system = [string]$body.system
            status = $(if ($body.status) { [string]$body.status } else { 'Open' })
            askWho = [string]$body.askWho; question = [string]$body.question
          }
        }
        [IO.File]::WriteAllText($gf, (ConvertTo-Json -InputObject $arr -Depth 6), [Text.UTF8Encoding]::new($false))
        Send-Json $ctx @{ ok = $true; count = $arr.Count }
      }
    }
    elseif ($path -eq '/api/media') { Send-Json $ctx (Get-MediaAssets) }
    elseif ($path -eq '/api/sql/status') { Send-Json $ctx (Get-SqlStatus) }
    elseif ($path -eq '/api/dir') {
      $r = List-Dir $qs['p'] $qs['path']
      if ($null -eq $r) { Send-Json $ctx @{ error = 'not found' } 404 } else { Send-Json $ctx @($r) }
    }
    elseif ($path -eq '/api/search') { Send-Json $ctx @(Search-All $qs['q']) }
    elseif ($path -eq '/api/qalinks') { Send-Json $ctx @(Get-QaLinks) }
    elseif ($path -eq '/api/commandcenter') {
      $istRoot = Get-Root 'ist'
      $f = Join-Path $istRoot 'IstStudio\App_Data\command-center.json'
      $j = Get-Content $f -Raw -Encoding UTF8 | ConvertFrom-Json
      $rows = @($j.rows); if (-not $rows) { $rows = @($j) }
      Send-Json $ctx $rows
    }
    elseif ($path -eq '/api/payloads') {
      $istRoot = Get-Root 'ist'
      $d = Join-Path $istRoot 'Docs\scenarios\payloads'
      $o = @()
      if (Test-Path $d) { foreach ($f in (Get-ChildItem $d -Filter *.json | Sort-Object Name)) { $o += [pscustomobject]@{ key = $f.BaseName; json = [IO.File]::ReadAllText($f.FullName) } } }
      Send-Json $ctx $o
    }
    elseif ($path -eq '/api/combos') { Send-Json $ctx @(Get-Combos) }
    elseif ($path -eq '/api/makelink' -and $ctx.Request.HttpMethod -eq 'POST') {
      if ($ctx.Request.Headers['X-QaHub'] -ne '1') { Send-Json $ctx @{ ok = $false; error = 'missing header' } 400 }
      else {
        $sr = New-Object IO.StreamReader($ctx.Request.InputStream); $body = $sr.ReadToEnd() | ConvertFrom-Json
        Send-Json $ctx (New-ComboLink $body)
      }
    }
    elseif ($path -eq '/api/ist/registry' -and $ctx.Request.HttpMethod -eq 'GET') {
      $istRoot = Get-Root 'ist'
      $regPath = Join-Path $istRoot 'Docs\qa-investment-registry.json'
      if (-not (Test-Path $regPath)) { Send-Json $ctx @{ updated = $null; investments = @() } }
      else {
        $raw = Get-Content $regPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $base = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus'
        $list = @($raw.investments) | ForEach-Object {
          $id = $_.investmentId
          $loadUrl = $base + '#/workflow/ist/loadingpage?investmentId=' + $id + '&userRole=Advisor'
          $lineupUrl = $base + '#/workflow/ist/istfundlineupopenarc/submission/6b1b1c5104a2a1493d35942c?investmentId=' + $id + '&userRole=Advisor'
          [pscustomobject]@{
            scenarioKey         = $_.scenarioKey
            commandCenterCode   = $_.commandCenterCode
            proposalId          = $_.proposalId
            investmentId        = $_.investmentId
            purpose             = $_.purpose
            created             = $_.created
            status              = $_.status
            loadingPageUrl      = $loadUrl
            fundLineupUrl       = $lineupUrl
          }
        }
        Send-Json $ctx @{ updated = $raw.updated; notes = $raw.notes; investments = $list }
      }
    }
    elseif ($path -eq '/api/ist/links') {
      if ($ctx.Request.HttpMethod -eq 'GET') {
        $istRoot = Get-Root 'ist'
        $runsPath = Join-Path $istRoot 'IstStudio\App_Data\runs.json'
        if (-not (Test-Path $runsPath)) { Send-Json $ctx @() }
        else {
          $runs = Get-Content $runsPath -Raw -Encoding UTF8 | ConvertFrom-Json
          Send-Json $ctx @($runs)
        }
      } elseif ($ctx.Request.HttpMethod -eq 'POST') {
        if ($ctx.Request.Headers['X-QaHub'] -ne '1') { Send-Json $ctx @{ ok = $false; error = 'missing header' } 400 }
        else {
          $sr = New-Object IO.StreamReader($ctx.Request.InputStream, [Text.Encoding]::UTF8); $body = $sr.ReadToEnd() | ConvertFrom-Json
          Send-Json $ctx (Invoke-StudioApi 'POST' '/api/links' $body)
        }
      } else {
        Send-Json $ctx @{ ok = $false; error = 'method not allowed' } 405
      }
    }
    elseif ($path -eq '/api/ist/linkstatus' -and $ctx.Request.HttpMethod -eq 'POST') {
      if ($ctx.Request.Headers['X-QaHub'] -ne '1') { Send-Json $ctx @{ ok = $false; error = 'missing header' } 400 }
      else {
        $sr = New-Object IO.StreamReader($ctx.Request.InputStream, [Text.Encoding]::UTF8); $body = $sr.ReadToEnd() | ConvertFrom-Json
        if (-not $body.investmentId) { Send-Json $ctx @{ ok = $false; error = 'investmentId required' } 400 }
        else {
          $istRoot = Get-Root 'ist'
          $runsPath = Join-Path $istRoot 'IstStudio\App_Data\runs.json'
          $runs = @()
          if (Test-Path $runsPath) { $runs = @(Get-Content $runsPath -Raw -Encoding UTF8 | ConvertFrom-Json) }
          $hit = $runs | Where-Object { $_.investmentId -eq $body.investmentId } | Select-Object -First 1
          if (-not $hit) { Send-Json $ctx @{ ok = $false; error = 'No run with that investment id on this machine.' } 404 }
          else {
            $hit.status = [string]$body.status
            if ($body.note -ne $null) { $hit.note = [string]$body.note }
            $hit | Add-Member -NotePropertyName statusUpdatedAt -NotePropertyValue (Get-Date).ToString('o') -Force
            [IO.File]::WriteAllText($runsPath, ($runs | ConvertTo-Json -Depth 8), [Text.UTF8Encoding]::new($false))
            Send-Json $ctx @{ ok = $true; investmentId = $body.investmentId; status = $body.status }
          }
        }
      }
    }
    elseif ($path -eq '/api/start' -and $ctx.Request.HttpMethod -eq 'POST') {
      $sr = New-Object IO.StreamReader($ctx.Request.InputStream); $body = $sr.ReadToEnd() | ConvertFrom-Json
      $p = $cfg.products | Where-Object { $_.id -eq $body.product } | Select-Object -First 1
      $a = @($p.apps) | Where-Object { $_.id -eq $body.app } | Select-Object -First 1
      $prodRoot = Get-Root $body.product
      if (-not $a -or -not $a.start -or -not $prodRoot) { Send-Json $ctx @{ error = 'not allowed' } 400 }
      elseif (Test-Port $a.port) { Send-Json $ctx @{ ok = $true; message = 'already running' } }
      else {
        $script = Join-Path $prodRoot $a.start
        Start-Process powershell -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$script`"" -WorkingDirectory $prodRoot -WindowStyle Minimized
        Send-Json $ctx @{ ok = $true; message = 'starting, give it 20 to 40 seconds' }
      }
    }
    elseif ($path -like '/f/*') {
      $parts = $path.Substring(3).Split('/', 2)
      $full = Resolve-Safe $parts[0] $(if ($parts.Count -gt 1) { $parts[1] } else { '' })
      if ($full -and (Test-Path $full -PathType Leaf)) { Send-File $ctx $full } else { $ctx.Response.StatusCode = 404 }
    }
    elseif ($path -match '^/(products|knowledge|docs|templates|runbooks)/(.+)$') {
      $full = Resolve-Safe 'hub' ($Matches[1] + '/' + $Matches[2])
      if ($full -and (Test-Path $full -PathType Leaf)) { Send-File $ctx $full } else { $ctx.Response.StatusCode = 404 }
    }
    elseif ($path -like '/ui/*') {
      $full = Join-Path $ui ($path.Substring(4) -replace '/', '\')
      if ((Test-Path $full -PathType Leaf) -and ([IO.Path]::GetFullPath($full)).StartsWith($ui)) { Send-File $ctx $full } else { $ctx.Response.StatusCode = 404 }
    }
    else { $ctx.Response.StatusCode = 404 }
  } catch {
    try { Send-Json $ctx @{ error = $_.Exception.Message } 500 } catch { }
  } finally {
    try { $ctx.Response.Close() } catch { }
  }
}
