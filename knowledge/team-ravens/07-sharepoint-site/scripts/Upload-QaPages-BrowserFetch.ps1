# Writes chunk manifest for agent browser upload (SharePoint REST via page cookies).
$pagesDir = Join-Path (Split-Path $PSScriptRoot -Parent) "pages"
$manifest = Join-Path $PSScriptRoot "upload-chunks.json"
$items = @()
Get-ChildItem (Join-Path $pagesDir "QA-*.html") | Sort-Object Name | ForEach-Object {
    $name = $_.Name
    $b64Path = Join-Path $pagesDir ("_upload_" + $name + ".b64")
    if (-not (Test-Path $b64Path)) { throw "Missing $b64Path — run Encode-QaPagesForUpload.ps1 first" }
    $b64 = [IO.File]::ReadAllText($b64Path)
    $chunkSize = 3500
    $chunks = @()
    for ($i = 0; $i -lt $b64.Length; $i += $chunkSize) {
        $len = [Math]::Min($chunkSize, $b64.Length - $i)
        $chunks += $b64.Substring($i, $len)
    }
    $items += [pscustomobject]@{ file = $name; chunks = $chunks }
}
$items | ConvertTo-Json -Depth 5 -Compress | Set-Content -Path $manifest -Encoding UTF8
Write-Output "Wrote $($items.Count) files to $manifest"