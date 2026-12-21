#Requires -Version 5.1
<#
  Replaces <pre class="mermaid"> blocks with inline SVG (SharePoint does not run local scripts on library HTML).
  Uses Kroki public API — requires outbound HTTPS during publish only.
#>
param(
    [Parameter(Mandatory)]
    [string] $HtmlPath,
    [string] $OutPath,
    [string] $KrokiUrl = "https://kroki.io/mermaid/svg",
    [int] $DelayMs = 400
)

$ErrorActionPreference = "Stop"
if (-not $OutPath) { $OutPath = $HtmlPath }

$html = Get-Content -LiteralPath $HtmlPath -Raw -Encoding UTF8
$pattern = '<pre class="mermaid">\s*([\s\S]*?)</pre>'
$rx = [regex]::new($pattern)

$count = 0
if ($html -notmatch $pattern) {
    if ($OutPath -ne $HtmlPath) {
        Copy-Item -LiteralPath $HtmlPath -Destination $OutPath -Force
    }
    Write-Host "No mermaid blocks in $(Split-Path $HtmlPath -Leaf)"
    exit 0
}

$result = $rx.Replace($html, {
    param($m)
    $script:count++
    $diagram = $m.Groups[1].Value.Trim()
    if (-not $diagram) { return $m.Value }
    Start-Sleep -Milliseconds $DelayMs
    try {
        $resp = Invoke-WebRequest -Uri $KrokiUrl -Method POST -Body $diagram `
            -ContentType "text/plain; charset=utf-8" -UseBasicParsing -TimeoutSec 120
    } catch {
        throw "Kroki failed for diagram #$count in $(Split-Path $HtmlPath -Leaf): $($_.Exception.Message)"
    }
    $svg = $resp.Content
    $svg = $svg -replace '(?is)<script[\s\S]*?</script>', ''
    $name = "mermaid-diagram-$count"
    return "<div class=`"mermaid-baked`" role=`"img`" aria-label=`"$name`">`n$svg`n</div>"
})

# SharePoint library HTML: drop script tags that only existed for client-side Mermaid.
$result = $result -replace '(?is)\s*<script src="assets/mermaid\.min\.js"></script>\s*', "`n"
$result = $result -replace '(?is)\s*<script src="assets/diagram-init\.js"></script>\s*', "`n"

Write-Host "Baked $count diagram(s) in $(Split-Path $HtmlPath -Leaf)"

if ($result -match 'mermaid-baked' -and $result -notmatch '\.mermaid-baked\s+svg') {
    $inject = @"
    .mermaid-baked svg { max-width: none !important; height: auto !important; display: block; margin: 0 auto; }
"@
    $result = $result -replace '</style>', "$inject  </style>"
}

$outDir = Split-Path -Parent $OutPath
if ($outDir -and -not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}
$utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($OutPath, $result, $utf8NoBom)