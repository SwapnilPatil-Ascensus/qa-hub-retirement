<#
.SYNOPSIS
  Read-only reachability check of every QA / DEV / TOOLS link in hub-data\bookmarks.json.
.DESCRIPTION
  - Sends ONE plain GET per link (no redirects followed, Windows integrated auth enabled) and records only:
    HTTP status, redirect host, and a class (open / sso / windows-auth / forbidden / unreachable).
  - NEVER touches PRO: the 'pro-swapnil' group and any PRO host are skipped before any request is sent.
  - Writes hub-data\link-check.json (host + path only, no query strings, no tokens, no cookies, no passwords).
  Windows PowerShell 5.1, no external installs.
.EXAMPLE
  .\scripts\Test-AppLinks.ps1
#>
param(
  [int]$TimeoutSec = 15
)
$ErrorActionPreference = 'Stop'
$hubRoot = Split-Path $PSScriptRoot -Parent
$bmPath  = Join-Path $hubRoot 'hub-data\bookmarks.json'
$outPath = Join-Path $hubRoot 'hub-data\link-check.json'

# Hard PRO guard (matches AGENTS.md): these hosts are NEVER requested.
$proHostRegex = '^(retsupport\.unqork\.io|secure\.ascensus\.com|internal-api\.ascensus\.com|cliff\.internal\.ascensus\.com)$'

Add-Type -AssemblyName System.Net.Http
$bm = Get-Content $bmPath -Raw -Encoding UTF8 | ConvertFrom-Json

$items = New-Object System.Collections.Generic.List[object]
foreach ($g in $bm.groups) {
  if ($g.id -eq 'pro-swapnil' -or $g.env -eq 'PRO') { continue }
  foreach ($l in $g.links) {
    $uri = $null
    try { $uri = [Uri]$l.url } catch { continue }
    if ($uri.Host -match $proHostRegex) { continue }
    $items.Add([pscustomobject]@{ group = $g.title; env = $g.env; name = $l.name; url = $l.url; auth = $l.auth; host = $uri.Host; path = $uri.AbsolutePath })
  }
}

$handler = New-Object System.Net.Http.HttpClientHandler
$handler.AllowAutoRedirect = $false
$handler.UseDefaultCredentials = $true
$client = New-Object System.Net.Http.HttpClient($handler)
$client.Timeout = [TimeSpan]::FromSeconds($TimeoutSec + 5)
$client.DefaultRequestHeaders.UserAgent.ParseAdd('Mozilla/5.0 QAHub-LinkCheck')

$jobs = foreach ($it in $items) {
  if ($it.host -in 'localhost', '127.0.0.1') { [pscustomobject]@{ item = $it; task = $null; cts = $null; started = Get-Date }; continue }
  $cts = New-Object Threading.CancellationTokenSource
  $cts.CancelAfter([TimeSpan]::FromSeconds($TimeoutSec))
  $t = $client.GetAsync($it.url, [System.Net.Http.HttpCompletionOption]::ResponseHeadersRead, $cts.Token)
  [pscustomobject]@{ item = $it; task = $t; cts = $cts; started = Get-Date }
}

$results = New-Object System.Collections.Generic.List[object]
foreach ($j in $jobs) {
  $it = $j.item
  $status = $null; $redirHost = ''; $class = 'unreachable'; $detail = ''
  if ($null -eq $j.task) {
    $detail = 'local app (not probed here)'; $class = 'local'
  } else {
    try {
      $resp = $j.task.GetAwaiter().GetResult()
      $status = [int]$resp.StatusCode
      if ($resp.Headers.Location) {
        try { $redirHost = ([Uri]$resp.Headers.Location.ToString()).Host } catch { $redirHost = '' }
      }
      $wwwAuth = ''
      if ($resp.Headers.WwwAuthenticate) { $wwwAuth = ($resp.Headers.WwwAuthenticate | ForEach-Object { $_.Scheme }) -join ',' }
      if ($status -ge 200 -and $status -lt 300) {
        $class = 'open'
      } elseif ($status -ge 300 -and $status -lt 400) {
        if ($redirHost -match 'login\.microsoftonline|login\.live|sts\.|adfs|okta|accounts\.google|mfa[a-z]*\.ascensus|secureauth|sso|auth') { $class = 'sso' }
        elseif ($redirHost -and $redirHost -ne $it.host) { $class = 'redirect' }
        else { $class = 'redirect-same-host' }
      } elseif ($status -eq 401) {
        $class = 'windows-auth'; $detail = $wwwAuth
      } elseif ($status -eq 403) {
        $class = 'forbidden'
      } elseif ($status -ge 500) {
        $class = 'server-error'
      } else {
        $class = "http-$status"
      }
      $resp.Dispose()
    } catch {
      $m = $_.Exception
      while ($m.InnerException) { $m = $m.InnerException }
      $detail = $m.Message
      if ($detail -match 'canceled|timed out|timeout') { $class = 'timeout' }
      elseif ($detail -match 'could not be resolved|No such host|name or service') { $class = 'dns-fail' }
      else { $class = 'unreachable' }
    }
  }
  $results.Add([pscustomobject]@{
    group = $it.group; env = $it.env; name = $it.name
    host = $it.host; path = $it.path; declaredAuth = $it.auth
    status = $status; class = $class; redirectHost = $redirHost; detail = $detail
  })
}
$client.Dispose()

$payload = [pscustomobject]@{
  checkedAt = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
  note = 'Automated reachability only. Login state is confirmed by hand. PRO hosts are never requested. No query strings or tokens are stored.'
  count = $results.Count
  results = $results
}
[IO.File]::WriteAllText($outPath, ($payload | ConvertTo-Json -Depth 5), (New-Object Text.UTF8Encoding($false)))

$results | Group-Object class | Sort-Object Count -Descending | ForEach-Object { '{0,-20} {1}' -f $_.Name, $_.Count }
Write-Host "`nWrote $outPath"
