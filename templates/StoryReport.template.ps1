# Starter for a story report. Copy to <story folder>\build-report.ps1 and edit. See templates/REPORT-STANDARD.md.
# Local only. No application, no TFS.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story

# Resolve QaReport.ps1 cleanly whether inside qa-hub (products/<prod>/releases/...) or standalone repo
$probe = $story
$qaReportLib = $null
for ($i = 0; $i -lt 8; $i++) {
  foreach ($cand in @('templates\QaReport.ps1', 'tools\QaReport.ps1', 'scripts\QaReport.ps1')) {
    $full = Join-Path $probe $cand
    if (Test-Path $full) { $qaReportLib = $full; break }
  }
  if ($qaReportLib) { break }
  $probe = Split-Path -Parent $probe
  if (-not $probe) { break }
}
if (-not $qaReportLib) { throw "Could not find QaReport.ps1 in parent folders." }
. $qaReportLib

function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Fa($t) { V $t 'fail' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }

# ---- story header (common to all tabs) ----
$hdr  = Tbl $null @(
  @((V 'Story' 'info'), '<ID> - <title>'),
  @((V 'Tasks' 'info'), '<dev task>, <QA task>, <deployment tasks>'),
  @((V 'Scope' 'info'), '<what changes>. Acceptance: <criteria>.')
) '14%,86%'
$hdr += H3 'What I need to do'
$hdr += Numbered @('**<verdict in one line>.**', '<next action>', '<next action>')
$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Tab', 'Plan IDs', 'Template', 'Merge', 'Signatures', 'Delivery', 'Overall') @(
  @('**<tab 1>**', '[[copy:<plan ids>]]', (Pf 'PASS'), (Fa 'FAIL'), (Pf 'PASS'), (Pf 'PASS'), (Fa 'FAIL'))
) '16%,16%,12%,22%,12%,12%,10%'

# ---- one tab per form / product / app ----
function MakeSections($runs) {
  @(
    @{ Id = 's1';  Title = '1 Traceability';              Html = (Para 'Plan IDs, onboarding IDs, document IDs.') },
    @{ Id = 's2';  Title = '2 Execution verdict';         Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(, @('<check>', '<expected>', '<actual>', (Pf 'PASS')))) },
    @{ Id = 's3';  Title = '3 Template difference';       Html = '' },
    @{ Id = 's4';  Title = '4 Output channels';           Html = '' },
    @{ Id = 's5';  Title = '5 Compare images';            Html = (Fig 'evidence/compare/<image>.png' '<caption under the image>' 700) },
    @{ Id = 's6';  Title = '6 Scope and what to verify';  Html = '' },
    @{ Id = 's7';  Title = '7 Test cases';                Html = '' },
    @{ Id = 's8';  Title = '8 Manual steps';              Html = '' },
    @{ Id = 's9';  Title = '9 Copy-paste data';           Html = '' },
    @{ Id = 's10'; Title = '10 PDF files';                Html = '' },
    @{ Id = 's11'; Title = '11 QA gallery';               Html = '' },
    @{ Id = 's12'; Title = '12 Links';                    Html = '' }
  )
}

# How we tested — required after any real QA walk (picture-first, walk-ordered).
# See templates/REPORT-STANDARD.md §10 and story 902002 tab "How we tested".
$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{ Id = 'setup'; Title = 'Setup'; Html = (Bullets @('Environment: **QA only**.', 'Submit not clicked.', 'No portal tokens stored.')) }
    @{ Id = 'walk-a'; Title = 'Walk A — <scenario>'; Html = (Tbl @('Field','Value') @(, @('Investment', '<id>'))) + (Numbered @('<step>', '<step>')) + (Fig 'evidence/<a1>.png' '<caption for Walk A>' 640) }
    @{ Id = 'walk-b'; Title = 'Walk B — <scenario>'; Html = (Numbered @('<step>')) + (Fig 'evidence/<b1>.png' '<caption for Walk B>' 640) }
    # Add Walk C… the same way: steps, then screenshots for that walk only.
  )
}

# ROLL TO PRO tab — required when Swapnil says the story is ready for production checkout.
# Tab title must be exactly "ROLL TO PRO". Checklist checkboxes persist in the browser (localStorage).
# See templates/REPORT-STANDARD.md §11 and story 902002 for a full IST example.
$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{ Id = 'pro-guard'; Title = 'Before you start (PRO — Swapnil only)'; Html = (Callout 'warn' '**ROLL TO PRO — manual.** Agent never opens PRO hosts. One IST/DOE tab. No portal tokens in files.') }
    @{ Id = 'pro-create'; Title = 'Create the PRO link / plan'; Html = (Para 'Fill product-specific create criteria here (IST command center / Partner Dashboard, DOE plan path, etc.).') }
    @{ Id = 'pro-matrix'; Title = 'Expected behaviour'; Html = (Tbl @('Case','What you do','Expected','QA','PRO') @(, @('<case>', '<steps>', '<expect>', (Pf 'PASS'), (Nr 'Not run')))) }
    @{ Id = 'pro-steps'; Title = 'Exact PRO steps'; Html = (Numbered @('<step>', '<step>')) }
    @{ Id = 'pro-checklist'; Title = 'PRO sign-off checklist'; Html = (RollToProChecklist '<storyId>' @(
      @{ Id = 'c1'; Label = '<Case 1 Pass in PRO>' }
      @{ Id = 'c2'; Label = '<Case 2 Pass in PRO>' }
      @{ Id = 'close'; Label = 'PO / stakeholder OK → close QA tasks' }
    )) }
  )
}

$model = @{
  Title           = 'Story <id> - <title>'
  DocxHeader      = 'Story <id> - <title>'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Subtitle        = '<QA task> | Sprint <n> | <product> | QA only | Run <date>'
  Badges          = @(@{ t = '<result>'; c = 'fail' })   # c = pass | fail | obs | info | nr
  Header          = $hdr
  # After a QA walk: include $howWeTested. When ready for ROLL TO PRO: also include $rollToPro.
  # Tabs = @(@{ Id='T1'; … }, $howWeTested, $rollToPro)
  Tabs            = @(@{ Id = 'T1'; Title = '<Tab 1>'; Sections = (MakeSections @()) })
  Footer          = ''
}
$a = @{ Model = $model; Dir = $story; Name = 'STORYID-slug-QA-Report' }   # rename, no angle brackets
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

# Refresh root Stories Homepage if Build-StoriesHome.ps1 exists above this folder
$p = $story
for ($i = 0; $i -lt 8; $i++) {
  $homeGen = Join-Path $p 'templates\Build-StoriesHome.ps1'
  if (-not (Test-Path $homeGen)) { $homeGen = Join-Path $p 'Build-StoriesHome.ps1' }
  if (Test-Path $homeGen) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $homeGen | Out-Null
    break
  }
  $p = Split-Path -Parent $p
  if (-not $p) { break }
}
