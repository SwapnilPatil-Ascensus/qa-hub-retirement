<#
.SYNOPSIS
  One-time Administrator setup to enable http://qahub.localhost/ for QA Hub.
.DESCRIPTION
  qahub.localhost needs NO hosts-file change: Edge/Chrome resolve every *.localhost name to this PC by themselves.
  (On this company PC the hosts file is locked to the RSD\FILE_Modify_HOSTS group, so editing it is not possible.)
  This script only:
    1. Registers netsh HTTP URL ACLs for http://qahub.localhost:80/, http://www.qahub.localhost:80/ and http://localhost:5090..5095/
       so a normal non-admin Start-QaHub.ps1 can bind them.
    2. Proves the reservation works by opening and closing a test listener on port 80.
  The window stays open until you press Enter, and every step is logged to hub-data\domain-setup.log.
#>
param(
  [switch]$NoElevate,
  [switch]$LaunchAfter,   # kept for compatibility; Launch-QaHub.ps1 restarts the hub in the normal session instead
  [switch]$NoPause
)
$ErrorActionPreference = 'Stop'
$domain  = 'qahub.localhost'
$logFile = Join-Path $PSScriptRoot 'hub-data\domain-setup.log'
function Write-Log([string]$msg) {
  try {
    $d = Split-Path $logFile
    if (-not (Test-Path $d)) { New-Item -ItemType Directory -Path $d -Force | Out-Null }
    Add-Content -Path $logFile -Value ("{0}  {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $msg) -Encoding UTF8
  } catch { }
}

$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$isAdmin = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
  if ($NoElevate) {
    Write-Log 'ERROR: not Administrator and -NoElevate set'
    Write-Host 'Administrator privileges are required to register netsh http urlacl.' -ForegroundColor Red
    if (-not $NoPause) { Read-Host 'Press Enter to close' }
    exit 1
  }
  $extra = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$PSCommandPath`"", '-NoElevate')
  if ($NoPause) { $extra += '-NoPause' }
  Write-Host "Requesting Administrator prompt (UAC) to configure http://$domain/ ..." -ForegroundColor Yellow
  Start-Process powershell -Verb RunAs -ArgumentList ($extra -join ' ') -Wait
  exit 0
}

$exitCode = 0
try {
  Write-Log 'setup started (Administrator)'
  $urls = @("http://${domain}:80/", "http://www.${domain}:80/")
  foreach ($p in 5090..5095) { $urls += "http://localhost:$p/"; $urls += "http://127.0.0.1:$p/" }
  $failed = 0
  foreach ($url in $urls) {
    & netsh http delete urlacl url=$url 2>$null | Out-Null
    $out = & netsh http add urlacl url=$url user=Everyone 2>&1
    if ($LASTEXITCODE -eq 0) {
      Write-Host "Registered URL ACL: $url" -ForegroundColor Green
      Write-Log "urlacl ok $url"
    } else {
      $failed++
      Write-Host "Warning registering ${url}: $out" -ForegroundColor Yellow
      Write-Log "urlacl WARN $url :: $out"
    }
  }

  # Prove port 80 on the new name can actually be bound.
  $canBind = $false
  try {
    $t = New-Object Net.HttpListener
    $t.Prefixes.Add("http://${domain}:80/")
    $t.Start(); $t.Stop(); $t.Close()
    $canBind = $true
    Write-Host "Test listener on http://${domain}:80/ works." -ForegroundColor Green
  } catch {
    Write-Host "Could not bind http://${domain}:80/ : $($_.Exception.Message)" -ForegroundColor Red
    Write-Host '(Something else may already use port 80. QA Hub still works at http://localhost:5090/.)' -ForegroundColor Yellow
  }

  if ($canBind) {
    Write-Host "`nDone! http://$domain/ is ready. QA Hub will restart in your normal session." -ForegroundColor Green
    Write-Log 'setup finished OK'
  } else {
    $exitCode = 2
    Write-Log 'setup finished but test bind on port 80 failed'
  }
} catch {
  $exitCode = 1
  Write-Host "`nSetup FAILED: $($_.Exception.Message)" -ForegroundColor Red
  Write-Log "setup FAILED: $($_.Exception.Message)"
}

if (-not $NoPause) { Read-Host 'Press Enter to close' }
exit $exitCode
