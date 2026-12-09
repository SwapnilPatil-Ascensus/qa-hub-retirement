<#
.SYNOPSIS
  Registers the qahub:// Windows URL protocol in Current User registry (no Admin required)
  and creates a Desktop shortcut to launch QA Hub directly from Chrome, Edge, or Desktop.
#>
$ErrorActionPreference = 'Stop'
$hubRoot = $PSScriptRoot
$vbs = Join-Path $hubRoot 'Launch-QaHub.vbs'

$baseKey = 'HKCU:\Software\Classes\qahub'
New-Item -Path $baseKey -Force | Out-Null
Set-ItemProperty -Path $baseKey -Name '(Default)' -Value 'URL:QA Hub Launcher Protocol'
Set-ItemProperty -Path $baseKey -Name 'URL Protocol' -Value ''

$iconKey = Join-Path $baseKey 'DefaultIcon'
New-Item -Path $iconKey -Force | Out-Null
Set-ItemProperty -Path $iconKey -Name '(Default)' -Value 'powershell.exe,0'

$cmdKey = Join-Path $baseKey 'shell\open\command'
New-Item -Path $cmdKey -Force | Out-Null
Set-ItemProperty -Path $cmdKey -Name '(Default)' -Value ("wscript.exe `"" + $vbs + "`" `"%1`"")

# Also create Desktop shortcut for 1-click morning launch
try {
  $desktop = [Environment]::GetFolderPath('Desktop')
  $lnkPath = Join-Path $desktop 'QA Hub.lnk'
  $ws = New-Object -ComObject WScript.Shell
  $sc = $ws.CreateShortcut($lnkPath)
  $sc.TargetPath = 'wscript.exe'
  $sc.Arguments = "`"$vbs`" `"qahub://start`""
  $sc.WorkingDirectory = $hubRoot
  $sc.Description = 'Start and Open QA Hub (http://qahub.localhost or http://localhost:5090)'
  $sc.Save()
  Write-Host "Registered qahub:// protocol + Desktop shortcut: $lnkPath" -ForegroundColor Green
} catch {
  Write-Host "Registered qahub:// protocol (Desktop shortcut skipped: $($_.Exception.Message))" -ForegroundColor Yellow
}
