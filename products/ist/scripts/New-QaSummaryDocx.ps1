<#
.SYNOPSIS
  Builds a Word QA summary (.docx) from a JSON spec, with embedded screenshots. Uses Word COM. Local only.

.DESCRIPTION
  Never calls TFS or any API. Reads a spec file and image files from disk and writes one .docx.
  Spec blocks (in order), each an object with "type":
    title      { text }
    h1         { text }
    h2         { text }
    p          { text, bold? }
    bullets    { items: [text, ...] }
    table      { header: [..], rows: [[..], ..] }
    image      { path (relative to the spec folder), caption, width? (points, default 430) }
    pagebreak  {}

.EXAMPLE
  .\New-QaSummaryDocx.ps1 -SpecPath ..\releases\2026\sprint-111\stories\893804-...\docx-spec.json -OutPath ..\releases\...\893804-qa-summary.docx
#>
param(
  [Parameter(Mandatory = $true)][string]$SpecPath,
  [Parameter(Mandatory = $true)][string]$OutPath
)
$ErrorActionPreference = 'Stop'
$specFull = (Resolve-Path $SpecPath).Path
$specDir = Split-Path $specFull -Parent
$spec = Get-Content $specFull -Raw -Encoding UTF8 | ConvertFrom-Json
$outFull = [System.IO.Path]::GetFullPath((Join-Path (Get-Location) $OutPath))

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$word.DisplayAlerts = 0
try {
  $doc = $word.Documents.Add()
  $doc.PageSetup.LeftMargin = 54; $doc.PageSetup.RightMargin = 54
  $doc.PageSetup.TopMargin = 54; $doc.PageSetup.BottomMargin = 54
  $normal = $doc.Styles.Item(-1)   # wdStyleNormal
  $normal.Font.Name = 'Calibri'; $normal.Font.Size = 11
  $normal.ParagraphFormat.SpaceAfter = 6
  $sel = $word.Selection

  function Add-Para([string]$text, [int]$style, [bool]$bold = $false) {
    $sel.Style = $doc.Styles.Item($style)
    $sel.Font.Bold = [int]$bold
    $sel.TypeText($text)
    $sel.TypeParagraph()
    $sel.Font.Bold = 0
  }

  foreach ($b in $spec.blocks) {
    switch ($b.type) {
      'title' { Add-Para $b.text -63 }            # wdStyleTitle
      'h1'    { Add-Para $b.text -2 }             # wdStyleHeading1
      'h2'    { Add-Para $b.text -3 }             # wdStyleHeading2
      'p'     { Add-Para $b.text -1 ([bool]$b.bold) }
      'bullets' {
        foreach ($i in $b.items) { Add-Para $i -49 }   # wdStyleListBullet
      }
      'table' {
        $cols = $b.header.Count
        $rows = $b.rows.Count + 1
        $sel.Style = $doc.Styles.Item(-1)
        $t = $doc.Tables.Add($sel.Range, $rows, $cols)
        $t.Borders.Enable = $true
        $t.Range.Font.Size = 9.5
        for ($c = 0; $c -lt $cols; $c++) {
          $cell = $t.Cell(1, $c + 1)
          $cell.Range.Text = [string]$b.header[$c]
          $cell.Range.Font.Bold = 1
          $cell.Shading.BackgroundPatternColor = 15132390
        }
        for ($r = 0; $r -lt $b.rows.Count; $r++) {
          for ($c = 0; $c -lt $cols; $c++) {
            $t.Cell($r + 2, $c + 1).Range.Text = [string]$b.rows[$r][$c]
          }
        }
        $t.AutoFitBehavior(2) | Out-Null     # window
        $sel.EndKey(6) | Out-Null            # wdStory
        $sel.TypeParagraph()
      }
      'image' {
        $img = Join-Path $specDir $b.path
        if (-not (Test-Path $img)) { throw "Missing image: $img" }
        $sel.Style = $doc.Styles.Item(-1)
        $shape = $sel.InlineShapes.AddPicture($img, $false, $true)
        $w = 430; if ($b.width) { $w = [double]$b.width }
        $ratio = $shape.Height / $shape.Width
        $shape.LockAspectRatio = -1
        $shape.Width = $w
        $shape.Height = $w * $ratio
        $sel.TypeParagraph()
        $sel.Style = $doc.Styles.Item(-1)
        $sel.Font.Italic = 1; $sel.Font.Size = 9
        $sel.TypeText([string]$b.caption)
        $sel.Font.Italic = 0; $sel.Font.Size = 11
        $sel.TypeParagraph()
      }
      'pagebreak' { $sel.InsertBreak(7) }       # wdPageBreak
    }
  }
  $doc.SaveAs([ref]$outFull, [ref]16)           # wdFormatXMLDocument (.docx)
  $doc.Close([ref]0)
  Write-Output "Wrote $outFull"
}
finally {
  $word.Quit()
  [System.Runtime.InteropServices.Marshal]::ReleaseComObject($word) | Out-Null
}
