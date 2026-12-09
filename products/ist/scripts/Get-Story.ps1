<#
.SYNOPSIS
  Read-only. Pulls one TFS work item into a folder so the story can be analysed offline.

.DESCRIPTION
  GET requests only. Never writes to TFS. Uses your Windows login (SSO).
  Writes story.json (raw), story.md (readable), and optionally the attachments.

.EXAMPLE
  .\scripts\Get-Story.ps1 -Id 888041
  .\scripts\Get-Story.ps1 -Id 889111 -OutDir .\releases\2026-11-sprint-110\source\889111 -DownloadAttachments
#>
param(
    [Parameter(Mandatory = $true)][int]$Id,
    [string]$OutDir,
    [switch]$DownloadAttachments,
    [string]$Tfs = "http://tfs.ascensus.com:8080/tfs/PSG/Portfolio"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
if (-not $OutDir) { $OutDir = Join-Path $root "releases\_inbox\$Id" }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Get-Tfs([string]$Url) {
    Invoke-RestMethod -Uri $Url -Method Get -UseDefaultCredentials -TimeoutSec 60
}

function ConvertFrom-Html([string]$Html) {
    if ([string]::IsNullOrWhiteSpace($Html)) { return "" }
    $t = $Html -replace '(?i)<br\s*/?>', "`n"
    $t = $t -replace '(?i)</(p|div|h[1-6]|tr)>', "`n"
    $t = $t -replace '(?i)<li[^>]*>', "- "
    $t = $t -replace '(?i)</li>', "`n"
    $t = $t -replace '<[^>]+>', ''
    $t = [System.Net.WebUtility]::HtmlDecode($t)
    $t = $t -replace "(`r?`n){3,}", "`n`n"
    return $t.Trim()
}

function Get-Person($value) {
    if ($null -eq $value) { return "" }
    if ($value -is [string]) { return ($value -replace '\s*<.*>$', '') }
    return $value.displayName
}

$base = "$Tfs/_apis/wit/workitems/$Id"
$wi = Get-Tfs ($base + '?$expand=relations&api-version=4.1')
$f = $wi.fields

$parentId = $null
$childIds = @()
$attachments = @()
$links = @()
foreach ($rel in @($wi.relations)) {
    if ($null -eq $rel) { continue }
    $lastSegment = ($rel.url -split '/')[-1]
    switch ($rel.rel) {
        "System.LinkTypes.Hierarchy-Reverse" { $parentId = [int]$lastSegment }
        "System.LinkTypes.Hierarchy-Forward" { $childIds += [int]$lastSegment }
        "AttachedFile" { $attachments += [pscustomobject]@{ Name = $rel.attributes.name; Url = $rel.url } }
        "Hyperlink" { $links += $rel.url }
        "ArtifactLink" { $links += ("{0}: {1}" -f $rel.attributes.name, $rel.url) }
        default { if ($rel.rel -like "System.LinkTypes.*") { $links += ("{0}: work item {1}" -f $rel.attributes.name, $lastSegment) } }
    }
}

function Get-Brief([int[]]$Ids) {
    if (-not $Ids -or $Ids.Count -eq 0) { return @() }
    $list = ($Ids -join ",")
    $fields = "System.Id,System.Title,System.WorkItemType,System.State,System.AssignedTo"
    $r = Get-Tfs ("$Tfs/_apis/wit/workitems?ids=$list&fields=$fields&api-version=4.1")
    return @($r.value)
}

$parent = if ($parentId) { (Get-Brief @($parentId)) | Select-Object -First 1 } else { $null }
$children = Get-Brief $childIds

# Discussion: comments API first, revision history as the fallback.
$discussion = @()
try {
    $c = Get-Tfs ("$Tfs/_apis/wit/workItems/$Id/comments?api-version=4.1-preview.2")
    foreach ($item in @($c.comments)) {
        $discussion += [pscustomobject]@{
            When   = $item.revisedDate
            Who    = Get-Person $item.revisedBy.displayName
            Text   = ConvertFrom-Html $item.text
        }
    }
} catch {
    try {
        $u = Get-Tfs ("$Tfs/_apis/wit/workItems/$Id/updates?api-version=4.1")
        foreach ($item in @($u.value)) {
            if ($item.fields -and $item.fields.'System.History') {
                $discussion += [pscustomobject]@{
                    When = $item.revisedDate
                    Who  = Get-Person $item.revisedBy.displayName
                    Text = ConvertFrom-Html $item.fields.'System.History'.newValue
                }
            }
        }
    } catch {
        $discussion += [pscustomobject]@{ When = ""; Who = ""; Text = "(discussion could not be read: $($_.Exception.Message))" }
    }
}

$wi | ConvertTo-Json -Depth 20 | Set-Content -Path (Join-Path $OutDir "story.json") -Encoding UTF8

$meta = [ordered]@{
    id       = $Id
    type     = $f.'System.WorkItemType'
    state    = $f.'System.State'
    title    = $f.'System.Title'
    sprint   = ($f.'System.IterationPath' -split '\\')[-1]
    assigned = Get-Person $f.'System.AssignedTo'
    link     = "$Tfs/_workitems/edit/$Id"
    parent   = if ($parent) { [ordered]@{ id = [int]$parent.id; title = $parent.fields.'System.Title' } } else { $null }
    children = @($children | ForEach-Object {
        [ordered]@{ id = [int]$_.id; type = $_.fields.'System.WorkItemType'; state = $_.fields.'System.State'; assigned = (Get-Person $_.fields.'System.AssignedTo'); title = $_.fields.'System.Title' }
    })
}
$meta | ConvertTo-Json -Depth 6 | Set-Content -Path (Join-Path $OutDir "story.meta.json") -Encoding UTF8

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine("# $($f.'System.WorkItemType') $Id - $($f.'System.Title')")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("Read-only pull from TFS on $(Get-Date -Format 'yyyy-MM-dd HH:mm'). Do not edit this file by hand. Re-run the script instead.")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("| Field | Value |")
[void]$sb.AppendLine("| --- | --- |")
[void]$sb.AppendLine("| Type | $($f.'System.WorkItemType') |")
[void]$sb.AppendLine("| State | $($f.'System.State') |")
[void]$sb.AppendLine("| Assigned to | $(Get-Person $f.'System.AssignedTo') |")
[void]$sb.AppendLine("| Iteration | $($f.'System.IterationPath') |")
[void]$sb.AppendLine("| Area | $($f.'System.AreaPath') |")
[void]$sb.AppendLine("| Tags | $($f.'System.Tags') |")
[void]$sb.AppendLine("| Priority | $($f.'Microsoft.VSTS.Common.Priority') |")
[void]$sb.AppendLine("| Severity | $($f.'Microsoft.VSTS.Common.Severity') |")
[void]$sb.AppendLine("| Created by | $(Get-Person $f.'System.CreatedBy') on $($f.'System.CreatedDate') |")
[void]$sb.AppendLine("| Last changed | $(Get-Person $f.'System.ChangedBy') on $($f.'System.ChangedDate') |")
[void]$sb.AppendLine("| Link | $Tfs/_workitems/edit/$Id |")
if ($parent) {
    [void]$sb.AppendLine("| Parent | $($parent.id) - $($parent.fields.'System.Title') ($($parent.fields.'System.State')) |")
}
[void]$sb.AppendLine("")

$sections = @(
    @("Description", $f.'System.Description'),
    @("Acceptance criteria", $f.'Microsoft.VSTS.Common.AcceptanceCriteria'),
    @("Repro steps", $f.'Microsoft.VSTS.TCM.ReproSteps'),
    @("System info", $f.'Microsoft.VSTS.TCM.SystemInfo')
)
foreach ($s in $sections) {
    $text = ConvertFrom-Html $s[1]
    [void]$sb.AppendLine("## $($s[0])")
    [void]$sb.AppendLine("")
    if ($text) { [void]$sb.AppendLine($text) } else { [void]$sb.AppendLine("(empty)") }
    [void]$sb.AppendLine("")
}

[void]$sb.AppendLine("## Child work items")
[void]$sb.AppendLine("")
if ($children.Count -eq 0) { [void]$sb.AppendLine("(none)") }
foreach ($c in $children) {
    [void]$sb.AppendLine("- $($c.id) | $($c.fields.'System.WorkItemType') | $($c.fields.'System.State') | $(Get-Person $c.fields.'System.AssignedTo') | $($c.fields.'System.Title')")
}
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Attachments")
[void]$sb.AppendLine("")
if ($attachments.Count -eq 0) { [void]$sb.AppendLine("(none)") }
foreach ($a in $attachments) { [void]$sb.AppendLine("- $($a.Name)") }
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Other links")
[void]$sb.AppendLine("")
if ($links.Count -eq 0) { [void]$sb.AppendLine("(none)") }
foreach ($l in $links) { [void]$sb.AppendLine("- $l") }
[void]$sb.AppendLine("")

[void]$sb.AppendLine("## Discussion")
[void]$sb.AppendLine("")
if ($discussion.Count -eq 0) { [void]$sb.AppendLine("(none)") }
foreach ($d in $discussion) {
    [void]$sb.AppendLine("**$($d.Who)** - $($d.When)")
    [void]$sb.AppendLine("")
    [void]$sb.AppendLine($d.Text)
    [void]$sb.AppendLine("")
}

Set-Content -Path (Join-Path $OutDir "story.md") -Value $sb.ToString() -Encoding UTF8

if ($DownloadAttachments -and $attachments.Count -gt 0) {
    $attDir = Join-Path $OutDir "attachments"
    New-Item -ItemType Directory -Force -Path $attDir | Out-Null
    foreach ($a in $attachments) {
        $safe = ($a.Name -replace '[\\/:*?"<>|]', '_')
        Invoke-WebRequest -Uri $a.Url -UseDefaultCredentials -UseBasicParsing -OutFile (Join-Path $attDir $safe) -TimeoutSec 120
    }
}

Write-Host "Story $Id -> $OutDir"
Write-Host ("  {0} | {1} | {2}" -f $f.'System.WorkItemType', $f.'System.State', $f.'System.Title')
Write-Host ("  parent: {0} | children: {1} | attachments: {2} | discussion entries: {3}" -f $parentId, $childIds.Count, $attachments.Count, $discussion.Count)
