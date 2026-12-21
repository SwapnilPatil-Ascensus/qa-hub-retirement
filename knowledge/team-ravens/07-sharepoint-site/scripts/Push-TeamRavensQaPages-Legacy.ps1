#Requires -Version 5.1
param(
    [string] $SiteUrl = "https://ascensus0.sharepoint.com/sites/TeamRavens",
    [string] $LibraryRoot = "Shared Documents"
)

$ErrorActionPreference = "Stop"
$pagesDir = if ($env:TEAM_RAVENS_PAGES_DIR) { $env:TEAM_RAVENS_PAGES_DIR } else { Join-Path (Split-Path $PSScriptRoot -Parent) "pages" }

if (-not (Get-Module -ListAvailable SharePointPnPPowerShellOnline)) {
    throw "Install SharePointPnPPowerShellOnline (PS 5.1): Install-Module SharePointPnPPowerShellOnline -MaximumVersion 20"
}
Import-Module SharePointPnPPowerShellOnline -ErrorAction Stop -DisableNameChecking

Write-Host "Connecting to $SiteUrl (UseWebLogin — browser SSO)..."
Connect-PnPOnline -Url $SiteUrl -UseWebLogin

function Ensure-SpFolder {
    param([string] $PathUnderLibrary)
    $parts = $PathUnderLibrary -split '/'
    $built = $parts[0]
    foreach ($p in $parts[1..($parts.Length - 1)]) {
        $parent = $built
        $built = "$built/$p"
        try { $null = Get-PnPFolder -Url $built } catch {
            Add-PnPFolder -Name $p -Folder $parent | Out-Null
        }
    }
}

$docFolders = @("00 - Start Here", "01 - QA Guides", "02 - Application Guides")
foreach ($df in $docFolders) {
    Ensure-SpFolder -PathUnderLibrary "$LibraryRoot/$df"
}

$htmlFiles = Get-ChildItem $pagesDir -Recurse -Filter "*.html" -File
foreach ($f in $htmlFiles) {
    $rel = $f.FullName.Substring($pagesDir.Length).TrimStart('\', '/')
    $spFolder = if ($rel -match '[\\/]') {
        $sub = Split-Path $rel -Parent
        "$LibraryRoot/$($sub.Replace('\', '/'))"
    } else {
        # flat staging fallback → 00 - Start Here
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