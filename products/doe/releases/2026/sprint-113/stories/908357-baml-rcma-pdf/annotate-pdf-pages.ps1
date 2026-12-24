# Annotate rendered PDF page PNGs (burn-in boxes). Requires export-pdf-evidence render first.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

function Draw-AnnotatedImage(
  [string]$SourcePath,
  [string]$OutPath,
  [array]$Boxes
) {
  if (-not (Test-Path $SourcePath)) { return }
  $src = [Drawing.Image]::FromFile((Resolve-Path $SourcePath))
  $bmp = New-Object Drawing.Bitmap $src.Width, $src.Height
  $g = [Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.DrawImage($src, 0, 0, $src.Width, $src.Height)
  $thick = [Math]::Max(3, [int]($src.Width / 270))
  foreach ($b in $Boxes) {
    $x = [int]($b.X * $src.Width); $y = [int]($b.Y * $src.Height)
    $w = [int]($b.W * $src.Width); $h = [int]($b.H * $src.Height)
    $col = [Drawing.ColorTranslator]::FromHtml($(if ($b.Color) { $b.Color } else { '#dc2626' }))
    $pen = New-Object Drawing.Pen($col, $thick)
    $g.DrawRectangle($pen, $x, $y, $w, $h)
    $pen.Dispose()
    if ($b.Label) {
      $font = New-Object Drawing.Font('Segoe UI', [Math]::Max(10, $src.Width / 58), [Drawing.FontStyle]::Bold)
      $sz = $g.MeasureString([string]$b.Label, $font)
      $lx = $x; $ly = [Math]::Max(0, $y - $sz.Height - 4)
      $g.FillRectangle((New-Object Drawing.SolidBrush($col)), $lx, $ly, $sz.Width + 8, $sz.Height + 4)
      $g.DrawString([string]$b.Label, $font, [Drawing.Brushes]::White, $lx + 4, $ly + 2)
      $font.Dispose()
    }
  }
  $bmp.Save($OutPath, [Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose(); $src.Dispose()
}

$base = Join-Path $PSScriptRoot 'evidence\pdf-pages'
# RCMA Application — mapped field band (page 3)
$fieldBoxes = @(
  @{ X = 0.08; Y = 0.52; W = 0.84; H = 0.22; Label = 'legalPlanName · businessName · businessAddress'; Color = '#059669' }
)
# Page 4 — EIN + fiduciary + stamp row
$p4Boxes = @(
  @{ X = 0.08; Y = 0.38; W = 0.84; H = 0.12; Label = 'planFiduciary1'; Color = '#059669' }
  @{ X = 0.08; Y = 0.52; W = 0.84; H = 0.10; Label = 'businessName + businessEIN'; Color = '#059669' }
  @{ X = 0.08; Y = 0.64; W = 0.35; H = 0.08; Label = 'SertifiSStamp_1 (sign block)'; Color = '#7c3aed' }
)
# Brochure cover date (page 42) — lower banner
$p42Prod = @(
  @{ X = 0.05; Y = 0.72; W = 0.90; H = 0.08; Label = 'PRO: September 18, 2026'; Color = '#dc2626' }
)
$p42After = @(
  @{ X = 0.05; Y = 0.72; W = 0.90; H = 0.08; Label = 'NEW: January 4, 2027 (story 908357)'; Color = '#1d4ed8' }
)
# Item 2 interim bullets (page 43)
$p43Prod = @(
  @{ X = 0.06; Y = 0.22; W = 0.88; H = 0.55; Label = 'PRO Item 2 interim — Support Fees / old Analytics'; Color = '#dc2626' }
)
$p43After = @(
  @{ X = 0.06; Y = 0.22; W = 0.88; H = 0.38; Label = 'NEW Item 2 — FSA + revised Analytics'; Color = '#1d4ed8' }
)
$p44After = @(
  @{ X = 0.06; Y = 0.18; W = 0.88; H = 0.55; Label = 'NEW — Sept 18, 2026 Brochure Update (history)'; Color = '#1d4ed8' }
)

Draw-AnnotatedImage "$base\PROD_WithData_Sep2026_Brochure_p03.png" "$base\PROD_p03-fields-annotated.png" $fieldBoxes
Draw-AnnotatedImage "$base\BamlRCMAWithData_After_Jan2027_p03.png" "$base\AFTER_p03-fields-annotated.png" $fieldBoxes
Draw-AnnotatedImage "$base\PROD_WithData_Sep2026_Brochure_p04.png" "$base\PROD_p04-fields-annotated.png" $p4Boxes
Draw-AnnotatedImage "$base\BamlRCMAWithData_After_Jan2027_p04.png" "$base\AFTER_p04-fields-annotated.png" $p4Boxes
Draw-AnnotatedImage "$base\PROD_WithData_Sep2026_Brochure_p42.png" "$base\PROD_p42-cover-annotated.png" $p42Prod
Draw-AnnotatedImage "$base\BamlRCMAWithData_After_Jan2027_p42.png" "$base\AFTER_p42-cover-annotated.png" $p42After
Draw-AnnotatedImage "$base\PROD_WithData_Sep2026_Brochure_p43.png" "$base\PROD_p43-item2-annotated.png" $p43Prod
Draw-AnnotatedImage "$base\BamlRCMAWithData_After_Jan2027_p43.png" "$base\AFTER_p43-item2-annotated.png" $p43After
Draw-AnnotatedImage "$base\BamlRCMAWithData_After_Jan2027_p44.png" "$base\AFTER_p44-history-annotated.png" $p44After