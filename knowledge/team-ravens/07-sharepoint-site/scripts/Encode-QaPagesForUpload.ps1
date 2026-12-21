$pagesDir = Join-Path (Split-Path $PSScriptRoot -Parent) "pages"
Get-ChildItem (Join-Path $pagesDir "QA-*.html") | ForEach-Object {
    $b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($_.FullName))
    $out = Join-Path $pagesDir ("_upload_" + $_.Name + ".b64")
    Set-Content -Path $out -Value $b64 -NoNewline -Encoding ascii
    Write-Output ("{0} {1}" -f $_.Name, $b64.Length)
}