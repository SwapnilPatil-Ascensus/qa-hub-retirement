# Burn-in boxes + labels for HTML/Word evidence. Run from build-report.ps1.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

function Draw-AnnotatedImage(
  [string]$SourcePath,
  [string]$OutPath,
  [array]$Boxes
) {
  $src = [Drawing.Image]::FromFile((Resolve-Path $SourcePath))
  $bmp = New-Object Drawing.Bitmap $src.Width, $src.Height
  $g = [Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [Drawing.Text.TextRenderingHint]::ClearTypeGridFit
  $g.DrawImage($src, 0, 0, $src.Width, $src.Height)
  $thick = [Math]::Max(2, [int]($src.Width / 200))
  foreach ($b in $Boxes) {
    $x = [int]$b.X; $y = [int]$b.Y; $w = [int]$b.W; $h = [int]$b.H
    $col = if ($b.Color) { [Drawing.ColorTranslator]::FromHtml($b.Color) } else { [Drawing.Color]::FromArgb(220, 38, 38) }
    $pen = New-Object Drawing.Pen($col, $thick)
    $g.DrawRectangle($pen, $x, $y, $w, $h)
    $pen.Dispose()
    if ($b.Label) {
      $font = New-Object Drawing.Font('Segoe UI', [Math]::Max(9, $src.Width / 55), [Drawing.FontStyle]::Bold)
      $label = [string]$b.Label
      $sz = $g.MeasureString($label, $font)
      $lx = $x
      $ly = [Math]::Max(0, $y - $sz.Height - 2)
      $g.FillRectangle((New-Object Drawing.SolidBrush($col)), $lx, $ly, $sz.Width + 6, $sz.Height + 2)
      $g.DrawString($label, $font, [Drawing.Brushes]::White, $lx + 3, $ly + 1)
      $font.Dispose()
    }
    if ($b.ArrowToX -ne $null) {
      $ax = [int]$b.ArrowToX; $ay = [int]$b.ArrowToY
      $cx = $x + [int]($w / 2); $cy = $y
      $apen = New-Object Drawing.Pen($col, $thick)
      $g.DrawLine($apen, $cx, $cy, $ax, $ay)
      $g.FillEllipse((New-Object Drawing.SolidBrush($col)), $ax - 4, $ay - 4, 8, 8)
      $apen.Dispose()
    }
  }
  $dir = Split-Path $OutPath -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  $bmp.Save($OutPath, [Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose(); $src.Dispose()
}

$base = Join-Path $PSScriptRoot 'evidence\reference-screens'

# Side-by-side: left = PRO Sept 2026, right = Jan 2027 After (817x358)
Draw-AnnotatedImage `
  (Join-Path $base 'item2-before-after-sidebyside.png') `
  (Join-Path $base 'item2-sidebyside-annotated.png') `
  @(
    @{ X = 28; Y = 118; W = 355; H = 95; Label = '1 PRO interim — Support Fees + old Data Analytics'; Color = '#dc2626' }
    @{ X = 430; Y = 105; W = 365; H = 110; Label = '2 Jan 2027 interim — FSA incentive + new Analytics'; Color = '#1d4ed8' }
    @{ X = 55; Y = 8; W = 300; H = 42; Label = 'Before file: bamlRCMA (PRO)'; Color = '#6b7280' }
    @{ X = 455; Y = 8; W = 320; H = 42; Label = 'After file: Jan 2027 stub PDF'; Color = '#6b7280' }
  )

# Detail crop (793x495) — emphasize changed bullets
Draw-AnnotatedImage `
  (Join-Path $base 'item2-detail.png') `
  (Join-Path $base 'item2-detail-annotated.png') `
  @(
    @{ X = 40; Y = 175; W = 710; H = 130; Label = 'Item 2 MATERIAL CHANGES — compare interim bullets'; Color = '#dc2626' }
    @{ X = 48; Y = 298; W = 690; H = 85; Label = 'After only: Sept 18, 2026 Brochure Update (history block)'; Color = '#1d4ed8' }
  )

Write-Output 'Annotated screenshots written to evidence/reference-screens/*-annotated.png'