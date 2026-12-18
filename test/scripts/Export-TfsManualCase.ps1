# Strip private-repo references from a manual case for TFS paste.
# Usage: .\test\scripts\Export-TfsManualCase.ps1 -CasePath test\manual\team-ravens-unqork\...\RAV-*.md
param(
  [Parameter(Mandatory)][string]$CasePath
)
$hub = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if (-not (Test-Path (Join-Path $hub 'test'))) { $hub = Split-Path $PSScriptRoot -Parent }
$full = if ([IO.Path]::IsPathRooted($CasePath)) { $CasePath } else { Join-Path $hub $CasePath }
if (-not (Test-Path $full)) { throw "Not found: $full" }
$text = [IO.File]::ReadAllText($full)
# Remove markdown links to repo paths; keep link text
$text = [regex]::Replace($text, '\[([^\]]+)\]\((?:\.\./)+[^)]+\)', '$1')
$text = [regex]::Replace($text, '\[([^\]]+)\]\(/?f/(?:test|hub|kb|ist|doe)/[^)]+\)', '$1')
# Remove image embeds that point at repo (team attaches PNGs in TFS)
$text = [regex]::Replace($text, '!\[[^\]]*\]\((?:\.\./)+[^)]+\)\s*', '')
$text = $text -replace '(?m)^.*_shared/reference-screens.*\r?\n', ''
$text = $text -replace '(?m)^.*knowledge/team-ravens.*\r?\n', ''
$text = $text -replace '(?m)^.*knowledge/onboarding-kb.*\r?\n', ''
$text = $text -replace '(?m)^.*products/ist.*\r?\n', ''
$outDir = Join-Path $hub 'test\manual\team-ravens-unqork\_tfs-export\out'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$name = [IO.Path]::GetFileNameWithoutExtension($full) + '-TFS.md'
$out = Join-Path $outDir $name
[IO.File]::WriteAllText($out, $text.Trim() + "`n")
Write-Host "Wrote $out"