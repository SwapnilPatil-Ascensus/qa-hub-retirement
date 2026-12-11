# Story 901461 Dual Document Issue. Local report only. No TFS write.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story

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
if (-not $qaReportLib) { throw 'Could not find QaReport.ps1 in parent folders.' }
. $qaReportLib

function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Fa($t) { V $t 'fail' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }

$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'

$hdr  = Tbl $null @(
  @((V 'Story' 'info'), '901461 - Dual Document Issue. Group 2 and Group 2.2 group 401(k).'),
  @((V 'Tasks' 'info'), '901659 Development Done (Erik Youdal). 904502 Add Task to Promotion List To Do (Erik Youdal). 904503 Promote to QA Done (Aashay Bhargava). 904934 Promotion to QA Update Done (Aashay Bhargava). 904935 QA Review In Progress (Swapnil Patil).'),
  @((V 'Scope' 'info'), 'After 10/1, Safe Harbor Yes and recordkeeping date 10/2-12/31 should set dualDocument Yes. Defect: planEffectiveDateNew was 1/1/2027 instead of 1/1/2026, which produced a Traditional 401(k) document dated 2027. Ian 2026-12-07: within 35 days of plan year end, Basic Match and Enhanced Match 4%/5%/6% must use the first day of the next plan year, with the 35-day sentence.')
) '14%,86%'
$hdr += H3 'What I need to do'
$hdr += Numbered @(
  '**FAIL on QA for 904935.** Safe Harbor Yes works. Safe Harbor No is blank, or stays stuck to 01/01/2027 after Safe Harbor Yes in the same session.',
  'Held from ROLL TO PRO on 2026-12-10. Erik Youdal is working on the fix. Use 901461-retest-after-fix.html after the fix is in QA.',
  'Group 2.2 still needs Unqork sign-in before that path can be walked in QA.',
  'Paste 904935-tfs-comment.html when ready. Do not post from this workspace.'
)
$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Tab', 'Plan IDs', 'Screen', 'Date rule', 'dualDocument', 'Effective date', 'Overall') @(
  @('**G2 BAML Group**', '[[copy:562224,562228,562229]]', (Ob 'OBS'), (Ob 'OBS'), (Fa 'FAIL'), (Pf 'PASS'), (Fa 'FAIL')),
  @('**G2.2 Group**', 'Not run', (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '16%,18%,12%,14%,14%,14%,12%'
$hdr += Callout 'warn' 'QA result is FAIL because Safe Harbor No cannot select a recordkeeping date, and the Match path does not show the error message requested by 904935. The original planEffectiveDateNew defect passed on the NonElective path: First day of the plan year set 2026-01-01.'

$g2 = @{
  Id = 'g2'
  Title = 'G2 BAML Group'
  Sections = @(
    @{ Id = 'ids'; Title = 'Plan IDs'; Html = (Para 'Plans [[copy:562224,562228,562229]]. Onboardings [[copy:775c0d60-8e92-46cd-9267-c81afa35b7c7,3e3a3ee9-68f7-4613-bd45-7c8be3d9e3cf,d7ed4647-40bc-41cf-9f07-11c9e1a3e488]]. Submissions [[copy:6b1ab9cd0c394d744324e05b,6b1abd550c394d744324e7d0,6b1ac0320422a96352e7f589]].') }
    @{ Id = 's1'; Title = '1 Traceability'; Html = (Tbl @('Run', 'Plan', 'Onboarding', 'Business', 'State', 'Result') @(
      @('Walk A Match', '562224', '775c0d60-8e92-46cd-9267-c81afa35b7c7', 'QA SWP 1210 DualDoc Match', 'Not final', (Ob 'OBS')),
      @('Walk B NonElective', '562228', '3e3a3ee9-68f7-4613-bd45-7c8be3d9e3cf', 'QA SWP 1210 DualDoc NE', 'Not final', (Pf 'PASS')),
      @('Walk C Safe Harbor No', '562229', 'd7ed4647-40bc-41cf-9f07-11c9e1a3e488', 'QA SWP 1210 DualDoc NoSH', 'Not final', (Fa 'FAIL'))
    )) }
    @{ Id = 's2a'; Title = '2 Execution verdict — plan 562224'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Shown for Basic Match inside 35 days', 'Shown', (Pf 'PASS')),
      @('Default date', 'January 1, 2027', 'January 1, 2027', (Pf 'PASS')),
      @('Date before 1/1/2027', 'Error message and blocked', 'Blocked. No visible error.', (Ob 'OBS')),
      @('dualDocument on 1/1/2027', 'No', 'No', (Pf 'PASS')),
      @('planEffectiveDateNew', '2027-01-01 when recordkeeping date is selected', '2027-01-01', (Pf 'PASS'))
    )) }
    @{ Id = 's2b'; Title = '2 Execution verdict — plan 562228'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Absent', 'Absent', (Pf 'PASS')),
      @('Default date', '7 days from today, December 17, 2026', 'December 17, 2026', (Pf 'PASS')),
      @('Date before 1/1/2027', 'dualDocument Yes', 'Yes', (Pf 'PASS')),
      @('First day of the plan year', 'planEffectiveDateNew 1/1/2026', '2026-01-01', (Pf 'PASS')),
      @('Recordkeeping effective date', 'planEffectiveDateNew equals the selected date', '2026-12-17', (Pf 'PASS'))
    )) }
    @{ Id = 's2c'; Title = '2 Execution verdict — plan 562229'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('Recordkeeping screen', 'Same as NonElective, no 35-day sentence', 'Heading only. No date choices.', (Fa 'FAIL')),
      @('Default date', 'December 17, 2026', 'No date choices', (Fa 'FAIL')),
      @('dualDocument after date', 'No', 'Not set. Date cannot be selected.', (Fa 'FAIL')),
      @('Save with no date', 'Stay on screen', 'Stayed. Business-information warning shown.', (Fa 'FAIL'))
    )) }
    @{ Id = 's6'; Title = '6 Scope and what to verify'; Html = (Para 'Group plans only. Confirm the 35-day Match rule, the NonElective dual-document flag, Safe Harbor No dualDocument No, and planEffectiveDateNew 1/1/2026 on the dual-document path.') }
    @{ Id = 's7'; Title = '7 Test cases'; Html = (Tbl @('Case', 'Scenario', 'Expected', '562224', '562228', '562229') @(
      @('TC-901461-001', 'Match screen', '35-day sentence and 1/1/2027', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-002', 'Match date before 2027', 'Error', (Ob 'OBS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-003', 'Match valid date', 'dualDocument No', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-004', 'NonElective screen', 'No 35-day sentence, date +7 days', (Nr 'N/A'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-005', 'NonElective before 2027', 'dualDocument Yes', (Nr 'N/A'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-006', 'Safe Harbor No', 'Same screen as NonElective, dualDocument No', (Nr 'N/A'), (Nr 'N/A'), (Fa 'FAIL')),
      @('TC-901461-011', 'Original defect', 'planEffectiveDateNew 1/1/2026', (Nr 'N/A'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-007', 'Enhanced Match 4%', 'Same as Basic Match', (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN')),
      @('TC-901461-008', 'Enhanced Match 5%', 'Same as Basic Match', (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN')),
      @('TC-901461-009', 'Enhanced Match 6%', 'Same as Basic Match', (Nr 'NOT RUN'), (Nr 'NOT RUN'), (Nr 'NOT RUN'))
    )) }
    @{ Id = 's8'; Title = '8 Manual steps'; Html = (Para 'See MANUAL-STEPS-PROD-READY.md. Complete eligibility before Effective Date. Stop before Review Submit.') }
    @{ Id = 's9'; Title = '9 Copy-paste data'; Html = (Tbl @('Field', 'Value') @(
      @('Tax year end', '12/31'),
      @('Eligibility', 'Age 21, service 3 months, entry Immediate, current employees Yes'),
      @('Auto-enrollment', 'No'),
      @('Address pattern', '120 / 121 / 122 Dual Doc Way, Harrisburg PA 17110'),
      @('New run', 'New business name, new EIN, new address')
    )) }
    @{ Id = 's12'; Title = '12 Links'; Html = (Bullets @(
      "Story: $tfs/901461",
      "QA task: $tfs/904935",
      'QA start: https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group',
      'Paste comment: 904935-tfs-comment.html'
    )) }
  )
}

$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{ Id = 'setup'; Title = 'Setup'; Html = (Bullets @(
      'Environment: **QA only**. Group 2 BAML Group Startup.',
      'Plan year end 12/31. Auto-enrollment No. Eligibility completed.',
      'Submit not clicked. Plans left Not final.',
      'No portal tokens stored.'
    )) }
    @{ Id = 'walk-a'; Title = 'Walk A — Safe Harbor Yes, Basic Match'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562224]]'),
        @('Business', 'QA SWP 1210 DualDoc Match'),
        @('Onboarding', '[[copy:775c0d60-8e92-46cd-9267-c81afa35b7c7]]')
      )) +
      (Numbered @(
        'Create a Group Startup plan and complete Business.',
        'Complete Eligibility: age 21, service 3 months, entry Immediate, current employees Yes.',
        'Set auto-enrollment No, Safe Harbor Yes, Basic Match.',
        'Open Choose the recordkeeping effective date.',
        'Confirm the 35-day sentence and January 1, 2027.',
        'Choose a different date and enter 12/18/2026, then 12/28/2026. Save stays on the screen. No error text is visible.',
        'Select January 1, 2027. dualDocument = No.',
        'Select Recordkeeping effective date. planEffectiveDateNew = 2027-01-01. Stop before Submit.'
      )) +
      (Fig 'evidence/walk-a/01-contribution-basic-match.png' 'Walk A contribution elections, Basic Match.' 640) +
      (Fig 'evidence/walk-a/02-rk-35day-january-1-2027.png' 'Walk A recordkeeping screen with the 35-day sentence and January 1, 2027.' 640) +
      (Fig 'evidence/walk-a/03-date-before-2027-no-visible-error.png' 'Walk A date before 1/1/2027 stays on the screen with no visible error.' 640) +
      (Fig 'evidence/walk-a/04-date-12-28-before-2027.png' 'Walk A date 12/28/2026, earlier than 1/1/2027.' 640) +
      (Fig 'evidence/walk-a/05-january-1-2027-selected.png' 'Walk A January 1, 2027 selected.' 640) +
      (Fig 'evidence/walk-a/06-plan-effective-date.png' 'Walk A Choose the plan effective date.' 640) +
      (Fig 'evidence/walk-a/07-plan-effective-rk-selected.png' 'Walk A Recordkeeping effective date selected.' 640)
    ) }
    @{ Id = 'walk-b'; Title = 'Walk B — Safe Harbor Yes, NonElective 3%'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562228]]'),
        @('Business', 'QA SWP 1210 DualDoc NE'),
        @('Onboarding', '[[copy:3e3a3ee9-68f7-4613-bd45-7c8be3d9e3cf]]')
      )) +
      (Numbered @(
        'Create a Group Startup plan and complete Business and Eligibility.',
        'Set auto-enrollment No, Safe Harbor Yes, NonElective 3%.',
        'Confirm the 35-day sentence is absent and the default date is December 17, 2026.',
        'Select December 17, 2026. Close the Safe harbor timing rules modal.',
        'Save and continue. dualDocument = Yes.',
        'Select Recordkeeping effective date. planEffectiveDateNew = 2026-12-17.',
        'Select First day of the plan year. planEffectiveDateNew = 2026-01-01. Stop before Submit.'
      )) +
      (Fig 'evidence/walk-b/01-contribution-nonelective-3.png' 'Walk B contribution elections, NonElective 3%.' 640) +
      (Fig 'evidence/walk-b/02-rk-default-december-17-2026.png' 'Walk B recordkeeping screen, default December 17, 2026, no 35-day sentence.' 640) +
      (Fig 'evidence/walk-b/03-safe-harbor-timing-modal.png' 'Walk B Safe harbor timing rules for new plans.' 640) +
      (Fig 'evidence/walk-b/04-plan-effective-date.png' 'Walk B Choose the plan effective date.' 640) +
      (Fig 'evidence/walk-b/05-plan-effective-rk-selected.png' 'Walk B Recordkeeping effective date selected.' 640) +
      (Fig 'evidence/walk-b/06-first-day-plan-year-2026-01-01.png' 'Walk B First day of the plan year selected.' 640)
    ) }
    @{ Id = 'walk-c'; Title = 'Walk C — Safe Harbor No'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562229]]'),
        @('Business', 'QA SWP 1210 DualDoc NoSH'),
        @('Onboarding', '[[copy:d7ed4647-40bc-41cf-9f07-11c9e1a3e488]]')
      )) +
      (Numbered @(
        'Create a Group Startup plan and complete Business and Eligibility.',
        'Set auto-enrollment No and Safe Harbor No.',
        'Open Choose the recordkeeping effective date.',
        'Expected: the same choices as Walk B. Actual: no date choices.',
        'Re-save contribution elections and plan options, then return. Date choices are still missing.',
        'Save and continue. The screen stays and shows the business-information warning.',
        'dualDocument is not set. Stop before Submit.'
      )) +
      (Fig 'evidence/walk-c/01-contribution-safe-harbor-no.png' 'Walk C contribution elections, Safe Harbor No.' 640) +
      (Fig 'evidence/walk-c/02-rk-screen-no-date-choices.png' 'Walk C recordkeeping screen with no date choices.' 640) +
      (Fig 'evidence/walk-c/03-rk-screen-still-empty-after-resave.png' 'Walk C recordkeeping screen still has no date choices after the elections are saved again.' 640) +
      (Fig 'evidence/walk-c/04-save-shows-more-information-banner.png' 'Walk C Save and continue shows the business-information warning.' 640) +
      (Fig 'evidence/story-shots/904935-recordkeeping-circled.png' '904935 screenshot of the circled 35-day section.' 640)
    ) }
  )
}

$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{ Id = 'pro-guard'; Title = 'Before you start (PRO — Swapnil only)'; Html = (Callout 'warn' '**ROLL TO PRO — manual.** Production checkout is manual. One plan at a time. Do not store portal tokens.') }
    @{ Id = 'pro-create'; Title = 'Create the PRO plan'; Html = (
      (Para 'Group Startup. Tax year end 12/31. Auto-enrollment No. Complete Eligibility before Effective Date. Use a new business name and a new EIN for each case.') +
      (Tbl @('Case', 'Safe Harbor', 'Type', 'Business name') @(
        @('1', 'Yes', 'Basic Match', 'PRO SWP 1210 DualDoc Match'),
        @('2', 'Yes', 'NonElective 3%', 'PRO SWP 1210 DualDoc NE'),
        @('3', 'No', 'none', 'PRO SWP 1210 DualDoc NoSH')
      ))
    ) }
    @{ Id = 'pro-matrix'; Title = 'Expected behaviour'; Html = (Tbl @('Case', 'What you do', 'Expected', 'QA', 'PRO') @(
      @('1a', 'SH Yes, Basic Match, open recordkeeping date', '35-day sentence and January 1, 2027', (Pf 'PASS'), (Nr 'Not run')),
      @('1b', 'Choose a date before 1/1/2027', 'Error message and blocked', (Ob 'OBS'), (Nr 'Not run')),
      @('1c', 'Select January 1, 2027', 'dualDocument No', (Pf 'PASS'), (Nr 'Not run')),
      @('2a', 'SH Yes, NonElective 3%', 'No 35-day sentence. Default 7 days from today.', (Pf 'PASS'), (Nr 'Not run')),
      @('2b', 'Select a date before 1/1/2027', 'dualDocument Yes', (Pf 'PASS'), (Nr 'Not run')),
      @('2c', 'First day of the plan year', 'planEffectiveDateNew 1/1/2026', (Pf 'PASS'), (Nr 'Not run')),
      @('3', 'SH No, open recordkeeping date, select a date', 'Same screen as case 2. dualDocument No.', (Fa 'FAIL'), (Nr 'Not run')),
      @('4', 'Enhanced Match 4%, 5%, 6%', 'Same as Basic Match', (Nr 'NOT RUN'), (Nr 'Not run'))
    )) }
    @{ Id = 'pro-steps'; Title = 'Exact PRO steps'; Html = (Numbered @(
      'Create the Match plan. Complete Business and Eligibility. Set Safe Harbor Yes and Basic Match.',
      'On the recordkeeping screen, confirm the 35-day sentence and January 1, 2027.',
      'Choose a different date earlier than 1/1/2027 and save. Record whether an error message is visible.',
      'Select January 1, 2027 and confirm the plan can continue. dualDocument should be No.',
      'Create the NonElective plan. Confirm the 35-day sentence is absent and the default date is 7 days from today.',
      'Select a date before 1/1/2027. dualDocument should be Yes.',
      'Select First day of the plan year. planEffectiveDateNew should be 1/1/2026.',
      'Create the Safe Harbor No plan. Confirm whether date choices appear. If a date can be selected, dualDocument should be No.',
      'If a document is generated, confirm the NonElective dual-document plan is not a Traditional 401(k) dated 2027.',
      'Stop before Submit unless the document check needs it.'
    )) }
    @{ Id = 'pro-checklist'; Title = 'PRO sign-off checklist'; Html = (RollToProChecklist '901461' @(
      @{ Id = 'c1'; Label = 'Case 1 Match screen, January 1, 2027, and dualDocument No' },
      @{ Id = 'c1e'; Label = 'Case 1 date before 1/1/2027 blocked, and error message recorded' },
      @{ Id = 'c2'; Label = 'Case 2 NonElective screen, dualDocument Yes, planEffectiveDateNew 1/1/2026' },
      @{ Id = 'c3'; Label = 'Case 3 Safe Harbor No screen and dualDocument No' },
      @{ Id = 'c4'; Label = 'Enhanced Match 4%, 5%, and 6% if time allows' },
      @{ Id = 'close'; Label = 'PO / stakeholder OK, then close QA tasks' }
    )) }
  )
}

$model = @{
  Title           = 'Story 901461 - Dual Document Issue'
  DocxHeader      = 'Story 901461 - Dual Document Issue'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Subtitle        = '904935 | Sprint 112 | DOE | QA only | Run 2026-12-10'
  Badges          = @(@{ t = 'FAIL'; c = 'fail' }, @{ t = 'HELD FROM ROLL TO PRO'; c = 'fail' })
  Header          = $hdr
  Tabs            = @($g2, $howWeTested, $rollToPro)
  Footer          = 'QA only. Production checkout is manual. Paste comment: 904935-tfs-comment.html'
}
$a = @{ Model = $model; Dir = $story; Name = '901461-Dual-Document-Issue-QA-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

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
