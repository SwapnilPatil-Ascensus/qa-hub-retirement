#Requires -Version 5.1
param(
    [Parameter(Mandatory)]
    [string] $StagingRoot
)

$ErrorActionPreference = "Stop"

function Get-DocFolderName {
    param([string] $FileName)
    switch -Wildcard ($FileName) {
        "QA-Home.html" { return "00 - Start Here" }
        "Application-Home.html" { return "00 - Start Here" }
        "QA-*.html" { return "01 - QA Guides" }
        "DOE-*.html" { return "02 - Application Guides" }
        "IST-*.html" { return "02 - Application Guides" }
        default { return "00 - Start Here" }
    }
}

Get-ChildItem $StagingRoot -Filter "*.html" -File | ForEach-Object {
    $destFolder = Join-Path $StagingRoot (Get-DocFolderName $_.Name)
    if (-not (Test-Path $destFolder)) { New-Item -ItemType Directory -Path $destFolder -Force | Out-Null }
    Move-Item -LiteralPath $_.FullName -Destination (Join-Path $destFolder $_.Name) -Force
}
$spEvidenceSrc = Join-Path $StagingRoot "sprint-evidence"
if (Test-Path $spEvidenceSrc) {
    $dest = Join-Path $StagingRoot "03 - Sprint QA Evidence"
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    Move-Item $spEvidenceSrc $dest -Force
}
Write-Host "Organized HTML into 00 / 01 / 02 / 03 folders under staging."