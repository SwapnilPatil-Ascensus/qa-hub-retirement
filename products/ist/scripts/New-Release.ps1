<#
.SYNOPSIS
  Scaffolds one folder per IST story under releases\<year>\sprint-<n>\stories\. Read-only against TFS.

.DESCRIPTION
  A task is filed inside its parent story. It does not get its own story folder.
  Source pulls are refreshed. Edited documents are kept unless -Force is set.

.EXAMPLE
  .\scripts\New-Release.ps1 -Year 2026 -Sprint 110 -StoryIds 888043,890089
  .\scripts\New-Release.ps1 -Year 2026 -Sprint 110 -StoryIds 888043 -DownloadAttachments
#>
param(
    [Parameter(Mandatory = $true)][int]$Year,
    [Parameter(Mandatory = $true)][int]$Sprint,
    [Parameter(Mandatory = $true)][int[]]$StoryIds,
    [switch]$DownloadAttachments,
    [switch]$Force
)

$ErrorActionPreference = "Stop"
if ($Year -lt 2020 -or $Year -gt 2100) { throw "Year is out of range." }
if ($Sprint -lt 1 -or $Sprint -gt 999) { throw "Sprint is out of range." }

$root = Split-Path -Parent $PSScriptRoot
$tpl = Join-Path $root "templates\release"
$sprintDir = Join-Path $root "releases\$Year\sprint-$Sprint"
$storiesDir = Join-Path $sprintDir "stories"
$staging = Join-Path ([System.IO.Path]::GetTempPath()) ("ist-release-" + [guid]::NewGuid().ToString("n"))
New-Item -ItemType Directory -Force -Path $storiesDir, $staging | Out-Null

function Fill([string]$Text, [hashtable]$Map) {
    foreach ($k in $Map.Keys) { $Text = $Text.Replace("{{$k}}", [string]$Map[$k]) }
    return $Text
}
function Write-IfNew([string]$Path, [string]$Content) {
    if ((Test-Path $Path) -and -not $Force) { Write-Host "  kept   $(Split-Path -Leaf $Path)"; return }
    Set-Content -Path $Path -Value $Content -Encoding UTF8
    Write-Host "  wrote  $(Split-Path -Leaf $Path)"
}
function Get-Slug([string]$Title) {
    $s = ($Title.ToLower() -replace '[^a-z0-9]+', '-').Trim('-')
    if ($s.Length -gt 48) { $s = $s.Substring(0, 48).Trim('-') }
    if (-not $s) { $s = "item" }
    return $s
}
function Escape-Html([string]$Text) {
    if ($null -eq $Text) { return "" }
    return (($Text -replace '&', '&amp;') -replace '<', '&lt;') -replace '>', '&gt;'
}
$script:pulled = @{}
function Invoke-Pull([int]$Id) {
    if ($script:pulled.ContainsKey("$Id")) { return $script:pulled["$Id"] }
    $dest = Join-Path $staging "$Id"
    $gs = @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", (Join-Path $PSScriptRoot "Get-Story.ps1"), "-Id", "$Id", "-OutDir", $dest)
    if ($DownloadAttachments) { $gs += "-DownloadAttachments" }
    & powershell @gs
    if ($LASTEXITCODE -ne 0) { throw "Get-Story failed for $Id" }
    $meta = Get-Content (Join-Path $dest "story.meta.json") -Raw | ConvertFrom-Json
    $script:pulled["$Id"] = $meta
    return $meta
}
function Copy-Source([int]$Id, [string]$StoryFolder) {
    $from = Join-Path $staging "$Id"
    $to = Join-Path $StoryFolder "source\$Id"
    New-Item -ItemType Directory -Force -Path $to | Out-Null
    Copy-Item -Path (Join-Path $from "*") -Destination $to -Recurse -Force
}

try {
    $owners = @{}
    $tasks = @{}
    $seen = @{}
    foreach ($id in $StoryIds) {
        if ($seen.ContainsKey("$id")) { continue }
        $seen["$id"] = $true
        $meta = Invoke-Pull $id
        $ownerId = [int]$meta.id
        if ($meta.type -eq "Task" -and $meta.parent -and $meta.parent.id) {
            $ownerId = [int]$meta.parent.id
            if (-not $owners.ContainsKey("$ownerId")) { $owners["$ownerId"] = Invoke-Pull $ownerId }
            if (-not $tasks.ContainsKey("$ownerId")) { $tasks["$ownerId"] = New-Object System.Collections.Generic.List[object] }
            [void]$tasks["$ownerId"].Add($meta)
        } else {
            if (-not $owners.ContainsKey("$ownerId")) { $owners["$ownerId"] = $meta }
            if (-not $tasks.ContainsKey("$ownerId")) { $tasks["$ownerId"] = New-Object System.Collections.Generic.List[object] }
        }
    }

    $sprintReadme = Join-Path $sprintDir "README.md"
    if (-not (Test-Path $sprintReadme)) {
        @(
            "# $Year · Sprint $Sprint"
            ""
            "One folder per story. The sprint folder is only the index. Application behavior goes in ``Docs/``, not in these folders."
            ""
            "Nothing here is posted to TFS."
            ""
            "| Story | What it covers | Status |"
            "| --- | --- | --- |"
        ) | Set-Content -Path $sprintReadme -Encoding UTF8
    }

    foreach ($key in $owners.Keys) {
        $story = $owners[$key]
        $storyId = [int]$story.id
        $existing = @(Get-ChildItem $storiesDir -Directory | Where-Object { $_.Name -like "$storyId-*" })
        if ($existing.Count -ge 1) {
            $folder = $existing[0].FullName
        } else {
            $folder = Join-Path $storiesDir "$storyId-$(Get-Slug $story.title)"
            New-Item -ItemType Directory -Force -Path $folder | Out-Null
        }
        $folderName = Split-Path -Leaf $folder
        Write-Host "Story $storyId -> $folderName"
        New-Item -ItemType Directory -Force -Path (Join-Path $folder "evidence") | Out-Null
        if (-not (Test-Path (Join-Path $folder "evidence\.gitkeep"))) {
            Set-Content -Path (Join-Path $folder "evidence\.gitkeep") -Value "" -Encoding UTF8
        }
        Copy-Source $storyId $folder

        $related = $tasks[$key].ToArray()
        $table = New-Object System.Text.StringBuilder
        [void]$table.AppendLine("| Id | Type | State | Sprint | Title | Parent | Verdict |")
        [void]$table.AppendLine("| --- | --- | --- | --- | --- | --- | --- |")
        $parentText = if ($story.parent) { "$($story.parent.id) $($story.parent.title)" } else { "" }
        [void]$table.AppendLine("| [$($story.id)]($($story.link)) | $($story.type) | $($story.state) | $($story.sprint) | $($story.title) | $parentText | Pending |")
        foreach ($task in $related) {
            Copy-Source ([int]$task.id) $folder
            $taskParent = if ($task.parent) { "$($task.parent.id) $($task.parent.title)" } else { "" }
            [void]$table.AppendLine("| [$($task.id)]($($task.link)) | $($task.type) | $($task.state) | $($task.sprint) | $($task.title) | $taskParent | Pending |")
        }

        $commentMeta = if ($related.Count -gt 0) { $related[0] } else { $story }
        $commentFile = "$($commentMeta.id)-$(Get-Slug $commentMeta.title).html"
        $commentTitle = "$($commentMeta.id) - $($commentMeta.title)"
        $common = @{
            RELEASE = "$Year sprint $Sprint / $folderName"
            DATE = (Get-Date -Format "yyyy-MM-dd")
            STORY_TABLE = $table.ToString().TrimEnd()
            STORY_ID = $storyId
            STORY_IDS = $storyId
            SPRINT = "$Sprint"
            COMMENT_FILE = $commentFile
        }
        foreach ($pair in @(
            @{ Template = "README.md"; Dest = "README.md" },
            @{ Template = "pre-test-plan.md"; Dest = "pre-test-plan.md" },
            @{ Template = "test-review-meeting.md"; Dest = "test-review-meeting.md" },
            @{ Template = "test-plan.md"; Dest = "test-plan.md" },
            @{ Template = "test-cases.md"; Dest = "test-cases.md" },
            @{ Template = "observations-and-recommendations.md"; Dest = "observations.md" }
        )) {
            $text = Fill (Get-Content (Join-Path $tpl $pair.Template) -Raw) $common
            Write-IfNew (Join-Path $folder $pair.Dest) $text
        }

        $kids = if ($story.children -and @($story.children).Count -gt 0) {
            (@($story.children) | ForEach-Object { "- $($_.id) | $($_.type) | $($_.state) | $($_.assigned) | $($_.title)" }) -join "`n"
        } else { "(none)" }
        $storyMap = @{
            STORY_ID = $story.id; STORY_TITLE = $story.title; STORY_TYPE = $story.type; STORY_STATE = $story.state
            STORY_SPRINT = $story.sprint; STORY_LINK = $story.link
            STORY_PARENT = if ($story.parent) { "$($story.parent.id) - $($story.parent.title)" } else { "(none)" }
            STORY_CHILDREN = $kids; RELEASE = $common.RELEASE
        }
        $storyText = Fill (Get-Content (Join-Path $tpl "story-analysis.md") -Raw) $storyMap
        Write-IfNew (Join-Path $folder "story-$storyId.md") $storyText

        foreach ($task in $related) {
            $taskKids = if ($task.children -and @($task.children).Count -gt 0) {
                (@($task.children) | ForEach-Object { "- $($_.id) | $($_.type) | $($_.state) | $($_.assigned) | $($_.title)" }) -join "`n"
            } else { "(none)" }
            $taskMap = @{
                STORY_ID = $task.id; STORY_TITLE = $task.title; STORY_TYPE = $task.type; STORY_STATE = $task.state
                STORY_SPRINT = $task.sprint; STORY_LINK = $task.link
                STORY_PARENT = if ($task.parent) { "$($task.parent.id) - $($task.parent.title)" } else { "(none)" }
                STORY_CHILDREN = $taskKids; RELEASE = $common.RELEASE
            }
            $taskText = Fill (Get-Content (Join-Path $tpl "story-analysis.md") -Raw) $taskMap
            Write-IfNew (Join-Path $folder "task-$($task.id)-$(Get-Slug $task.title).md") $taskText
            $html = Fill (Get-Content (Join-Path $tpl "ado-comment.html") -Raw) @{
                STORY_ID = $task.id
                COMMENT_TITLE = (Escape-Html "$($task.id) - $($task.title)")
            }
            Write-IfNew (Join-Path $folder "$($task.id)-$(Get-Slug $task.title).html") $html
        }
        if ($related.Count -eq 0) {
            $html = Fill (Get-Content (Join-Path $tpl "ado-comment.html") -Raw) @{
                STORY_ID = $story.id
                COMMENT_TITLE = (Escape-Html $commentTitle)
            }
            Write-IfNew (Join-Path $folder $commentFile) $html
        }

        $sprintText = Get-Content $sprintReadme -Raw
        $relLink = "stories/$folderName/README.md"
        if ($sprintText -notmatch [regex]::Escape($relLink)) {
            $safeTitle = ($story.title -replace '\|', '/')
            Add-Content -Path $sprintReadme -Value "| [$folderName]($relLink) | $safeTitle | Draft |" -Encoding UTF8
            Write-Host "  added to sprint index"
        }
    }

    $idx = Join-Path $root "releases\README.md"
    $sprintLink = "$Year/sprint-$Sprint/README.md"
    if ((Test-Path $idx) -and ((Get-Content $idx -Raw) -notmatch [regex]::Escape($sprintLink))) {
        Add-Content -Path $idx -Value "| [$Year sprint $Sprint]($sprintLink) | $((Get-Date).ToString('yyyy-MM-dd')) | $((($owners.Keys) -join ', ')) | Draft |" -Encoding UTF8
        Write-Host "  added to releases\README.md"
    }

    Write-Host ""
    Write-Host "Stories are under $sprintDir"
    Write-Host "Next: analyse each story, write the plan and cases, walk QA, and fill the HTML comment."
}
finally {
    if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
}
