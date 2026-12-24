#Requires -Version 5.1
param([Parameter(Mandatory)][string] $StagingRoot)
$ErrorActionPreference = "Stop"
$roots = @("00 - Start Here", "01 - QA Guides", "02 - Application Guides")
$issues = @()
foreach ($root in $roots) {
    $dir = Join-Path $StagingRoot $root
    if (-not (Test-Path $dir)) { continue }
    Get-ChildItem $dir -Filter "*.html" -File | ForEach-Object {
        $pageDir = $_.DirectoryName
        $content = Get-Content $_.FullName -Raw
        foreach ($m in [regex]::Matches($content, 'href="([^"]+\.html)"')) {
            $href = $m.Groups[1].Value
            if ($href -match '^https?://') { continue }
            if ($href -match '/0/') { $issues += "$($_.Name): suspicious href $href" }
            $target = [System.IO.Path]::GetFullPath((Join-Path $pageDir $href))
            if (-not (Test-Path $target)) { $issues += "$($_.Name): missing $href" }
        }
    }
}
if ($issues.Count -gt 0) {
    $issues | ForEach-Object { Write-Warning $_ }
    throw "$($issues.Count) hub link issue(s)."
}
Write-Host "Hub page links OK (00/01/02)."