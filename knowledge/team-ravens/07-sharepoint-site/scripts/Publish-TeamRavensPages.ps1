#Requires -Version 5.1
<#
  Bake Mermaid to inline SVG, then upload HTML + assets to Team Ravens SharePoint.
#>
param(
    [string] $SiteUrl = "https://ascensus0.sharepoint.com/sites/TeamRavens",
    [switch] $SkipUpload
)

$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$pagesDir = Join-Path $root "pages"
$stagingDir = Join-Path $root "_publish-staging"
$bakeScript = Join-Path $PSScriptRoot "Bake-MermaidInHtml.ps1"
$organizeScript = Join-Path $PSScriptRoot "Organize-StagingFolders.ps1"
$rewriteScript = Join-Path $PSScriptRoot "Rewrite-SharePointDocLinks.ps1"
$legacyPush = Join-Path $PSScriptRoot "Push-TeamRavensQaPages-Legacy.ps1"

$buildSprint = Join-Path $PSScriptRoot "Build-SprintEvidencePages.ps1"
if (Test-Path $buildSprint) {
    & $buildSprint -Sprints 110,111,112,113 -Year 2026 -IncludeStoryPages
}

if (Test-Path $stagingDir) { Remove-Item $stagingDir -Recurse -Force }
New-Item -ItemType Directory -Path $stagingDir | Out-Null

$spSrc = Join-Path $pagesDir "sprint-evidence"
if (Test-Path $spSrc) {
    Copy-Item $spSrc (Join-Path $stagingDir "sprint-evidence") -Recurse -Force
}

$htmlFiles = Get-ChildItem $pagesDir -Filter "*.html" -File | Where-Object { $_.Name -notlike '_*' }
foreach ($f in $htmlFiles) {
    $out = Join-Path $stagingDir $f.Name
    & $bakeScript -HtmlPath $f.FullName -OutPath $out
}

& $organizeScript -StagingRoot $stagingDir
& $rewriteScript -StagingRoot $stagingDir
$testLinks = Join-Path $PSScriptRoot "Test-SprintEvidenceLinks.ps1"
if (Test-Path $testLinks) { & $testLinks -StagingRoot $stagingDir }
$testHub = Join-Path $PSScriptRoot "Test-HubPageLinks.ps1"
if (Test-Path $testHub) { & $testHub -StagingRoot $stagingDir }

if (-not $SkipUpload) {
    & $legacyPush -SiteUrl $SiteUrl -PagesDir $stagingDir
    Write-Host "Publish complete (uploaded to SharePoint)."
} else {
    Write-Host "Staging only (SkipUpload). Folder: $stagingDir"
    Write-Host "Upload when ready: `$env:TEAM_RAVENS_PAGES_DIR = '$stagingDir'; & '$legacyPush'"
}

Write-Host "Mermaid baked to SVG where applicable."