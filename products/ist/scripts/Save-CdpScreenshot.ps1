<#
.SYNOPSIS
  Turns a saved browser CDP screenshot response (Page.captureScreenshot JSON) into a PNG file.
.EXAMPLE
  .\scripts\Save-CdpScreenshot.ps1 -ResponseFile "$env:USERPROFILE\.cursor\browser-logs\cdp-response-Page.captureScreenshot-....json" -OutFile .\evidence\05-review-full-page.png
#>
param(
  [Parameter(Mandatory = $true)][string]$ResponseFile,
  [Parameter(Mandatory = $true)][string]$OutFile
)
$ErrorActionPreference = 'Stop'
$j = Get-Content $ResponseFile -Raw | ConvertFrom-Json
$d = $j.data
if (-not $d) { $d = $j.result.data }
if (-not $d) { throw 'No image data in the response file.' }
$dir = Split-Path $OutFile -Parent
if ($dir) { New-Item -ItemType Directory -Force $dir | Out-Null }
[IO.File]::WriteAllBytes($OutFile, [Convert]::FromBase64String($d))
Add-Type -AssemblyName System.Drawing
$img = [Drawing.Image]::FromFile((Resolve-Path $OutFile))
"saved $OutFile $($img.Width)x$($img.Height)"
$img.Dispose()
