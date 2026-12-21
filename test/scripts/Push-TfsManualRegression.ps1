#requires -Version 5.1
<#
.SYNOPSIS
  Creates (or reuses) the Team Ravens Unqork manual regression test plan, suites, and test cases in TFS.

.DESCRIPTION
  Reads tfs-filing-manifest.json and *_TFS.md exports. Uses PAT from .local/tfs-git-credentials.yaml only.
  Idempotent: reuses plan/suites by name; skips test cases whose RAV id already exists in the target suite.

  Requires explicit permission per QA Hub rules (test management exception). Do not use for sprint stories.

.PARAMETER WhatIf
  Lists actions without POSTing.

.PARAMETER Update
  PATCH steps and description on work items already in tfs-plan-record.json (fixes formatting/links).

.PARAMETER RenameSuites
  Rename static suites to current manifest names (drops numeric 01/02 prefixes).

.PARAMETER AttachScreens
  Upload reference PNGs from _shared/reference-screens and embed in Description (IST/G2.2).

.EXAMPLE
  .\test\scripts\Push-TfsManualRegression.ps1 -Update -RenameSuites -AttachScreens
#>
[CmdletBinding()]
param(
  [switch]$WhatIf,
  [switch]$Update,
  [switch]$RenameSuites,
  [switch]$AttachScreens,
  [string]$AreaPath = 'Portfolio\Team Ravens',
  [string]$IterationPath = 'Portfolio'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$hub = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if (-not (Test-Path (Join-Path $hub 'test\manual'))) { $hub = Split-Path $PSScriptRoot -Parent }

$manifestPath = Join-Path $hub 'test\manual\team-ravens-unqork\_tfs-export\tfs-filing-manifest.json'
if (-not (Test-Path $manifestPath)) {
  throw "Run Export-AllTfsManualCases.ps1 first. Missing: $manifestPath"
}
$manifest = Get-Content -Raw $manifestPath | ConvertFrom-Json

$localCred = Join-Path $hub '.local\tfs-git-credentials.yaml'
if (-not (Test-Path $localCred)) { throw "Missing $localCred (PAT for TFS REST)." }
$raw = Get-Content -Raw $localCred
if ($raw -notmatch 'pat:\s*"(?<p>[^"]*)"') { throw 'pat not set in tfs-git-credentials.yaml' }
$pat = $Matches.p
if ([string]::IsNullOrWhiteSpace($pat)) { throw 'pat is empty' }

$base = 'https://tfs.ascensus.com/tfs/PSG/Portfolio'
$headers = @{ Authorization = 'Basic ' + [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes(":$pat")) }
$planDefineBase = 'https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define'

function Invoke-TfsJson {
  param([string]$Uri, [string]$Method = 'Get', [string]$Body = $null)
  $params = @{ Uri = $Uri; Headers = $headers; Method = $Method }
  if ($Body) {
    $params.ContentType = 'application/json'
    $params.Body = [System.Text.Encoding]::UTF8.GetBytes($Body)
  }
  Invoke-RestMethod @params
}

function Get-PlanByName([string]$Name) {
  $skip = 0
  do {
    $r = Invoke-TfsJson -Uri "$base/_apis/test/plans?api-version=5.0&`$top=200&`$skip=$skip"
    $hit = @($r.value | Where-Object { $_.name -eq $Name -or $_.name -replace '\s*-\s*',' — ' -eq $Name })
    if ($hit.Count) { return $hit[0] }
    $skip += $r.count
  } while ($r.value.Count -eq 200 -and $skip -lt 5000)
  $norm = $Name -replace '—','-'
  $skip = 0
  do {
    $r = Invoke-TfsJson -Uri "$base/_apis/test/plans?api-version=5.0&`$top=200&`$skip=$skip"
    $hit = @($r.value | Where-Object { $_.name -eq $norm })
    if ($hit.Count) { return $hit[0] }
    $skip += $r.count
  } while ($r.value.Count -eq 200 -and $skip -lt 5000)
  return $null
}

function Normalize-SuiteName([string]$Name) {
  if (-not $Name) { return '' }
  $t = $Name -replace '[\u2014\u2013\-]', ' '
  return ($t -replace '\s+', ' ').Trim().ToLowerInvariant()
}

function Get-PlanSuites([int]$PlanId, [int]$RootSuiteId) {
  $r = Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites?api-version=5.0"
  if (-not $r.value) { return @() }
  return @($r.value | Where-Object { [int]$_.id -ne $RootSuiteId })
}

function Find-SuiteByName($SuiteList, [string]$Name) {
  $want = Normalize-SuiteName $Name
  foreach ($s in $SuiteList) {
    if ((Normalize-SuiteName $s.name) -eq $want) { return $s }
  }
  return $null
}

function New-StaticSuite([int]$PlanId, [int]$ParentId, [string]$Name) {
  $body = (@{ name = $Name; suiteType = 'staticTestSuite'; inheritDefaultConfigurations = $true } | ConvertTo-Json -Compress)
  if ($WhatIf) { Write-Host "WHATIF suite: $Name"; return -1 }
  $r = Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites/$ParentId`?api-version=5.0" -Method Post -Body $body
  if ($r.value -and $r.value[0].id) { return [int]$r.value[0].id }
  return [int]$r.id
}

function Get-SuiteCaseIds([int]$PlanId, [int]$SuiteId) {
  $ids = New-Object System.Collections.Generic.HashSet[int]
  $skip = 0
  do {
    $r = Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites/$SuiteId/testcases?api-version=5.0&`$top=200&`$skip=$skip"
    foreach ($tc in @($r.value)) {
      $wi = $null
      if ($tc.PSObject.Properties['testCase']) { $wi = $tc.testCase }
      elseif ($tc.PSObject.Properties['workItem']) { $wi = $tc.workItem }
      if ($wi -and $wi.id) { [void]$ids.Add([int]$wi.id) }
      elseif ($tc.PSObject.Properties['id']) { [void]$ids.Add([int]$tc.id) }
    }
    if (-not $r.count) { break }
    $skip += $r.count
  } while ($r.value.Count -eq 200)
  return $ids
}

function Get-TestCaseTitlesInSuite([int]$PlanId, [int]$SuiteId) {
  $map = @{}
  $ids = New-Object System.Collections.Generic.List[int]
  $skip = 0
  do {
    $r = Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites/$SuiteId/testcases?api-version=5.0&`$top=200&`$skip=$skip"
    foreach ($row in @($r.value)) {
      $wi = $null
      if ($row.PSObject.Properties['workItem']) { $wi = $row.workItem }
      elseif ($row.PSObject.Properties['testCase']) { $wi = $row.testCase }
      if ($wi -and $wi.PSObject.Properties['name'] -and $wi.name) { $map[$wi.name] = [int]$wi.id; continue }
      if ($wi -and $wi.id) { $ids.Add([int]$wi.id) }
    }
    if (-not $r.count) { break }
    $skip += $r.count
  } while ($r.value.Count -eq 200)
  if ($ids.Count -gt 0) {
    $body = @{ ids = $ids; fields = @('System.Id', 'System.Title') } | ConvertTo-Json -Compress
    $batch = Invoke-TfsJson -Uri "$base/_apis/wit/workitemsbatch?api-version=6.0" -Method Post -Body $body
    foreach ($wi in @($batch.value)) {
      $t = $wi.fields.'System.Title'
      if ($t) { $map[$t] = [int]$wi.id }
    }
  }
  return $map
}

function Escape-TfsPlain([string]$Text) {
  if ([string]::IsNullOrWhiteSpace($Text)) { return '' }
  return ($Text -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;' -replace '"', '&quot;')
}

function Format-MarkdownRich([string]$Text) {
  if ([string]::IsNullOrWhiteSpace($Text)) { return ' ' }
  $t = $Text.Trim()
  $t = [regex]::Replace($t, '\[([^\]]+)\]\((https?://[^)]+)\)', {
      param($m)
      $u = Escape-TfsPlain $m.Groups[2].Value
      $l = Escape-TfsPlain $m.Groups[1].Value
      return ('<A href="{0}">{1}</A>' -f $u, $l)
    })
  $t = [regex]::Replace($t, '(https?://[^\s\)<"]+)', {
      param($m)
      $u = Escape-TfsPlain $m.Value
      return ('<A href="{0}">{0}</A>' -f $u)
    })
  $t = $t -replace '\*\*([^*]+)\*\*', '<B>$1</B>' -replace '\*\*', ''
  $t = $t -replace '`([^`]+)`', '$1'
  $parts = [regex]::Split($t, '(</?[AB][^>]*>)')
  $sb = New-Object System.Text.StringBuilder
  foreach ($p in $parts) {
    if ($p -match '^</?[AB]') { [void]$sb.Append($p) }
    elseif ($p) { [void]$sb.Append((Escape-TfsPlain $p)) }
  }
  $t = $sb.ToString() -replace '&lt;B&gt;', '<B>' -replace '&lt;/B&gt;', '</B>'
  $t = $t -replace "`r`n", '<BR/>' -replace "`n", '<BR/>'
  return $t
}

function Get-StepsFromExport([string]$Markdown) {
  $list = New-Object System.Collections.Generic.List[object]
  if ($Markdown -notmatch '(?s)## Steps\s*\r?\n(.*?)(?=\r?\n## |\z)') { return $list }
  $block = $Matches[1]
  $parts = [regex]::Split($block, '(?m)^\s*\d+\.\s*')
  foreach ($part in $parts) {
    if ([string]::IsNullOrWhiteSpace($part)) { continue }
    $action = ''
    $expected = ''
    if ($part -match '(?s)\*\*Action:\*\*\s*(.+?)(?=\*\*Expected:\*\*|$)') { $action = $Matches[1].Trim() }
    elseif ($part -match '(?s)^Action:\s*(.+?)(?=Expected:|$)') { $action = $Matches[1].Trim() }
    if ($part -match '(?s)\*\*Expected:\*\*\s*(.+?)$') { $expected = $Matches[1].Trim() }
    elseif ($part -match '(?s)Expected:\s*(.+?)$') { $expected = $Matches[1].Trim() }
    if (-not $action -and -not $expected) {
      $action = ($part -replace '\s+', ' ').Trim()
      $expected = 'As documented in case.'
    }
    $list.Add([pscustomobject]@{ Action = $action; Expected = $expected })
  }
  return $list
}

function Build-StepsXml($StepList) {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append('<steps id="0" last="' + $StepList.Count + '">')
  $i = 1
  foreach ($s in $StepList) {
    [void]$sb.Append('<step id="' + $i + '" type="ActionStep">')
    [void]$sb.Append('<parameterizedString isformatted="true">' + (Format-MarkdownRich $s.Action) + '</parameterizedString>')
    [void]$sb.Append('<parameterizedString isformatted="true">' + (Format-MarkdownRich $s.Expected) + '</parameterizedString>')
    [void]$sb.Append('<description/></step>')
    $i++
  }
  [void]$sb.Append('</steps>')
  return $sb.ToString()
}

function Get-TitleFromExport([string]$Markdown, [string]$FallbackId) {
  foreach ($line in ($Markdown -split "`n")) {
    if ($line -match '^#\s+(.+)$') { return $Matches[1].Trim() }
  }
  return $FallbackId
}

function Convert-MarkdownTableToHtml([string]$Block) {
  $lines = @($Block -split "`r?`n" | Where-Object { $_ -match '^\|' })
  if ($lines.Count -lt 1) { return (Format-MarkdownRich $Block) }
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append('<table border="1" cellpadding="4" cellspacing="0" style="border-collapse:collapse;font-size:12px;">')
  $rowNum = 0
  foreach ($line in $lines) {
    if ($line -match '^\|\s*[-:| ]+\|') { continue }
    $cells = @($line.Trim().Trim('|') -split '\s*\|\s*' | ForEach-Object { $_.Trim() })
    $tag = if ($rowNum -eq 0) { 'th' } else { 'td' }
    [void]$sb.Append('<tr>')
    foreach ($c in $cells) {
      if ($c -match '_shared|knowledge/|products/|\.md`') { continue }
      [void]$sb.Append('<' + $tag + '>' + (Format-MarkdownRich $c) + '</' + $tag + '>')
    }
    [void]$sb.Append('</tr>')
    $rowNum++
  }
  [void]$sb.Append('</table>')
  return $sb.ToString()
}

function Convert-BlockToHtml([string]$Body) {
  if ([string]::IsNullOrWhiteSpace($Body)) { return '' }
  if ($Body -match '(?m)^\|') { return (Convert-MarkdownTableToHtml $Body) }
  if ($Body -match '^\s*```') {
    $code = ($Body -replace '^\s*```\w*\s*', '' -replace '```\s*$', '').Trim()
    return '<pre style="font-size:11px;">' + (Escape-TfsPlain $code) + '</pre>'
  }
  return (Format-MarkdownRich $Body)
}

function Get-DescriptionFromExport([string]$Markdown) {
  $html = New-Object System.Text.StringBuilder
  if ($Markdown -match '(?s)^#\s+[^\r\n]+\r?\n(\| Field \| Value \|.*?)(?=\r?\n## |\r?\n##|\z)') {
    [void]$html.Append('<p><B>Case summary</B></p>')
    [void]$html.Append((Convert-MarkdownTableToHtml $Matches[1].Trim()))
  }
  $skip = 'Reference|After run|Related advisor'
  foreach ($m in [regex]::Matches($Markdown, '(?m)^## (.+?)\s*$')) {
    $name = $m.Groups[1].Value.Trim()
    if ($name -match $skip) { continue }
    $start = $m.Index + $m.Length
    $end = $Markdown.Length
    foreach ($m2 in [regex]::Matches($Markdown, '(?m)^## ')) {
      if ($m2.Index -gt $start) { $end = $m2.Index; break }
    }
    $body = $Markdown.Substring($start, $end - $start).Trim()
    if (-not $body) { continue }
    [void]$html.Append('<p><B>' + (Escape-TfsPlain $name) + '</B></p>')
    [void]$html.Append((Convert-BlockToHtml $body))
  }
  $out = $html.ToString()
  if ([string]::IsNullOrWhiteSpace($out)) { return '<p>See numbered steps.</p>' }
  return $out
}

function Get-PrimaryUrlFromMarkdown([string]$Markdown) {
  if ($Markdown -match '\(https?://[^)]+\)') { return $Matches[0].Trim('()') }
  if ($Markdown -match 'https?://retsupport[^\s`|]+') { return $Matches[0] }
  if ($Markdown -match 'https?://internal-api-qa[^\s`|]+') { return $Matches[0] }
  return $null
}

$script:CaseScreenMap = @{
  'RAV-IST-C23-01-fund-lineup-models'  = @('ist\ist-cc23-landing-reference.png', 'ist\ist-fund-lineup-reference.png')
  'RAV-IST-C23-02-target-date-default' = @('ist\ist-cc23-landing-reference.png')
  'RAV-IST-FAV-01-favorites-edits'     = @('ist\ist-favorites-reference.png')
  'RAV-IST-REV-01-review-download'     = @('ist\ist-review-reference.png', 'ist\ist-review-no-models-reference.png')
  'RAV-IST-LINK-01-swagger-cc23-custom' = @('ist\ist-cc23-landing-reference.png')
  'RAV-G22-EMAIL-01-ik-startup'        = @('g2\g22-fund-lineup-reference.png')
}

function Add-WorkItemAttachments([int]$WorkItemId, [string[]]$RelativePaths, [string]$HubRoot) {
  $refs = New-Object System.Collections.Generic.List[string]
  $screenRoot = Join-Path $HubRoot 'test\manual\team-ravens-unqork\_shared\reference-screens'
  foreach ($rel in $RelativePaths) {
    $path = Join-Path $screenRoot $rel
    if (-not (Test-Path $path)) { continue }
    $fileName = [IO.Path]::GetFileName($path)
    if ($WhatIf) { Write-Host "WHATIF attach $fileName to WI $WorkItemId"; continue }
    $bytes = [IO.File]::ReadAllBytes($path)
    $upload = Invoke-RestMethod -Uri ("$base/_apis/wit/attachments?fileName={0}&uploadType=Simple&api-version=6.0" -f [uri]::EscapeDataString($fileName)) -Headers $headers -Method Post -ContentType 'application/octet-stream' -Body $bytes
    # Embed uploaded file in Description HTML (works in TFS without relation patch).
    [void]$refs.Add('<div><B>' + (Escape-TfsPlain $fileName) + '</B><br/><img src="' + $upload.url + '" alt="' + (Escape-TfsPlain $fileName) + '"/></div>')
  }
  return $refs -join ''
}

function Rename-StaticSuite([int]$PlanId, [int]$SuiteId, [string]$NewName) {
  if ($WhatIf) { Write-Host "WHATIF rename suite $SuiteId -> $NewName"; return }
  $body = (@{ name = $NewName } | ConvertTo-Json -Compress)
  Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites/$SuiteId`?api-version=5.0" -Method Patch -Body $body | Out-Null
}

function Update-TestCaseWorkItem([int]$Id, [string]$StepsXml, [string]$DescriptionHtml) {
  $patch = @(
    @{ op = 'replace'; path = '/fields/System.Description'; value = $DescriptionHtml }
    @{ op = 'replace'; path = '/fields/Microsoft.VSTS.TCM.Steps'; value = $StepsXml }
  )
  $json = $patch | ConvertTo-Json -Depth 5 -Compress
  if ($WhatIf) { Write-Host "WHATIF update WI $Id"; return }
  try {
    Invoke-RestMethod -Uri "$base/_apis/wit/workitems/$Id`?api-version=6.0" -Headers $headers -Method Patch -ContentType 'application/json-patch+json' -Body ([Text.Encoding]::UTF8.GetBytes($json)) | Out-Null
  } catch {
    $patchAdd = @(
      @{ op = 'add'; path = '/fields/System.Description'; value = $DescriptionHtml }
      @{ op = 'add'; path = '/fields/Microsoft.VSTS.TCM.Steps'; value = $StepsXml }
    )
    $json2 = $patchAdd | ConvertTo-Json -Depth 5 -Compress
    Invoke-RestMethod -Uri "$base/_apis/wit/workitems/$Id`?api-version=6.0" -Headers $headers -Method Patch -ContentType 'application/json-patch+json' -Body ([Text.Encoding]::UTF8.GetBytes($json2)) | Out-Null
  }
}

function New-TestCaseWorkItem([string]$Title, [string]$StepsXml, [string]$DescriptionHtml) {
  $patch = @(
    @{ op = 'add'; path = '/fields/System.Title'; value = $Title }
    @{ op = 'add'; path = '/fields/System.AreaPath'; value = $AreaPath }
    @{ op = 'add'; path = '/fields/System.IterationPath'; value = $IterationPath }
    @{ op = 'add'; path = '/fields/System.Description'; value = $DescriptionHtml }
    @{ op = 'add'; path = '/fields/Microsoft.VSTS.TCM.Steps'; value = $StepsXml }
  )
  $json = $patch | ConvertTo-Json -Depth 5 -Compress
  if ($WhatIf) { Write-Host "WHATIF case: $Title"; return -1 }
  $wi = Invoke-RestMethod -Uri "$base/_apis/wit/workitems/`$Test%20Case?api-version=6.0" -Headers $headers -Method Post -ContentType 'application/json-patch+json' -Body ([Text.Encoding]::UTF8.GetBytes($json))
  return [int]$wi.id
}

function Add-CaseToSuite([int]$PlanId, [int]$SuiteId, [int]$WorkItemId) {
  if ($WhatIf) { return }
  $body = "[$WorkItemId]"
  Invoke-TfsJson -Uri "$base/_apis/test/Plans/$PlanId/suites/$SuiteId/testcases/$WorkItemId`?api-version=5.0" -Method Post -Body $body | Out-Null
}

# --- main ---
$planName = $manifest.planName
Write-Host "Plan: $planName"

$plan = Get-PlanByName $planName
if (-not $plan) {
  $body = (@{
      name      = $planName
      area      = @{ name = $AreaPath }
      iteration = $IterationPath
    } | ConvertTo-Json -Compress)
  if ($WhatIf) {
    Write-Host 'WHATIF create plan'
    exit 0
  }
  $plan = Invoke-TfsJson -Uri "$base/_apis/test/plans?api-version=5.0" -Method Post -Body $body
}
$planId = [int]$plan.id
$rootSuiteId = [int]$plan.rootSuite.id
Write-Host "Using planId=$planId rootSuite=$rootSuiteId"

if ($RenameSuites) {
  $legacyToNew = @{
    '01 doe g1 landing and fees'                = 'DOE Group 1 — Landing and fees'
    '01 doe g1 advisor flow shared'             = 'DOE Group 1 — Advisor flow'
    '01 doe g1 advisor flow (shared)'           = 'DOE Group 1 — Advisor flow'
    '01 doe g1 sponsor flow shared'             = 'DOE Group 1 — Sponsor flow'
    '01 doe g1 sponsor flow (shared)'           = 'DOE Group 1 — Sponsor flow'
    '01 doe g1 dashboard shared'                 = 'DOE Group 1 — Dashboard'
    '01 doe g1 dashboard (shared)'               = 'DOE Group 1 — Dashboard'
    '02 doe group 2'                             = 'DOE Group 2'
    '03 doe g2.2 welcome email smokes'          = 'DOE Group 2.2 — Welcome email smokes'
    '03 doe g2.2 sales portal combinations'     = 'DOE Group 2.2 — Sales Portal combinations'
    '04 ist create investment link'             = 'IST — Create investment link'
    '04 ist advisor app'                         = 'IST advisor app'
  }
  foreach ($s in (Get-PlanSuites $planId $rootSuiteId)) {
    $key = Normalize-SuiteName $s.name
  $newName = $null
    if ($legacyToNew.ContainsKey($key)) { $newName = $legacyToNew[$key] }
    if ($newName -and $s.name -ne $newName) {
      Write-Host "Renaming suite $($s.id) '$($s.name)' -> '$newName'"
      Rename-StaticSuite $planId ([int]$s.id) $newName
    }
  }
}

$suiteOrder = [ordered]@{}
foreach ($c in $manifest.cases) {
  if (-not $suiteOrder.Contains($c.suite)) { $suiteOrder[$c.suite] = $true }
}
$suiteIds = @{}
$planSuites = Get-PlanSuites $planId $rootSuiteId
foreach ($suiteName in $suiteOrder.Keys) {
  $existing = Find-SuiteByName $planSuites $suiteName
  if ($existing) {
    $suiteIds[$suiteName] = [int]$existing.id
    Write-Host "Suite exists: $suiteName -> $($suiteIds[$suiteName])"
  } else {
    $sid = New-StaticSuite $planId $rootSuiteId $suiteName
    $suiteIds[$suiteName] = $sid
    Write-Host "Suite created: $suiteName -> $sid"
    $planSuites = Get-PlanSuites $planId $rootSuiteId
  }
}

$recordPath = Join-Path $hub 'test\manual\team-ravens-unqork\_tfs-export\tfs-plan-record.json'
$knownIds = @{}
if (Test-Path $recordPath) {
  $prev = Get-Content -Raw $recordPath | ConvertFrom-Json
  foreach ($row in @($prev.cases)) {
    if ($row.id -and $row.workItemId) { $knownIds[$row.id] = [int]$row.workItemId }
  }
}

$exportRoot = Join-Path $hub 'test'
$results = New-Object System.Collections.Generic.List[object]

foreach ($c in $manifest.cases) {
  $suiteId = $suiteIds[$c.suite]
  $exportPath = Join-Path $exportRoot ($c.tfsExport -replace '/', '\')
  if (-not (Test-Path $exportPath)) { throw "Missing export: $exportPath" }
  $md = [IO.File]::ReadAllText($exportPath)
  $title = Get-TitleFromExport $md $c.id
  $ravToken = $c.id
  $steps = Get-StepsFromExport $md
  if ($steps.Count -eq 0) {
    $steps.Add([pscustomobject]@{ Action = 'Execute case per markdown export.'; Expected = 'Pass criteria met.' })
  }
  $primaryUrl = Get-PrimaryUrlFromMarkdown $md
  if ($primaryUrl -and $steps.Count -gt 0 -and $steps[0].Action -notmatch 'https?://') {
    $steps[0].Action = ('Open: ' + $primaryUrl + '<BR/>' + $steps[0].Action)
  }
  $xml = Build-StepsXml $steps
  $desc = Get-DescriptionFromExport $md
  $wiId = $null
  if ($knownIds.ContainsKey($ravToken)) { $wiId = $knownIds[$ravToken] }
  if (-not $wiId) {
    $existingTitles = Get-TestCaseTitlesInSuite $planId $suiteId
    foreach ($k in $existingTitles.Keys) {
      if ($k -eq $title -or $k -like "$ravToken*") { $wiId = $existingTitles[$k]; break }
    }
  }

  if ($wiId -and $Update) {
    if ($AttachScreens -and $script:CaseScreenMap.ContainsKey($ravToken)) {
      try {
        $imgHtml = Add-WorkItemAttachments $wiId $script:CaseScreenMap[$ravToken] $hub
        if ($imgHtml) { $desc = '<p><B>Reference screenshots (QA)</B></p>' + $imgHtml + $desc }
      } catch { Write-Warning "Attach failed for $($c.id): $($_.Exception.Message)" }
    }
    Update-TestCaseWorkItem $wiId $xml $desc
    Write-Host "Updated $($c.id) -> WI $wiId"
    $results.Add([pscustomobject]@{ id = $c.id; suite = $c.suite; workItemId = $wiId; status = 'updated' })
    Start-Sleep -Milliseconds 120
    continue
  }
  if ($wiId) {
    Write-Host "Skip $($c.id) (WI $wiId; use -Update to refresh)"
    $results.Add([pscustomobject]@{ id = $c.id; suite = $c.suite; workItemId = $wiId; status = 'skipped' })
    continue
  }

  if ($AttachScreens -and $script:CaseScreenMap.ContainsKey($ravToken)) {
    $wiId = New-TestCaseWorkItem $title $xml $desc
    $imgHtml = Add-WorkItemAttachments $wiId $script:CaseScreenMap[$ravToken] $hub
    if ($imgHtml) {
      Update-TestCaseWorkItem $wiId $xml (('<p><B>Reference screenshots (QA)</B></p>' + $imgHtml + $desc))
    }
  } else {
    $wiId = New-TestCaseWorkItem $title $xml $desc
  }
  Add-CaseToSuite $planId $suiteId $wiId
  Write-Host "Filed $($c.id) -> WI $wiId"
  $results.Add([pscustomobject]@{ id = $c.id; suite = $c.suite; workItemId = $wiId; status = 'created' })
  Start-Sleep -Milliseconds 150
}

$record = @{
  updated      = (Get-Date -Format 'yyyy-MM-ddTHH:mm:ss')
  planId       = $planId
  planName     = $plan.name
  rootSuiteId  = $rootSuiteId
  areaPath     = $AreaPath
  planUrl      = ('{0}?planId={1}&suiteId={2}' -f $planDefineBase, $planId, $rootSuiteId)
  executeUrl   = "https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/execute?planId=$planId&suiteId=$rootSuiteId"
  suites       = $suiteIds
  cases        = $results
}
if (-not $WhatIf) {
  $record | ConvertTo-Json -Depth 6 | Set-Content $recordPath -Encoding utf8
  Write-Host "Wrote $recordPath"
}
Write-Host "Done. Plan: $($record.planUrl)"