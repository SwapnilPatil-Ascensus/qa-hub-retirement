<#
.SYNOPSIS
  Read-only. Lists open TFS work items assigned to you and flags the ones that look like IST.

.DESCRIPTION
  Runs one WIQL query (a POST, but it only reads) and then GETs the details.
  It never creates, edits, comments on, or transitions a work item.
  A task often has no "IST" in its title, so the script also checks the parent story.

.EXAMPLE
  .\scripts\Get-MyIstStories.ps1
  .\scripts\Get-MyIstStories.ps1 -All
  .\scripts\Get-MyIstStories.ps1 -IncludeClosed -Sprint "Sprint 110"
#>
param(
    [switch]$All,
    [switch]$IncludeClosed,
    [string]$Sprint,
    [string]$Pattern = 'IST\b|Investment Selection|fund lineup|fund list|target date|favorite|command center|model portfolio|forfeiture|AFCA|satellite',
    [string]$Tfs = "http://tfs.ascensus.com:8080/tfs/PSG/Portfolio"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$inbox = Join-Path $root "releases\_inbox"
New-Item -ItemType Directory -Force -Path $inbox | Out-Null

function Get-Person($value) {
    if ($null -eq $value) { return "" }
    if ($value -is [string]) { return ($value -replace '\s*<.*>$', '') }
    return $value.displayName
}

$states = if ($IncludeClosed) { "" } else { " AND [System.State] NOT IN ('Closed','Done','Removed')" }
$iter = if ($Sprint) { " AND [System.IterationPath] CONTAINS '$($Sprint -replace "'", "''")'" } else { "" }
$wiql = "SELECT [System.Id] FROM WorkItems WHERE [System.AssignedTo] = @Me$states$iter ORDER BY [System.ChangedDate] DESC"
$body = @{ query = $wiql } | ConvertTo-Json

$result = Invoke-RestMethod -Uri "$Tfs/_apis/wit/wiql?api-version=4.1" -Method Post -ContentType "application/json" -Body $body -UseDefaultCredentials -TimeoutSec 60
$ids = @($result.workItems | Select-Object -First 200 | ForEach-Object { $_.id })
if ($ids.Count -eq 0) {
    Write-Host "Nothing assigned to you with that filter."
    return
}

function Get-Batch([int[]]$Ids, [switch]$Relations) {
    $out = @()
    for ($i = 0; $i -lt $Ids.Count; $i += 100) {
        $chunk = ($Ids[$i..([Math]::Min($i + 99, $Ids.Count - 1))]) -join ","
        if ($Relations) {
            $r = Invoke-RestMethod -Uri ('{0}/_apis/wit/workitems?ids={1}&$expand=relations&api-version=4.1' -f $Tfs, $chunk) -UseDefaultCredentials -TimeoutSec 60
        } else {
            $fields = "System.Id,System.Title,System.WorkItemType,System.State,System.IterationPath,System.Tags"
            $r = Invoke-RestMethod -Uri "$Tfs/_apis/wit/workitems?ids=$chunk&fields=$fields&api-version=4.1" -UseDefaultCredentials -TimeoutSec 60
        }
        $out += @($r.value)
    }
    return $out
}

$items = Get-Batch $ids -Relations

$parentIds = @{}
foreach ($wi in $items) {
    foreach ($rel in @($wi.relations)) {
        if ($rel -and $rel.rel -eq "System.LinkTypes.Hierarchy-Reverse") {
            $parentIds[$wi.id] = [int](($rel.url -split '/')[-1])
        }
    }
}
$parents = @{}
$needed = @($parentIds.Values | Select-Object -Unique)
if ($needed.Count -gt 0) {
    foreach ($p in (Get-Batch $needed)) { $parents[[int]$p.id] = $p }
}

$rows = foreach ($wi in $items) {
    $f = $wi.fields
    $parentKey = $parentIds[$wi.id]
    $parent = if ($parentKey) { $parents[$parentKey] } else { $null }
    $hay = "$($f.'System.Title') $($f.'System.Tags')"
    $parentHay = if ($parent) { "$($parent.fields.'System.Title') $($parent.fields.'System.Tags')" } else { "" }
    $isIst = ($hay -match $Pattern) -or ($parentHay -match $Pattern)
    [pscustomobject]@{
        Id        = $wi.id
        Type      = $f.'System.WorkItemType'
        State     = $f.'System.State'
        Sprint    = ($f.'System.IterationPath' -split '\\')[-1]
        Title     = $f.'System.Title'
        ParentId  = $parentKey
        Parent    = if ($parent) { $parent.fields.'System.Title' } else { "" }
        LooksIst  = $isIst
        Link      = "$Tfs/_workitems/edit/$($wi.id)"
    }
}

$show = if ($All) { @($rows) } else { @($rows | Where-Object { $_.LooksIst }) }

$md = New-Object System.Text.StringBuilder
[void]$md.AppendLine("# Work items assigned to you")
[void]$md.AppendLine("")
[void]$md.AppendLine("Read-only pull on $(Get-Date -Format 'yyyy-MM-dd HH:mm'). Filter: $(if ($All) { 'all open items' } else { 'looks like IST (title, tags, or parent title matches the pattern)' }). Pattern is a guess. If a story is missing, run with -All and tell Cursor which id it is.")
[void]$md.AppendLine("")
[void]$md.AppendLine("| Id | Type | State | Sprint | Title | Parent |")
[void]$md.AppendLine("| --- | --- | --- | --- | --- | --- |")
foreach ($r in $show) {
    $parentText = if ($r.ParentId) { "$($r.ParentId) $($r.Parent)" } else { "" }
    [void]$md.AppendLine("| [$($r.Id)]($($r.Link)) | $($r.Type) | $($r.State) | $($r.Sprint) | $($r.Title) | $parentText |")
}
Set-Content -Path (Join-Path $inbox "my-stories.md") -Value $md.ToString() -Encoding UTF8
$rows | ConvertTo-Json -Depth 5 | Set-Content -Path (Join-Path $inbox "my-stories.json") -Encoding UTF8

Write-Host ("Assigned and open: {0}. Shown: {1}. Saved to releases\_inbox\my-stories.md" -f $rows.Count, $show.Count)
$show | Format-Table Id, Type, State, Sprint, @{ n = "Title"; e = { if ($_.Title.Length -gt 70) { $_.Title.Substring(0, 67) + "..." } else { $_.Title } } }, ParentId -AutoSize
