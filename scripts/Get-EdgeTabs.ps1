<#
.SYNOPSIS
  Read-only: lists the open Microsoft Edge tabs (title + host + path) using Windows UI Automation.
.DESCRIPTION
  Used during the one-time access check so the agent can tell "signed in" from "sign-in page" without screenshots,
  on any monitor. It reads only tab titles and the active tab's address. Query strings and fragments are DROPPED so
  tokens (token=, code=, state=) are never printed or stored. No page content, cookies or passwords are read.
.EXAMPLE
  .\scripts\Get-EdgeTabs.ps1
#>
Add-Type -AssemblyName UIAutomationClient
Add-Type -AssemblyName UIAutomationTypes

function Get-SafeUrl([string]$u) {
  if (-not $u) { return '' }
  $x = $u.Trim()
  if ($x -notmatch '^[a-z]+://') { $x = 'https://' + $x }
  try { $uri = [Uri]$x; return ($uri.Scheme + '://' + $uri.Host + $uri.AbsolutePath) } catch { return '(unreadable)' }
}

$root = [Windows.Automation.AutomationElement]::RootElement
$winCond = New-Object Windows.Automation.PropertyCondition([Windows.Automation.AutomationElement]::ClassNameProperty, 'Chrome_WidgetWin_1')
$wins = $root.FindAll([Windows.Automation.TreeScope]::Children, $winCond)

$out = @()
$i = 0
foreach ($w in $wins) {
  $name = $w.Current.Name
  if ($name -notmatch 'Edge') { continue }
  $i++
  $rect = $w.Current.BoundingRectangle
  $tabCond = New-Object Windows.Automation.PropertyCondition([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::TabItem)
  $tabs = $w.FindAll([Windows.Automation.TreeScope]::Descendants, $tabCond)
  $addrCond = New-Object Windows.Automation.PropertyCondition([Windows.Automation.AutomationElement]::ControlTypeProperty, [Windows.Automation.ControlType]::Edit)
  $addr = ''
  foreach ($e in $w.FindAll([Windows.Automation.TreeScope]::Descendants, $addrCond)) {
    if ($e.Current.Name -match 'Address and search bar') {
      try { $addr = $e.GetCurrentPattern([Windows.Automation.ValuePattern]::Pattern).Current.Value } catch { }
      break
    }
  }
  $tabNames = @()
  foreach ($t in $tabs) { $tabNames += $t.Current.Name }
  $out += [pscustomobject]@{
    window   = $i
    windowTitle = $name
    minimized = ([double]::IsInfinity($rect.X) -or [double]::IsInfinity($rect.Width))
    x = $(if ([double]::IsInfinity($rect.X)) { $null } else { [int]$rect.X })
    y = $(if ([double]::IsInfinity($rect.Y)) { $null } else { [int]$rect.Y })
    w = $(if ([double]::IsInfinity($rect.Width)) { $null } else { [int]$rect.Width })
    h = $(if ([double]::IsInfinity($rect.Height)) { $null } else { [int]$rect.Height })
    activeAddress = (Get-SafeUrl $addr)
    tabs     = $tabNames
  }
}
$out | ConvertTo-Json -Depth 4
