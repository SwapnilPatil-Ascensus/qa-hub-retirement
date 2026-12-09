<#
.SYNOPSIS
  Handles one-click launches from stories-home.html (qahub://start, qahub://setup-domain, qahub://stop) or Desktop shortcut.
.DESCRIPTION
  Every action is logged to hub-data\launcher.log (no secrets) so a button that "does nothing" can be diagnosed.
  setup-domain opens a VISIBLE Administrator window (UAC prompt) that stays open until you press Enter,
  then starts QA Hub back in your normal (non-admin) session so "Stop App" can still stop it.
#>
param(
  [string]$Uri = 'qahub://start'
)
$ErrorActionPreference = 'Stop'
$hubRoot = $PSScriptRoot
$logDir  = Join-Path $hubRoot 'hub-data'
$logFile = Join-Path $logDir 'launcher.log'

function Write-Log([string]$msg) {
  try {
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
    Add-Content -Path $logFile -Value ("{0}  {1}" -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'), $msg) -Encoding UTF8
  } catch { }
}

function Stop-Hub {
  $oldProcs = Get-CimInstance Win32_Process -Filter "Name='powershell.exe' OR Name='pwsh.exe'" -ErrorAction SilentlyContinue |
    Where-Object { $_.ProcessId -ne $PID -and $_.CommandLine -match 'Start-QaHub\.ps1' }
  foreach ($op in $oldProcs) {
    try { Stop-Process -Id $op.ProcessId -Force -ErrorAction Stop; Write-Log "stopped hub pid $($op.ProcessId)" }
    catch { Write-Log "could not stop pid $($op.ProcessId): $($_.Exception.Message) (if the hub was started as Administrator, close its window by hand)" }
  }
}

function Start-Hub {
  $starter = Join-Path $hubRoot 'Start-QaHub.ps1'
  Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$starter`"" -WorkingDirectory $hubRoot -WindowStyle Minimized | Out-Null
  Write-Log 'started Start-QaHub.ps1'
}

try {
  $cmd = 'start'
  if ($Uri -match '^qahub://([^/?#]+)') { $cmd = $Matches[1].ToLower() }
  Write-Log "launcher called: uri=$Uri cmd=$cmd"

  switch ($cmd) {
    'stop' { Stop-Hub }
    'setup-domain' {
      $setup = Join-Path $hubRoot 'Setup-QaHubDomain.ps1'
      if (-not (Test-Path $setup)) { throw "Setup-QaHubDomain.ps1 not found at $setup" }
      Write-Log 'requesting UAC for Setup-QaHubDomain.ps1'
      # Visible admin window that stays open (no -NoPause) so any error or success is readable.
      $p = Start-Process powershell -Verb RunAs -Wait -PassThru -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$setup`" -NoElevate"
      Write-Log "setup window closed, exit code $($p.ExitCode)"
      # Restart the hub in the normal (non-admin) session so Stop App keeps working.
      Stop-Hub
      Start-Sleep -Milliseconds 400
      Start-Hub
    }
    default {
      Stop-Hub
      Start-Sleep -Milliseconds 400
      Start-Hub
    }
  }
  exit 0
} catch {
  Write-Log "ERROR: $($_.Exception.Message)"
  exit 1
}
