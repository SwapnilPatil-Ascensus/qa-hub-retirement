#Requires -Version 5.1
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

Write-Host "Using python:" -NoNewline
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) {
  Write-Host ""
  Write-Error "Python not found on PATH. See docs/SETUP-WINDOWS.md"
}
Write-Host " $($py.Source)"

& python -m venv .venv
& .\.venv\Scripts\python.exe -m pip install -U pip
& .\.venv\Scripts\pip.exe install -e ".[dev]"
& .\.venv\Scripts\python.exe -m playwright install chromium
Write-Host "Done. Activate: .\.venv\Scripts\Activate.ps1"
