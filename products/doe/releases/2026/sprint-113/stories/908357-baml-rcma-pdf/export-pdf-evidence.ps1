# Render key PDF pages to PNG + annotated variants. Called from build-report.ps1.
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
$renderProj = Join-Path $story '_pdfrender\PdfRender\PdfRender.csproj'
$outDir = Join-Path $story 'evidence\pdf-pages'
$pagesDir = $outDir
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

$prod = Join-Path $story 'evidence\pdf\PROD_WithData_Sep2026_Brochure.pdf'
$after = Join-Path $story 'evidence\pdf\BamlRCMAWithData_After_Jan2027.pdf'

function Invoke-Render([string]$pdf, [int[]]$pages) {
  $pageArgs = $pages | ForEach-Object { "$_" }
  dotnet run --project $renderProj -- $pdf $outDir @pageArgs 2>&1 | Out-Null
}

Invoke-Render $prod @(3, 4, 42, 43)
Invoke-Render $after @(3, 4, 42, 43, 44)

. (Join-Path $story 'annotate-pdf-pages.ps1')
Write-Output "PDF page evidence in $pagesDir"