#Requires -Version 5.1
param(
    [string] $SiteUrl = "https://ascensus0.sharepoint.com/sites/TeamRavens",
    [string] $LibraryRoot = "Shared Documents",
    [string] $PagesDir = "",
    [switch] $SkipSprintEvidence
)

$ErrorActionPreference = "Stop"
$defaultPages = Join-Path (Split-Path $PSScriptRoot -Parent) "pages"
$pagesDir = if ($PagesDir) { $PagesDir }
    elseif ($env:TEAM_RAVENS_PAGES_DIR) { $env:TEAM_RAVENS_PAGES_DIR }
    else { $defaultPages }
if (-not (Test-Path $pagesDir)) { throw "Pages/staging folder not found: $pagesDir" }
Write-Host "Upload source: $pagesDir"

if (-not (Get-Module -ListAvailable SharePointPnPPowerShellOnline)) {
    throw "Install SharePointPnPPowerShellOnline (PS 5.1): Install-Module SharePointPnPPowerShellOnline -MaximumVersion 20"
}
Import-Module SharePointPnPPowerShellOnline -ErrorAction Stop -DisableNameChecking

Write-Host "Connecting to $SiteUrl (UseWebLogin — browser SSO)..."
Connect-PnPOnline -Url $SiteUrl -UseWebLogin

function Ensure-SpFolderRelative {
    param([string] $RelativeUnderLibrary)
    if (-not $RelativeUnderLibrary) { return }
    $parts = @($RelativeUnderLibrary -split '/' | Where-Object { $_ })
    if ($parts.Count -lt 1) { return }

    $ctx = Get-PnPContext
    $web = Get-PnPWeb
    $ctx.Load($web)
    $ctx.ExecuteQuery()

    $current = ($web.ServerRelativeUrl.TrimEnd('/') + "/$LibraryRoot")
    foreach ($p in $parts) {
        $target = "$current/$p"
        try {
            $folder = $web.GetFolderByServerRelativeUrl($target)
            $ctx.Load($folder)
            $ctx.ExecuteQuery()
        } catch {
            try {
                $parentFolder = $web.GetFolderByServerRelativeUrl($current)
                $ctx.Load($parentFolder)
                $ctx.ExecuteQuery()
                $newFolder = $parentFolder.Folders.Add($p)
                $ctx.Load($newFolder)
                $ctx.ExecuteQuery()
            } catch {
                Write-Warning "Could not create folder '$target' ($($_.Exception.Message)). Create it in SharePoint UI or fix permissions, then re-run."
                throw
            }
        }
        $current = $target
    }
}

$dirPaths = @()
Get-ChildItem $pagesDir -Recurse -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    $rel = $_.FullName.Substring($pagesDir.Length).TrimStart('\', '/')
    if ($rel) { $dirPaths += $rel.Replace('\', '/') }
}
$dirPaths = $dirPaths | Sort-Object { $_.Length } -Unique
if ($SkipSprintEvidence) {
    $dirPaths = $dirPaths | Where-Object { $_ -notmatch '^03 - Sprint QA Evidence' }
}
foreach ($dp in $dirPaths) { Ensure-SpFolderRelative -RelativeUnderLibrary $dp }

$htmlFiles = Get-ChildItem $pagesDir -Recurse -Filter "*.html" -File
$assetFiles = Get-ChildItem $pagesDir -Recurse -Filter "*.png" -File -ErrorAction SilentlyContinue
foreach ($f in $assetFiles) {
    $rel = $f.FullName.Substring($pagesDir.Length).TrimStart('\', '/')
    if ($SkipSprintEvidence -and $rel -match '^03 - Sprint QA Evidence') { continue }
    if ($rel -notmatch '^03 - Sprint QA Evidence') { continue }
    $parentRel = Split-Path $rel -Parent
    $spFolder = "$LibraryRoot/$($parentRel.Replace('\', '/'))"
    $relOnly = $spFolder.Substring($LibraryRoot.Length).TrimStart('/')
    Ensure-SpFolderRelative -RelativeUnderLibrary $relOnly
    Write-Host "Uploading asset $rel ..."
    try { Remove-PnPFile -Url "$spFolder/$($f.Name)" -Force -ErrorAction SilentlyContinue } catch { }
    Add-PnPFile -Path $f.FullName -Folder $spFolder -NewFileName $f.Name | Out-Null
}

foreach ($f in $htmlFiles) {
    $rel = $f.FullName.Substring($pagesDir.Length).TrimStart('\', '/')
    if ($SkipSprintEvidence -and $rel -match '^03 - Sprint QA Evidence') { continue }
    $parentRel = Split-Path $rel -Parent
    $spFolder = if ($parentRel) {
        "$LibraryRoot/$($parentRel.Replace('\', '/'))"
    } else {
        "$LibraryRoot/00 - Start Here"
    }
    $name = $f.Name
    Write-Host "Uploading $spFolder/$name ..."
    try { Remove-PnPFile -Url "$spFolder/$name" -Force -ErrorAction SilentlyContinue } catch { }
    Add-PnPFile -Path $f.FullName -Folder $spFolder -NewFileName $name | Out-Null
}

# Remove obsolete flat copies from 00 - Start Here (older layout)
$obsolete = @(
    "Application-Guides-Home.html",
    "QA-Get-Access-Day-1.html",
    "QA-Product-Links.html",
    "QA-Manual-Regression-Unqork.html",
    "QA-How-We-Test-a-Story.html",
    "QA-LogRocket-Privacy.html",
    "QA-Release-Test-Data.html",
    "QA-Production-Readiness.html",
    "DOE-What-It-Is.html",
    "DOE-Group-1-Guide.html",
    "DOE-Group-2-and-2-2-Guide.html",
    "IST-Overview.html"
)
$startHere = "$LibraryRoot/00 - Start Here"
foreach ($o in $obsolete) {
    try { Remove-PnPFile -Url "$startHere/$o" -Force -ErrorAction Stop } catch { }
}

Write-Host "Done. Two front doors:"
Write-Host "  QA:          https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/00%20-%20Start%20Here/QA-Home.html"
Write-Host "  Application: https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/00%20-%20Start%20Here/Application-Home.html"