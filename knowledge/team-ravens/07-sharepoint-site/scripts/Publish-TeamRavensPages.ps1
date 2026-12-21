#Requires -Version 5.1
<#
  Bake Mermaid to inline SVG, then upload HTML + assets to Team Ravens SharePoint.
#>
param(
    [string] $SiteUrl = "https://ascensus0.sharepoint.com/sites/TeamRavens"
)

$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$pagesDir = Join-Path $root "pages"
$stagingDir = Join-Path $root "_publish-staging"
$bakeScript = Join-Path $PSScriptRoot "Bake-MermaidInHtml.ps1"
$organizeScript = Join-Path $PSScriptRoot "Organize-StagingFolders.ps1"
$rewriteScript = Join-Path $PSScriptRoot "Rewrite-SharePointDocLinks.ps1"
$legacyPush = Join-Path $PSScriptRoot "Push-TeamRavensQaPages-Legacy.ps1"

if (Test-Path $stagingDir) { Remove-Item $stagingDir -Recurse -Force }
New-Item -ItemType Directory -Path $stagingDir | Out-Null

$htmlFiles = Get-ChildItem $pagesDir -Filter "*.html" -File | Where-Object { $_.Name -notlike '_*' }
foreach ($f in $htmlFiles) {
    $out = Join-Path $stagingDir $f.Name
    & $bakeScript -HtmlPath $f.FullName -OutPath $out
}

& $organizeScript -StagingRoot $stagingDir
& $rewriteScript -StagingRoot $stagingDir

# Upload from staging via legacy script (pass staging as pages dir)
$env:TEAM_RAVENS_PAGES_DIR = $stagingDir
& $legacyPush -SiteUrl $SiteUrl

Write-Host "Publish complete (Mermaid baked to SVG for SharePoint)."