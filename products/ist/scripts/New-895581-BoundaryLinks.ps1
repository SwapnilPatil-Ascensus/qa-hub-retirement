$ErrorActionPreference = 'Stop'
$base = 'https://internal-api-qa.ascensus.com/onboarding/api/'
$pdir = Join-Path (Split-Path $PSScriptRoot -Parent) 'Docs\scenarios\payloads'
$specs = @(
  @{ Key = 'H1-2M'; File = 'H1.json'; Assets = 2000000; Tag = '908623 Startup 2M' }
  @{ Key = 'H3-999999'; File = 'H3.json'; Assets = 999999; Tag = '908623 Transfer 999999' }
  @{ Key = 'H3-1M'; File = 'H3.json'; Assets = 1000000; Tag = '908623 Transfer 1M' }
)
$out = @()
$n = 0
foreach ($s in $specs) {
  $n++
  $p = Get-Content (Join-Path $pdir $s.File) -Raw | ConvertFrom-Json
  $prop = (Get-Date).AddSeconds($n * 3).ToString('yyMMddHHmmss')
  $p.salesProposalId = $prop
  $p.estimatedAssets = $s.Assets
  $p.businessName = ($s.Tag + ' ' + $prop).Trim()
  $created = Invoke-RestMethod -Uri ($base + 'investments') -Method Post -Body ($p | ConvertTo-Json -Depth 6) -ContentType 'application/json'
  $got = Invoke-RestMethod -Uri ($base + 'investments/' + $created.investmentId) -Method Get
  $out += [pscustomobject]@{
    key          = $s.Key
    proposal     = $prop
    investmentId = $created.investmentId
    cc           = $got.data.commandCenterCode
    assets       = $s.Assets
    installation = $p.installationType
    planType     = $p.planType
  }
  Start-Sleep -Seconds 1
}
$storyOut = Join-Path (Split-Path $PSScriptRoot -Parent) 'releases\2026\sprint-113\stories\895581-ist-hide-models-portfolio-review-section-on-revi\908623-boundary-investments.json'
$out | ConvertTo-Json -Depth 4 | Set-Content $storyOut -Encoding UTF8
$out | Format-Table -AutoSize
Write-Host $storyOut