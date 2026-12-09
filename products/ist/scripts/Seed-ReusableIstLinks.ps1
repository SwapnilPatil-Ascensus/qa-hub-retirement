# Seeds reusable QA IST links for the most-used command center rows.
# Writes a markdown index WITHOUT portal tokens. Tokens stay only in IstStudio/App_Data/runs.json (gitignored).
# QA only. Does not Submit. Does not touch TFS.
param(
  [int[]]$CommandCenterIds = @(23, 121, 160, 97, 140, 200, 196, 240),
  [string]$StoryId = 'KB-SEED',
  [switch]$SkipIfUnspentExists
)
$ErrorActionPreference = 'Stop'
$hub = 'http://localhost:5090'
$headers = @{ 'Content-Type' = 'application/json'; 'X-QaHub' = '1' }

function Get-Runs {
  try { @(Invoke-RestMethod "$hub/api/ist/links") } catch { @() }
}

$runs = Get-Runs
$created = @()
foreach ($id in $CommandCenterIds) {
  $open = @($runs | Where-Object { -not $_.status -or $_.status -in @('Created','Opened','Walking') } | Where-Object { [string]$_.commandCenterCode -eq [string]$id })
  if ($SkipIfUnspentExists -and $open.Count -gt 0) {
    Write-Host "SKIP CC $id — $($open.Count) unspent link(s) already exist"
    $created += [pscustomobject]@{ cc = $id; action = 'reuse'; proposal = $open[0].salesProposalId; investmentId = $open[0].investmentId }
    continue
  }
  Write-Host "CREATE CC $id ..."
  $body = @{
    combinationId = [string]$id
    installationType = 'Startup'
    storyId = $StoryId
    businessName = $null
    advisorFirstName = 'Swapnil'
    advisorLastName = 'Patil'
    advisorEmailAddress = 'swapnil.patil@ascensus.com'
  } | ConvertTo-Json
  try {
    $r = Invoke-RestMethod -Method Post -Uri "$hub/api/ist/links" -Headers $headers -Body $body -TimeoutSec 90
    if ($r.ok) {
      Write-Host "  OK proposal=$($r.run.salesProposalId) investment=$($r.run.investmentId)"
      $created += [pscustomobject]@{ cc = $id; action = 'created'; proposal = $r.run.salesProposalId; investmentId = $r.run.investmentId; businessName = $r.run.businessName }
    } else {
      Write-Host "  FAIL $($r.error)"
      $created += [pscustomobject]@{ cc = $id; action = 'failed'; error = $r.error }
    }
  } catch {
    Write-Host "  ERR $($_.Exception.Message)"
    $created += [pscustomobject]@{ cc = $id; action = 'failed'; error = $_.Exception.Message }
  }
  Start-Sleep -Seconds 1
}

$runs = Get-Runs
$istRoot = Split-Path $PSScriptRoot -Parent
$kb = Join-Path (Split-Path (Split-Path $istRoot -Parent) -Parent) 'knowledge\onboarding-kb\ist'
New-Item -ItemType Directory -Force -Path $kb | Out-Null
$md = New-Object Text.StringBuilder
[void]$md.AppendLine('# Reusable IST link bank (QA)')
[void]$md.AppendLine('')
[void]$md.AppendLine("Updated: $((Get-Date).ToString('yyyy-MM-dd HH:mm')). Portal tokens are **not** stored here. Open the link from QA Hub → IST → Create & Links.")
[void]$md.AppendLine('')
[void]$md.AppendLine('| When | Proposal | Business | CC | Tracker | Action |')
[void]$md.AppendLine('| --- | --- | --- | --- | --- | --- |')
foreach ($run in ($runs | Select-Object -First 40)) {
  $when = ([string]$run.createdAt).Replace('T',' ').Substring(0, [Math]::Min(16, ([string]$run.createdAt).Length))
  [void]$md.AppendLine("| $when | ``$($run.salesProposalId)`` | $($run.businessName) | $($run.commandCenterCode) | $($run.status) | open in hub |")
}
[void]$md.AppendLine('')
[void]$md.AppendLine('## Seed result this run')
[void]$md.AppendLine('')
foreach ($c in $created) {
  if ($c.action -eq 'failed') { [void]$md.AppendLine("- CC $($c.cc): FAILED — $($c.error)") }
  else { [void]$md.AppendLine("- CC $($c.cc): $($c.action) — proposal ``$($c.proposal)``") }
}
$out = Join-Path $kb 'REUSABLE-LINK-BANK.md'
[IO.File]::WriteAllText($out, $md.ToString(), [Text.UTF8Encoding]::new($false))
Write-Host "Wrote $out"
$created | ConvertTo-Json -Depth 4
