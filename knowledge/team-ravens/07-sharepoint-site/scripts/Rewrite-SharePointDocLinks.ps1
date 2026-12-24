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

function Get-DocRelHref {
    param(
        [string] $FromFolder,
        [string] $TargetFile
    )
    $toFolder = Get-DocFolderName $TargetFile
    if ($FromFolder -eq $toFolder) { return $TargetFile }
    $up = if ($FromFolder -eq "00 - Start Here") { ".." } else { ".." }
    return "$up/$toFolder/$TargetFile"
}

function Get-RelPathToFile {
    param(
        [string] $FromFolder,
        [string] $TargetRel
    )
    $targetRel = $TargetRel.Replace('\', '/')
    $targetDir = Split-Path $targetRel -Parent
    $targetFile = Split-Path $targetRel -Leaf
    if ($targetDir -and ($targetDir -eq $FromFolder)) { return $targetFile }
    if (-not $FromFolder) { return $targetRel }
    $depth = @($FromFolder -split '/' | Where-Object { $_ }).Count
    $prefix = (@('..') * $depth) -join '/'
    return "$prefix/$targetRel"
}

$folderMap = @{}
Get-ChildItem $StagingRoot -Recurse -Filter "*.html" -File | ForEach-Object {
    $rel = $_.FullName.Substring($StagingRoot.Length).TrimStart('\', '/')
    $folder = Split-Path $rel -Parent
    if (-not $folder) { $folder = Get-DocFolderName $_.Name }
    $folderMap[$_.Name] = $folder.Replace('\', '/')
}

$htmlFiles = Get-ChildItem $StagingRoot -Recurse -Filter "*.html" -File
foreach ($file in $htmlFiles) {
    $rel = $file.FullName.Substring($StagingRoot.Length).TrimStart('\', '/')
    $fromFolder = Split-Path $rel -Parent
    if (-not $fromFolder) { $fromFolder = $folderMap[$file.Name] }
    $fromFolder = $fromFolder.Replace('\', '/')
    if ($fromFolder -match '^03 - Sprint QA Evidence') {
        continue
    }
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = [regex]::Replace($content, 'href="([A-Za-z0-9_-]+\.html)"', {
        param($m)
        $target = $m.Groups[1].Value
        if ($target -eq $file.Name) { return $m.Value }
        if ($folderMap.ContainsKey($target)) {
            $targetFolder = $folderMap[$target]
            $href = Get-RelPathToFile -FromFolder $fromFolder -TargetRel "$targetFolder/$target"
        } else {
            $href = Get-DocRelHref -FromFolder $fromFolder -TargetFile $target
        }
        return "href=`"$href`""
    })
  $newContent = $newContent -replace 'Application-Guides-Home\.html', 'Application-Home.html'
    $newContent = [regex]::Replace($newContent, 'href="(\.\./03 - Sprint QA Evidence/[^"]+\.html)"', {
        param($m)
        $target = $m.Groups[1].Value -replace '^\.\./+', ''
        $computed = Get-RelPathToFile -FromFolder $fromFolder -TargetRel $target
        return "href=`"$computed`""
    })
    if ($newContent -ne $content) {
        $utf8 = New-Object System.Text.UTF8Encoding $false
        [System.IO.File]::WriteAllText($file.FullName, $newContent, $utf8)
    }
}
Write-Host "Rewrote relative links under $StagingRoot"