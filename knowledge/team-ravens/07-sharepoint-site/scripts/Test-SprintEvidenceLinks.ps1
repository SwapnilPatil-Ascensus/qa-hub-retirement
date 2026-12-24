#Requires -Version 5.1
param(
    [Parameter(Mandatory)]
    [string] $StagingRoot
)
$ErrorActionPreference = "Stop"
$evRoot = Join-Path $StagingRoot "03 - Sprint QA Evidence"
if (-not (Test-Path $evRoot)) { throw "Missing sprint evidence under staging." }
$issues = @()
Get-ChildItem $evRoot -Recurse -Filter "*.html" -File | ForEach-Object {
    $pageDir = $_.DirectoryName
    $content = Get-Content $_.FullName -Raw
    foreach ($m in [regex]::Matches($content, 'href="([^"]+)"')) {
        $href = $m.Groups[1].Value
        if ($href -match '^https?://') { continue }
        $target = [System.IO.Path]::GetFullPath((Join-Path $pageDir $href))
        if (-not $target.StartsWith([System.IO.Path]::GetFullPath($StagingRoot), [StringComparison]::OrdinalIgnoreCase)) { continue }
        if (-not (Test-Path $target)) {
            $issues += "$($_.Name): href $href"
        }
    }
    foreach ($m in [regex]::Matches($content, 'src="([^"]+)"')) {
        $src = $m.Groups[1].Value
        if ($src -match '^https?://') { continue }
        $target = [System.IO.Path]::GetFullPath((Join-Path $pageDir $src))
        if (-not (Test-Path $target)) {
            $issues += "$($_.Name): img $src"
        }
    }
}
if ($issues.Count -gt 0) {
    $issues | ForEach-Object { Write-Warning $_ }
    throw "$($issues.Count) broken link(s) in sprint evidence HTML."
}
Write-Host "Sprint evidence links OK ($($(Get-ChildItem $evRoot -Recurse -Filter '*.html').Count) pages)."