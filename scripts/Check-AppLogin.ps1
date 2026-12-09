<#
.SYNOPSIS
  Opens QA / DEV / TOOLS links in Microsoft Edge (your normal signed-in profile), reads each page TITLE and safe address,
  and classifies it as signed-in / needs-login / error. Read-only: it never types, clicks, or reads page content.
.DESCRIPTION
  - Skips PRO completely (same guard as Test-AppLinks.ps1). Only bookmarks.json links in QA / DEV / TOOLS groups are used.
  - One Edge window is opened for the whole batch and (unless -KeepOpen) closed at the end.
  - Query strings and fragments are dropped from every address that is printed or saved, so tokens never reach a file.
  - Output goes to the console and (with -Save) to hub-data\login-check.json (title, host+path, class only).
.EXAMPLE
  .\scripts\Check-AppLogin.ps1 -Names 'Outlook on the Web','SharePoint — Team White Home'
  .\scripts\Check-AppLogin.ps1 -Group 'work-tools' -Save
#>
param(
  [string[]]$Names = @(),
  [string[]]$Urls = @(),
  [string]$Group = '',
  [int]$MaxWaitSec = 14,
  [switch]$KeepOpen,
  [switch]$Save
)
$ErrorActionPreference = 'Stop'
$hubRoot = Split-Path $PSScriptRoot -Parent
$bm = Get-Content (Join-Path $hubRoot 'hub-data\bookmarks.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$proHostRegex = '^(retsupport\.unqork\.io|secure\.ascensus\.com|internal-api\.ascensus\.com|cliff\.internal\.ascensus\.com)$'

Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes
Add-Type @"
using System; using System.Runtime.InteropServices;
public static class WinApi { [DllImport("user32.dll")] public static extern bool ShowWindow(IntPtr h, int n); }
"@

function Get-SafeUrl([string]$u) {
  if (-not $u) { return '' }
  $x = $u.Trim()
  if ($x -notmatch '^[a-z]+://') { $x = 'https://' + $x }
  try { $uri = [Uri]$x; return ($uri.Scheme + '://' + $uri.Host + $uri.AbsolutePath) } catch { return '(unreadable)' }
}

# ---- build the work list (never PRO) ----
$work = New-Object System.Collections.Generic.List[object]
foreach ($g in $bm.groups) {
  if ($g.id -eq 'pro-swapnil' -or $g.env -eq 'PRO') { continue }
  if ($Group -and $g.id -ne $Group) { continue }
  foreach ($l in $g.links) {
    if ($Names.Count -gt 0 -and ($Names -notcontains $l.name)) { continue }
    if ($Urls.Count -gt 0 -and ($Urls -notcontains $l.url)) { continue }
    $h = ([Uri]$l.url).Host
    if ($h -match $proHostRegex -or $h -in 'localhost', '127.0.0.1') { continue }
    $work.Add([pscustomobject]@{ name = $l.name; url = $l.url; group = $g.title; env = $g.env; declaredAuth = $l.auth })
  }
}
if ($work.Count -eq 0) { Write-Host 'Nothing to check (names did not match, or all were PRO/local).'; return }

function Get-EdgeWindows {
  $root = [Windows.Automation.AutomationElement]::RootElement
  $c = New-Object Windows.Automation.PropertyCondition([Windows.Automation.AutomationElement]::ClassNameProperty, 'Chrome_WidgetWin_1')
  $res = @()
  foreach ($w in $root.FindAll([Windows.Automation.TreeScope]::Children, $c)) {
    if ($w.Current.Name -match 'Edge') { $res += $w }
  }
  return $res
}
function Get-Address($win) {
  $cond = New-Object Windows.Automation.PropertyCondition([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::Edit)
  foreach ($e in $win.FindAll([Windows.Automation.TreeScope]::Descendants, $cond)) {
    if ($e.Current.Name -match 'Address and search bar') {
      try { return $e.GetCurrentPattern([Windows.Automation.ValuePattern]::Pattern).Current.Value } catch { return '' }
    }
  }
  return ''
}
function Get-Class([string]$title, [string]$addr) {
  $t = $title
  if ($t -match "can.t reach|ERR_|isn.t working|not found|404|privacy error|refused|Problem loading|timed out|This page can.t be displayed|DNS_PROBE") { return 'error' }
  if ($t -match 'sign in|sign-in|signin|log in|login|pick an account|verify your identity|authenticator|secureauth|single sign|okta|Google Accounts|Unqork Employee|Sign into') { return 'needs-login' }
  if ($addr -match 'login\.microsoftonline|accounts\.google|/login|/signin|/auth/|secureauth|mfa(dev|qa)\.ascensus') { return 'needs-login' }
  return 'loaded'
}

$before = @(Get-EdgeWindows | ForEach-Object { $_.Current.NativeWindowHandle })

# first URL in a NEW window (so the whole batch can be closed cleanly), the rest as tabs in that same window
$results = New-Object System.Collections.Generic.List[object]
$first = $true
$myHwnd = 0
foreach ($it in $work) {
  if ($first) {
    Start-Process msedge.exe -ArgumentList @('--new-window', $it.url)
    $first = $false
    $deadline = (Get-Date).AddSeconds(12)
    while ((Get-Date) -lt $deadline -and $myHwnd -eq 0) {
      Start-Sleep -Milliseconds 500
      foreach ($w in (Get-EdgeWindows)) { $h = $w.Current.NativeWindowHandle; if ($before -notcontains $h) { $myHwnd = $h; break } }
    }
    if ($myHwnd -ne 0) { [void][WinApi]::ShowWindow([IntPtr]$myHwnd, 6) }  # 6 = minimize (keeps it out of your way)
  } else {
    Start-Process msedge.exe -ArgumentList @($it.url)
  }
  # wait for the title to settle
  $last = ''; $same = 0; $title = ''; $addr = ''
  $deadline = (Get-Date).AddSeconds($MaxWaitSec)
  while ((Get-Date) -lt $deadline) {
    Start-Sleep -Milliseconds 1000
    $win = $null
    foreach ($w in (Get-EdgeWindows)) { if ($w.Current.NativeWindowHandle -eq $myHwnd) { $win = $w; break } }
    if (-not $win) { continue }
    $title = ($win.Current.Name -replace '\s*-\s*(Work|Personal)\s*-\s*Microsoft.?\s*Edge$', '' -replace '\s*-\s*Microsoft.?\s*Edge$', '')
    $addr = Get-Address $win
    if ($title -eq $last -and $title) { $same++ } else { $same = 0; $last = $title }
    if ($same -ge 2) { break }
  }
  $class = Get-Class $title $addr
  $safe = Get-SafeUrl $addr
  $row = [pscustomobject]@{ name = $it.name; env = $it.env; declaredAuth = $it.declaredAuth; class = $class; title = $title; landedOn = $safe }
  $results.Add($row)
  Write-Host ("{0,-11} {1,-44} | {2}" -f $class, ($it.name.Substring(0, [Math]::Min(44, $it.name.Length))), $title)
}

if (-not $KeepOpen -and $myHwnd -ne 0) {
  foreach ($w in (Get-EdgeWindows)) {
    if ($w.Current.NativeWindowHandle -eq $myHwnd) {
      try { $w.GetCurrentPattern([Windows.Automation.WindowPattern]::Pattern).Close() } catch { }
    }
  }
} elseif ($KeepOpen -and $myHwnd -ne 0) {
  [void][WinApi]::ShowWindow([IntPtr]$myHwnd, 9)  # restore so you can sign in
}

if ($Save) {
  $p = Join-Path $hubRoot 'hub-data\login-check.json'
  $payload = [pscustomobject]@{ checkedAt = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss'); note = 'Tab title + host/path only. Query strings dropped. No passwords, tokens or page content.'; results = $results }
  [IO.File]::WriteAllText($p, ($payload | ConvertTo-Json -Depth 4), (New-Object Text.UTF8Encoding($false)))
  Write-Host "Saved $p"
}
