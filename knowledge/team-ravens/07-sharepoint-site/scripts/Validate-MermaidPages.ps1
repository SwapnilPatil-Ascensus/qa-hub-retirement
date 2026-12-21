#Requires -Version 5.1
# Quick syntax check: every pre.mermaid block must be non-empty.
$pagesDir = Join-Path (Split-Path $PSScriptRoot -Parent) "pages"
$files = Get-ChildItem $pagesDir -Filter "*.html" -File
$fail = $false
foreach ($f in $files) {
    $html = Get-Content $f.FullName -Raw
    $matches = [regex]::Matches($html, '<pre class="mermaid">\s*([\s\S]*?)</pre>')
    foreach ($m in $matches) {
        $body = $m.Groups[1].Value.Trim()
        if (-not $body) {
            Write-Error "$($f.Name): empty mermaid block"
            $fail = $true
        }
    }
}
if ($fail) { exit 1 }
Write-Host "Mermaid blocks OK in $($files.Count) HTML files."
exit 0