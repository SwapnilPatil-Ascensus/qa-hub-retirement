# Story 887568 UDLC error log alerts. Local only. No TFS write.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }
function In($t) { V $t 'info' }
function L($text, $url) { @{ t = (Link $text $url); raw = $true } }
function Tid([int]$id) { L "$id" "$tfs/$id" }

$hdr = (H3 'What this is') +
  (Para 'Sprint <b>113</b> — <b>UDLC Error Log alerts</b> on <code>GetOnboarding</code> / <code>SaveOnboarding</code> for <b>G1, G2, G2.2</b>. Failures (4xx/5xx) notify <b>DigitalOnboarding@ascensus.com</b>. TFS read-only.') +
  (Tbl @('Field', 'Value') @(
    @('Story', (Tid 887568)),
    @('QA task', (Tid 899962)),
    @('Dev testing', (Tid 897109)),
    @('Swagger (QA)', (L 'Onboarding API' 'https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html')),
    @('Verdict', (Nr 'Not run — docs ready')),
    @('Author', 'Swapnil Patil · 2026-12-24')
  ) '22%,78%') +
  (Callout 'warn' '<b>Stop for Unqork sign-in.</b> Walk A–C in <code>QA-MANUAL-STEPS.md</code>. DocuSign <code>.msg</code> on 897109 is <b>format reference only</b> (out of scope).')

$plan = @{
  Id = 'plan'
  Title = 'Test plan'
  Sections = @(
    @{ Id = 'scope'; Title = 'In / out of scope'; Html = (
      (Tbl @('In scope', 'Out of scope') @(
        @('Get + Save for G1, G2, G2.2', 'DocuSign API alerts'),
        @('UDLC dashboard + email', 'OTP, PAS, other endpoints'),
        @('Configuration matrix', 'IST alerts (task 900477)')
      ) '50%,50%')
    ) }
    @{ Id = 'matrix'; Title = 'Configuration matrix (QA)' ; Html = (
      (Para (Link 'Full matrix' 'CONFIGURATION-MATRIX.md')) +
      (Tbl @('#', 'Group', 'Operation', 'QA alert name (example)') @(
        @('1', 'G1', 'GetOnboarding', (In 'retsupport-qax - … - Group 1 - GetOnboarding - 4xx/5xx')),
        @('2', 'G1', 'SaveOnboarding', (In 'retsupport-qax - … - Group 1 - SaveOnboarding - 4xx/5xx')),
        @('3', 'G2', 'GetOnboarding', (In 'retsupport-qax - … - Group 2 - GetOnboarding - 4xx/5xx')),
        @('4', 'G2', 'SaveOnboarding', (In 'retsupport-qax - … - Group 2 - SaveOnboarding - 4xx/5xx')),
        @('5', 'G2.2', 'GetOnboarding', (In 'retsupport-qax - … - Group 2.2 - GetOnboarding - 4xx/5xx')),
        @('6', 'G2.2', 'SaveOnboarding', (In 'retsupport-qax - … - Group 2.2 - SaveOnboarding - 4xx/5xx'))
      ) '6%,12%,18%,64%')
    ) }
  )
}

$how = @{
  Id = 'how'
  Title = 'How we tested'
  Sections = @(
    @{ Id = 'walk-a'; Title = 'Walk A — Dashboard inventory'; Html = (
      (Numbered @(
        'Sign in to Unqork QA and open UDLC Alerts Dashboard.',
        'Confirm six alert names (G1/G2/G2.2 × Get/Save) with recipient DigitalOnboarding@ascensus.com.',
        'Screenshot rows → <code>evidence/walk-a/</code>.'
      )) + (Para (Nr 'Pending Swapnil walk — see run-log.md'))
    ) }
    @{ Id = 'walk-b'; Title = 'Walk B — Trigger 4xx/5xx'; Html = (
      (Numbered @(
        'Induce 404 on GetOnboarding (Swagger invalid GUID or dev recipe).',
        'Confirm Alert status + Last Triggered on dashboard.',
        'Optional: SaveOnboarding invalid payload; repeat for G2/G2.2 if required.'
      )) + (Para (Nr 'Pending'))
    ) }
    @{ Id = 'walk-c'; Title = 'Walk C — Email'; Html = (
      (Numbered @(
        'Check DigitalOnboarding@ascensus.com for Triggered mail (Recovered after fix).',
        'Compare structure to dev reference <code>evidence/dev-testing-reference/*.msg</code> (DocuSign subjects are examples only).'
      )) + (Para (Link 'Dev notes' 'DEV-TESTING-NOTES.md'))
    ) }
  )
}

$cases = @{
  Id = 'cases'
  Title = 'Test cases'
  Sections = @(
    @{ Id = 'tc'; Title = 'Summary'; Html = (
      (Tbl @('ID', 'Case', 'Result') @(
        @('TC-887568-001', 'G1 Get configured', (Nr 'NR')),
        @('TC-887568-005', 'Get 4xx → Alert', (Nr 'NR')),
        @('TC-887568-007', 'Triggered email', (Nr 'NR')),
        @('TC-887568-010', 'DocuSign out of scope', (In 'N/A'))
      ) '24%,46%,30%') +
      (Para (Link 'All cases' 'test-cases.md'))
    ) }
  )
}

$trace = @{
  Id = 'tfs'
  Title = 'TFS traceability'
  Sections = @(
    @{ Id = 'children'; Title = '887568 children (sample)'; Html = (
      (Tbl @('ID', 'Title', 'State') @(
        @((Tid 897106), 'UDLC analysis', (Pf 'Done')),
        @((Tid 897109), 'Dev testing', (Pf 'Done')),
        @((Tid 897110), 'QA updation', (Pf 'Done')),
        @((Tid 899962), 'QA Testing', (Ob 'In Progress')),
        @((Tid 897111), 'Prod Updation', (Nr 'To Do'))
      ) '12%,56%,32%')
    ) }
  )
}

$model = @{
  Title = '887568 — UDLC Onboarding API error log alerts'
  Subtitle = 'G1 / G2 / G2.2 · Get + Save · Sprint 113 · 2026-12-24'
  DocxHeader = '887568 UDLC Error Log QA'
  DocxHeaderRight = 'QA — Non-PROD'
  Badges = @(
    @{ t = 'NR'; c = 'warn' }
    @{ t = 'Docs ready'; c = 'info' }
    @{ t = 'Walk A–C'; c = 'warn' }
  )
  Header = $hdr
  Tabs = @($plan, $how, $cases, $trace)
  Footer = '<p style="font-size:9pt">Re-run <code>build-report.ps1</code> after evidence screenshots.</p>'
}

$a = @{ Model = $model; Dir = $story; Name = '887568-UDLC-Error-Log-QA-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

$homeGen = 'C:\Development\workspace\qa-hub\templates\Build-StoriesHome.ps1'
if (Test-Path $homeGen) { & powershell -NoProfile -ExecutionPolicy Bypass -File $homeGen | Out-Null }