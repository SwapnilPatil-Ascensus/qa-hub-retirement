# Strip repo-only content; keep teammate-safe URLs and tables for TFS push.
param(
  [Parameter(Mandatory)][string]$CasePath
)
$hub = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if (-not (Test-Path (Join-Path $hub 'test'))) { $hub = Split-Path $PSScriptRoot -Parent }
$full = if ([IO.Path]::IsPathRooted($CasePath)) { $CasePath } else { Join-Path $hub $CasePath }
if (-not (Test-Path $full)) { throw "Not found: $full" }
$text = [IO.File]::ReadAllText($full)

# Drop sections teammates cannot use (local repo, atlases, after-run notes).
$dropSectionTitles = @(
  'Reference', 'Reference screenshot', 'Reference screenshots',
  'After run', 'Related advisor data \(next case — not executed here\)',
  'Related advisor data'
)
foreach ($title in $dropSectionTitles) {
  $text = [regex]::Replace($text, "(?s)\r?\n## $title\s*\r?\n.*?(?=\r?\n## |\z)", "`n")
}

# Remove markdown links to repo paths; keep visible link text only.
$text = [regex]::Replace($text, '\[([^\]]+)\]\((?:\.\./)+[^)]+\)', '$1')
$text = [regex]::Replace($text, '\[([^\]]+)\]\(/?f/(?:test|hub|kb|ist|doe)/[^)]+\)', '$1')
$text = [regex]::Replace($text, '!\[[^\]]*\]\((?:\.\./)+[^)]+\)\s*', '')
$text = [regex]::Replace($text, '(?m)^.*\b(_shared|knowledge/|products/ist|products/doe|team-ravens-unqork/|FIELDS-|\.md\)|field atlas).*$', '')
$text = [regex]::Replace($text, '(?m)^\|.*\b(Suite \(local\)|Field atlas|Automated twin|TFS case id|Suite \(TFS\)|Downstream)\b.*\r?\n', '')
$text = [regex]::Replace($text, '(?m)^\s*-\s*`[^`]*\.md`.*\r?\n', '')
$text = [regex]::Replace($text, '(?m)^Save first QA capture.*\r?\n', '')
$text = [regex]::Replace($text, '(?m)^Attach in TFS.*QA Hub local.*\r?\n', '')

# Promote QA URL from header table into Links if missing.
if ($text -match '\|\s*\*?\*?QA URL\*?\*?\s*\|\s*\[([^\]]+)\]\((https?://[^)]+)\)') {
  $label = $Matches[1]; $url = $Matches[2]
  if ($text -notmatch '## Links') {
    $insert = "`n## Links (QA)`n`n| Resource | URL |`n| --- | --- |`n| $label | $url |`n"
    if ($text -match '(?s)(## Preconditions)') { $text = $text -replace '(## Preconditions)', ($insert + '$1') }
    else { $text += $insert }
  }
}

# Backticks around URLs/method lines (TFS HTML does not need them).
$text = [regex]::Replace($text, '`(https?://[^`]+)`', '$1')
$text = $text -replace '`(POST|GET)\s+', '$1 '

# Collapse extra blank lines.
$text = [regex]::Replace($text, "(\r?\n){3,}", "`n`n")
$outDir = Join-Path $hub 'test\manual\team-ravens-unqork\_tfs-export\out'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$name = [IO.Path]::GetFileNameWithoutExtension($full) + '-TFS.md'
$out = Join-Path $outDir $name
[IO.File]::WriteAllText($out, $text.Trim() + "`n")
Write-Host "Wrote $out"