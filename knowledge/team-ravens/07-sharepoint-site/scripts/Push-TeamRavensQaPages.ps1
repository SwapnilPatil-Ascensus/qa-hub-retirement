#Requires -Version 5.1
<#
.SYNOPSIS
  Upload Team Ravens QA HTML pages to SharePoint Documents \ 00 - Start Here.

.DESCRIPTION
  Uses PnP.PowerShell with INTERACTIVE SSO (your browser). No secrets in repo.

.EXAMPLE
  .\knowledge\team-ravens\07-sharepoint-site\scripts\Push-TeamRavensQaPages.ps1
#>
param(
    [string] $SiteUrl = "https://ascensus0.sharepoint.com/sites/TeamRavens",
    [string] $LibraryFolder = "Shared Documents/00 - Start Here"
)

$ErrorActionPreference = "Stop"
$hubRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$pagesDir = Join-Path (Split-Path $PSScriptRoot -Parent) "pages"

if (-not (Test-Path $pagesDir)) {
    throw "Pages folder not found: $pagesDir"
}

function Ensure-PnP {
    if (-not (Get-Module -ListAvailable -Name PnP.PowerShell)) {
        Write-Host "Installing PnP.PowerShell (current user, one-time)..."
        $confirm = $false
        if ($PSCmdlet -and $PSCmdlet.MyInvocation.BoundParameters.ContainsKey("Confirm")) {
            $confirm = $true
        }
        Install-Module PnP.PowerShell -Scope CurrentUser -Force -AllowClobber -Confirm:$false
    }
    Import-Module PnP.PowerShell -ErrorAction Stop
}

Ensure-PnP

Write-Host "Connect to $SiteUrl — complete SSO in the browser window..."
Connect-PnPOnline -Url $SiteUrl -Interactive

# Ensure folder exists
$folderLeaf = Split-Path $LibraryFolder -Leaf
$parent = Split-Path $LibraryFolder -Parent
try {
    $null = Get-PnPFolder -Url $LibraryFolder -ErrorAction Stop
} catch {
    Write-Host "Ensure folder path exists: $LibraryFolder"
    $parts = $LibraryFolder -split '/'
    $built = @()
    foreach ($part in $parts) {
        if (-not $part) { continue }
        $built += $part
        $rel = $built -join '/'
        try { $null = Get-PnPFolder -Url $rel -ErrorAction Stop } catch {
            $parentPath = if ($built.Count -gt 1) { ($built[0..($built.Count - 2)] -join '/') } else { '' }
            if ($parentPath) { Add-PnPFolder -Name $part -Folder $parentPath | Out-Null }
            else { Add-PnPFolder -Name $part -Folder "Shared Documents" | Out-Null }
        }
    }
}

$htmlFiles = @(
    "QA-Home.html",
    "QA-Get-Access-Day-1.html",
    "QA-Product-Links.html",
    "QA-Manual-Regression-Unqork.html",
    "QA-How-We-Test-a-Story.html",
    "QA-LogRocket-Privacy.html",
    "QA-Release-Test-Data.html",
    "QA-Production-Readiness.html",
    "Application-Home.html",
    "DOE-What-It-Is.html",
    "DOE-Group-1-Guide.html",
    "DOE-Group-2-and-2-2-Guide.html",
    "IST-Overview.html"
)

$published = @()
foreach ($name in $htmlFiles) {
    $path = Join-Path $pagesDir $name
    if (-not (Test-Path $path)) {
        Write-Warning "Missing: $name"
        continue
    }
    Write-Host "Uploading $name ..."
    Add-PnPFile -Path $path -Folder $LibraryFolder -NewFileName $name -Replace | Out-Null
    $encoded = [uri]::EscapeDataString($name)
    $published += [pscustomobject]@{
        File  = $name
        Url   = "$SiteUrl/$($LibraryFolder -replace ' ','%20')/$encoded" -replace '/Shared%20Documents', '/Shared%20Documents'
    }
}

# Fix URL: SharePoint uses Shared Documents not encoded path in browser typically
$baseDoc = "$SiteUrl/Shared%20Documents/00%20-%20Start%20Here"
Write-Host ""
Write-Host "Published QA pages (open in browser):"
foreach ($p in $htmlFiles) {
    Write-Host "  $baseDoc/$p"
}
Write-Host ""
Write-Host "Next: edit CollabHome and link to: $baseDoc/QA-Home.html"