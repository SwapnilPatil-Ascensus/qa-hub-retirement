#Requires -Version 5.1
<#
.SYNOPSIS
  Run LogRocket masking audit (CLI) using project venv if present.
#>
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

$py = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $py)) {
  Write-Host "Create venv first: python -m venv .venv ; .\.venv\Scripts\pip install -e . ; playwright install chromium" -ForegroundColor Yellow
  exit 1
}

& $py -m logpocket.cli.run_masking_audit @args
exit $LASTEXITCODE
