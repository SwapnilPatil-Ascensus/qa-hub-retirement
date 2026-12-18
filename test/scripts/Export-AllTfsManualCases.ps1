# Export every RAV-*.md case to _tfs-export/out/*-TFS.md and build filing manifest for QA Hub.
$hub = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if (-not (Test-Path (Join-Path $hub 'test\manual'))) {
  $hub = Split-Path $PSScriptRoot -Parent
}
$root = Join-Path $hub 'test\manual\team-ravens-unqork'
$exportScript = Join-Path $PSScriptRoot 'Export-TfsManualCase.ps1'
$files = Get-ChildItem -Path $root -Recurse -Filter 'RAV-*.md' | Where-Object { $_.FullName -notmatch '_tfs-export' } | Sort-Object FullName

function Get-Suite([string]$rel) {
  if ($rel -match '01-doe-group-1\\01-landing') { return '01 DOE G1 — Landing and fees' }
  if ($rel -match '01-doe-group-1\\02-advisor') { return '01 DOE G1 — Advisor flow (shared)' }
  if ($rel -match '01-doe-group-1\\03-sponsor') { return '01 DOE G1 — Sponsor flow (shared)' }
  if ($rel -match '01-doe-group-1\\04-dashboard') { return '01 DOE G1 — Dashboard (shared)' }
  if ($rel -match '\\02-doe-group-2\\') { return '02 DOE Group 2' }
  if ($rel -match '\\combos\\') { return '03 DOE G2.2 — Sales Portal combinations' }
  if ($rel -match '03-doe-group-2-2') { return '03 DOE G2.2 — Welcome email smokes' }
  if ($rel -match '04-ist') { return '04 IST advisor app' }
  return 'Team Ravens — Unqork manual regression'
}

$entries = @()
foreach ($f in $files) {
  $relFromHub = $f.FullName.Substring($hub.Length).TrimStart('\') -replace '\\', '/'
  & $exportScript -CasePath $relFromHub
  $tfsName = $f.BaseName + '-TFS.md'
  $tfsRel = 'manual/team-ravens-unqork/_tfs-export/out/' + $tfsName
  $testRoot = Join-Path $hub 'test'
  $sourceRel = $f.FullName.Substring($testRoot.Length).TrimStart('\') -replace '\\', '/'
  $tfsUrl = '/f/test/' + [string]::Join('/', @($tfsRel -split '/' | ForEach-Object { [Uri]::EscapeDataString($_) }))
  $entries += [pscustomobject]@{
    id         = $f.BaseName
    suite      = Get-Suite ($f.FullName.Substring($root.Length))
    title      = $f.BaseName -replace '^RAV-', '' -replace '-', ' '
    sourcePath = $sourceRel
    tfsExport  = $tfsRel
    tfsUrl     = $tfsUrl
  }
}

$manifest = @{
  generated   = (Get-Date -Format 'yyyy-MM-ddTHH:mm:ss')
  planName    = 'Team Ravens — Unqork manual regression'
  tfsTestHub  = 'https://tfs.ascensus.com/tfs/PSG/Portfolio/_testManagement'
  tfsNewPlan  = 'https://tfs.ascensus.com/tfs/PSG/Portfolio/_testManagement?_a=plans'
  caseCount   = $entries.Count
  sharedSteps = @(
    @{ title = 'Sales Portal QA sign-in'; file = 'manual/team-ravens-unqork/_tfs-export/modules/TFS-SHARED-sales-portal-sign-in.md' }
    @{ title = 'Synthetic test data (advisor/sponsor)'; file = 'manual/team-ravens-unqork/_tfs-export/modules/TFS-DATA-synthetic-persona.md' }
  )
  cases       = $entries
}
$manifestPath = Join-Path $hub 'test\manual\team-ravens-unqork\_tfs-export\tfs-filing-manifest.json'
$manifest | ConvertTo-Json -Depth 6 | Set-Content $manifestPath -Encoding utf8
Write-Host "Exported $($files.Count) cases. Manifest: $manifestPath"