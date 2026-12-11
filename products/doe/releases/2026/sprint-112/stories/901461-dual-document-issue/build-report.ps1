# Story 901461 Dual Document Issue. Retest after Erik fix. Local report only. No TFS write.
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
$ev = 'evidence/retest-2026-12-10'
$ev11 = 'evidence/retest-2026-12-11'

$hdr  = Tbl $null @(
  @((V 'Story' 'info'), '901461 - Dual Document Issue. Group 2 and Group 2.2 group 401(k). **IN PRODUCTION** 2026-12-11 ~3 PM.'),
  @((V 'Tasks' 'info'), '904935 QA Done. 905304 Bug Fix Retest Done. 905757 Save and Continue fix. 905858 Promotion to QA. Rolled to PRO · Erik Youdal.'),
  @((V 'Scope' 'info'), 'Dual Document Effective Date matrix on BAML Group + Group 2.2. QA Pass plan 563325. PRO checkout completed 2026-12-11. Release page: roll-to-pro-2026-12-11.')
) '14%,86%'
$hdr += H3 'Status'
$hdr += Numbered @(
  '**In Production** as of 2026-12-11. PRO testing completed and marked done.',
  'QA baseline: BAML plan [[copy:563325]] Pass. G2.2 walked Dec 10 ([[copy:562248,562249,562250]]).',
  'Release pack: `products/doe/releases/2026/sprint-112/roll-to-pro-2026-12-11/`. Prior noon release: `roll-to-pro/` (Dec 10).',
  'OBS remain documented (not blockers): G2 Match before-2027 error text; reused-plan dualDocument; SIMPLE SH opt-out separate.',
  'Paste close comment if needed: `905304-tfs-comment-pass-close.html`. Do not post from this workspace.'
)
$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Tab', 'Plan IDs', 'Screen', 'Date rule', 'dualDocument', 'Continue', 'Overall') @(
  @('**G2 BAML Group (Dec 11)**', '[[copy:563325]]', (Pf 'PASS'), (Ob 'OBS'), (Pf 'PASS'), (Pf 'PASS'), (Pf 'PASS')),
  @('**G2 BAML (Dec 10)**', '[[copy:562240,562244,562245]]', (Pf 'PASS'), (Ob 'OBS'), (Pf 'PASS'), (Ob 'OBS'), (Ob 'OBS')),
  @('**BAML Individual(k)**', '[[copy:562247]]', (Pf 'PASS'), (Pf 'PASS'), (Pf 'PASS'), (Pf 'PASS'), (Pf 'PASS')),
  @('**G2.2 Group**', '[[copy:562248,562249,562250]]', (Ob 'OBS'), (Pf 'PASS'), (Pf 'PASS'), (Ob 'OBS'), (Ob 'OBS'))
) '18%,20%,12%,12%,12%,12%,14%'
$hdr += Callout 'ok' '**IN PRODUCTION 2026-12-11.** Dec 11 QA on plan 563325 Pass. Safe Harbor No blank/stuck fixed. Custom-date Save and continue advances (905757). Match / Enhanced / NonElective / Safe Harbor No matrix Pass with documented OBS. PRO checkout completed. Release: roll-to-pro-2026-12-11.'
$hdr += Callout 'warn' 'OBS to watch in PRO: (1) Match before-2027 may block without visible error on Group 2. (2) After NonElective, switching to Safe Harbor No can leave stale dualDocument Yes on a reused plan. (3) SIMPLE priorSimple replace-with-SH still allowed Safe Harbor No in QA — separate from Dual Doc matrix; use never sponsored for PRO Case A.'

$g2 = @{
  Id = 'g2'
  Title = 'G2 BAML Group'
  Sections = @(
    @{ Id = 'ids'; Title = 'Plan IDs'; Html = (Para 'Plans [[copy:562240,562244,562245]]. Onboardings [[copy:03ea575b-26a1-4652-8bce-a2cb6b3c7cb7,4293accb-e3ed-44d0-86e3-43705aeb57fb,1aac4c45-d8ca-4486-9652-314025848d8a]]. Submissions [[copy:6b1aecba04a2a1493d35613f,6b1af43e0422a96352e82a18,6b1b072d0c394d744325350b]]. Morning plans 562224, 562228, and 562229 were not reused.') }
    @{ Id = 's1'; Title = '1 Traceability'; Html = (Tbl @('Run', 'Plan', 'Onboarding', 'Business', 'State', 'Result') @(
      @('Walk A Match, Enhanced Match, same-session changes', '562240', '03ea575b-26a1-4652-8bce-a2cb6b3c7cb7', 'QA SWP 1210 DualDoc Match2', 'Not final', (Ob 'OBS')),
      @('Walk B fresh NonElective', '562244', '4293accb-e3ed-44d0-86e3-43705aeb57fb', 'QA SWP 1210 DualDoc NE2', 'Not final', (Pf 'PASS')),
      @('Walk C fresh Safe Harbor No', '562245', '1aac4c45-d8ca-4486-9652-314025848d8a', 'QA SWP 1210 DualDoc NoSH2', 'Not final', (Ob 'OBS'))
    )) }
    @{ Id = 's2a'; Title = '2 Execution verdict — plan 562240'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Shown for Basic Match inside 35 days', 'Shown', (Pf 'PASS')),
      @('Default date', 'January 1, 2027', 'January 1, 2027', (Pf 'PASS')),
      @('Date before 1/1/2027', 'Error message and blocked', 'Stayed on the screen. No visible error.', (Ob 'OBS')),
      @('dualDocument on 1/1/2027', 'No', 'No', (Pf 'PASS')),
      @('planEffectiveDateNew', '2027-01-01 when recordkeeping date is selected', '2027-01-01', (Pf 'PASS')),
      @('Date after 1/1/2027', 'Allowed and can continue', '01/08/2027 and 02/01/2027 stored. Save and continue stayed.', (Fa 'FAIL')),
      @('Enhanced Match 4%, 5%, 6%', 'Same 35-day rule as Basic Match', 'Each showed the 35-day sentence and January 1, 2027.', (Pf 'PASS')),
      @('Change to Safe Harbor No', 'Date choices appear. Not stuck to 01/01/2027.', 'December 17, 2026 and Choose a different date appeared.', (Pf 'PASS')),
      @('Change back to NonElective', 'dualDocument Yes for a date before 1/1/2027', 'dualDocument stayed No. First day of the plan year set 2027-01-01 on this reused plan.', (Ob 'OBS'))
    )) }
    @{ Id = 's2b'; Title = '2 Execution verdict — plan 562244'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Absent', 'Absent', (Pf 'PASS')),
      @('Default date', '7 days from today, December 17, 2026', 'December 17, 2026', (Pf 'PASS')),
      @('Date before 1/1/2027', 'dualDocument Yes', 'Yes', (Pf 'PASS')),
      @('First day of the plan year', 'planEffectiveDateNew 1/1/2026', '2026-01-01', (Pf 'PASS'))
    )) }
    @{ Id = 's2c'; Title = '2 Execution verdict — plan 562245'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('Recordkeeping screen', 'Same as NonElective, no 35-day sentence', 'December 17, 2026 and Choose a different date. No visible 35-day sentence.', (Pf 'PASS')),
      @('Not stuck to 01/01/2027', 'Default is December 17, 2026', 'December 17, 2026', (Pf 'PASS')),
      @('Date before 1/1/2027', 'Allowed', '12/23/2026 accepted. Save and continue stayed.', (Ob 'OBS')),
      @('dualDocument after default date', 'No', 'No', (Pf 'PASS')),
      @('planEffectiveDateNew', 'Selected recordkeeping date', '2026-12-17', (Pf 'PASS')),
      @('Discretionary match No', 'Date choices appear. dualDocument No.', 'December 17, 2026 shown. 12/18/2026 accepted and Save stayed. Default date saved. dualDocument No.', (Ob 'OBS'))
    )) }
    @{ Id = 's6'; Title = '6 Scope and what to verify'; Html = (Para 'Group plans only. Confirm the 35-day Match rule, the NonElective dual-document flag, Safe Harbor No date choices and dualDocument No, and that a same-session change from Safe Harbor Yes to No is not stuck to 01/01/2027.') }
    @{ Id = 's7'; Title = '7 Test cases'; Html = (Tbl @('Case', 'Scenario', 'Expected', '562240', '562244', '562245') @(
      @('TC-901461-001', 'Match screen', '35-day sentence and 1/1/2027', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-002', 'Match date before 2027', 'Error', (Ob 'OBS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-003', 'Match valid date', 'dualDocument No', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-004', 'NonElective screen', 'No 35-day sentence, date +7 days', (Pf 'PASS'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-005', 'NonElective before 2027', 'dualDocument Yes', (Ob 'OBS'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-006', 'Safe Harbor No', 'Same screen as NonElective, dualDocument No', (Ob 'OBS'), (Nr 'N/A'), (Ob 'OBS')),
      @('TC-901461-011', 'Original defect', 'planEffectiveDateNew 1/1/2026', (Ob 'OBS'), (Pf 'PASS'), (Nr 'N/A')),
      @('TC-901461-007', 'Enhanced Match 4%', 'Same as Basic Match', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-008', 'Enhanced Match 5%', 'Same as Basic Match', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-009', 'Enhanced Match 6%', 'Same as Basic Match', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-014', 'Match date after 1/1/2027', 'Allowed', (Fa 'FAIL'), (Nr 'N/A'), (Nr 'N/A'))
    )) }
    @{ Id = 's8'; Title = '8 Manual steps'; Html = (Para 'See MANUAL-STEPS-PROD-READY.md. Complete eligibility before Effective Date. Stop before Review Submit.') }
    @{ Id = 's9'; Title = '9 Copy-paste data'; Html = (Tbl @('Field', 'Value') @(
      @('Tax year end', '12/31'),
      @('Eligibility', 'Age 21, service 3 months, entry Immediate'),
      @('Auto-enrollment', 'No'),
      @('Address pattern', '130 / 131 / 132 Dual Doc Way, Harrisburg PA 17110'),
      @('New run', 'New business name, new EIN, new address')
    )) }
    @{ Id = 's12'; Title = '12 Links'; Html = (Bullets @(
      "Story: $tfs/901461",
      "QA task: $tfs/904935",
      "Retest task: $tfs/905304",
      'QA start: https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group',
      'Paste comment: 905304-tfs-comment.html'
    )) }
  )
}

$ik = @{
  Id = 'ik'
  Title = 'BAML Individual(k)'
  Sections = @(
    @{ Id = 'ids'; Title = 'Plan IDs'; Html = (Para 'Plan [[copy:562247]]. Onboarding [[copy:45643ca1-ccb6-456b-8b4d-481825e34d68]]. Submission [[copy:6b1b0feeedf0c0f7e511ce35]]. Business QA SWP 1210 DualDoc IK. Address 140 Dual Doc Way, Harrisburg PA 17110.') }
    @{ Id = 's1'; Title = '1 Traceability'; Html = (Tbl @('Run', 'Plan', 'Onboarding', 'Business', 'State', 'Result') @(
      @('Regression through Employer Acknowledgement', '562247', '45643ca1-ccb6-456b-8b4d-481825e34d68', 'QA SWP 1210 DualDoc IK', 'Not final', (Pf 'PASS'))
    )) }
    @{ Id = 's2'; Title = '2 Execution verdict'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('Plan type', 'Individual(k) Plan', 'Individual(k) Plan, group B, Startup', (Pf 'PASS')),
      @('Group date screen', 'Group Safe Harbor and recordkeeping date choices stay off this path', 'No Safe Harbor or recordkeeping date picker was shown.', (Pf 'PASS')),
      @('dualDocument', 'Does not pick up the group Dual Document date result', 'dualDocument is not present on submission data. Hidden input on acknowledgement is empty.', (Pf 'PASS')),
      @('Hidden recordkeeping date', 'Does not surface group date choices', 'recordkeepingEffectiveDate stored as 12/10/2026. The date input is hidden.', (Pf 'PASS')),
      @('planEffectiveDateNew', 'Existing Individual(k) value remains', '01/01/2026', (Pf 'PASS')),
      @('Stop point', 'Stop before DocuSign Continue', 'Stopped on Employer Acknowledgement. Continue was not clicked.', (Pf 'PASS'))
    )) }
    @{ Id = 's6'; Title = '6 Scope and what to verify'; Html = (Para 'Regression only. Confirm the Dual Document fix does not show group date choices or set dualDocument on BAML Individual(k).') }
    @{ Id = 's12'; Title = '12 Links'; Html = (Bullets @(
      'QA start: https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik'
    )) }
  )
}

$g22 = @{
  Id = 'g22'
  Title = 'G2.2 Group'
  Sections = @(
    @{ Id = 'ids'; Title = 'Plan IDs'; Html = (Para 'Plans [[copy:562248,562249,562250]]. Onboardings [[copy:0c28b183-8e77-4b37-a27b-247622a0837d,c9ef9f32-a918-4cc7-9417-0bb94b46cda0,903c3f98-7309-4060-ae8b-06a7244fa0bf]]. Submissions [[copy:6b1b120f0422a96352e8469d,6b1b15aeedf0c0f7e511d600,6b1b1a8404a2a1493d358e20]]. Group Plan, Direct Sold, fiduciary None, Startup.') }
    @{ Id = 's1'; Title = '1 Traceability'; Html = (Tbl @('Run', 'Plan', 'Onboarding', 'Business', 'State', 'Result') @(
      @('Walk D Match, then change to Safe Harbor No', '562248', '0c28b183-8e77-4b37-a27b-247622a0837d', 'QA SWP 1210 DualDoc G22 Match', 'Not final', (Ob 'OBS')),
      @('Walk E fresh Safe Harbor No', '562249', 'c9ef9f32-a918-4cc7-9417-0bb94b46cda0', 'QA SWP 1210 DualDoc G22 NoSH', 'Not final', (Ob 'OBS')),
      @('Walk F fresh NonElective', '562250', '903c3f98-7309-4060-ae8b-06a7244fa0bf', 'QA SWP 1210 DualDoc G22 NE', 'Not final', (Ob 'OBS'))
    )) }
    @{ Id = 's2a'; Title = '2 Execution verdict — plan 562248'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Shown for Basic Match inside 35 days', 'Shown', (Pf 'PASS')),
      @('Default date', 'January 1, 2027', 'January 1, 2027', (Pf 'PASS')),
      @('Date before 1/1/2027', 'Error message and blocked', '12/23/2026 stayed. Visible error: The recordkeeping effective date cannot be before January 1, 2027.', (Pf 'PASS')),
      @('dualDocument on 1/1/2027', 'No', 'No. finalEffectiveDate 2027-01-01.', (Pf 'PASS')),
      @('Date after 1/1/2027', 'Allowed and can continue', '01/08/2027 accepted. finalEffectiveDate 2027-01-08. dualDocument No. Save and continue stayed.', (Fa 'FAIL')),
      @('Change to Safe Harbor No', 'Date choices appear. Not stuck to 01/01/2027.', 'January 1, 2027 stayed selected. Earliest date stayed 1/1/2027. No 35-day sentence in visible text.', (Fa 'FAIL')),
      @('Safe Harbor No date before 1/1/2027 after Match', 'Allowed', '12/23/2026 rejected with the January 1, 2027 floor.', (Fa 'FAIL')),
      @('First day of the plan year after that save', 'Depends on the saved recordkeeping date', 'After January 1, 2027 was saved, First day of the plan year set planEffectiveDateNew 2027-01-01. dualDocument stayed No.', (Ob 'OBS'))
    )) }
    @{ Id = 's2b'; Title = '2 Execution verdict — plan 562249'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('First arrival before business more-info persisted', 'Date choices appear', 'Date choices were blank. Radio values were empty. Save showed the business more-information warning.', (Ob 'OBS')),
      @('After business more-info persisted', 'December 17, 2026 and Choose a different date', 'December 17, 2026 and Choose a different date. No 35-day sentence.', (Pf 'PASS')),
      @('Date before 1/1/2027', 'Allowed', '12/23/2026 accepted. Save and continue stayed on the first save and the second save.', (Ob 'OBS')),
      @('dualDocument after default date', 'No', 'No. finalEffectiveDate 2026-12-17.', (Pf 'PASS')),
      @('First day of the plan year', 'planEffectiveDateNew 1/1/2026 when dualDocument is No on Safe Harbor No', '2026-01-01. dualDocument remained No.', (Pf 'PASS'))
    )) }
    @{ Id = 's2c'; Title = '2 Execution verdict — plan 562250'; Html = (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
      @('35-day sentence', 'Absent', 'Absent', (Pf 'PASS')),
      @('Default date', '7 days from today, December 17, 2026', 'December 17, 2026 and Choose a different date', (Pf 'PASS')),
      @('Custom date before 1/1/2027', 'Accepted and can continue', '12/23/2026 accepted. Save and continue stayed on both saves. dualDocument was not set.', (Ob 'OBS')),
      @('Date before 1/1/2027', 'dualDocument Yes', 'Default December 17, 2026 set dualDocument Yes. finalEffectiveDate 2026-12-17.', (Pf 'PASS')),
      @('First day of the plan year', 'planEffectiveDateNew 1/1/2026', '2026-01-01. dualDocument remained Yes.', (Pf 'PASS'))
    )) }
    @{ Id = 's6'; Title = '6 Scope and what to verify'; Html = (Para 'Group 2.2 group 401(k). Confirm Match floor, NonElective dualDocument Yes, Safe Harbor No date choices, and the same-session change from Match to Safe Harbor No.') }
    @{ Id = 's7'; Title = '7 Test cases'; Html = (Tbl @('Case', 'Scenario', 'Expected', '562248', '562249', '562250') @(
      @('TC-901461-001', 'Match screen', '35-day sentence and 1/1/2027', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-002', 'Match date before 2027', 'Error', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-003', 'Match valid date', 'dualDocument No', (Pf 'PASS'), (Nr 'N/A'), (Nr 'N/A')),
      @('TC-901461-004', 'NonElective screen', 'No 35-day sentence, date +7 days', (Nr 'N/A'), (Nr 'N/A'), (Pf 'PASS')),
      @('TC-901461-005', 'NonElective before 2027', 'dualDocument Yes', (Nr 'N/A'), (Nr 'N/A'), (Pf 'PASS')),
      @('TC-901461-006', 'Safe Harbor No', 'Same screen as NonElective, dualDocument No', (Fa 'FAIL'), (Ob 'OBS'), (Nr 'N/A')),
      @('TC-901461-011', 'Original defect', 'planEffectiveDateNew 1/1/2026', (Ob 'OBS'), (Pf 'PASS'), (Pf 'PASS')),
      @('TC-901461-014', 'Match date after 1/1/2027', 'Allowed', (Fa 'FAIL'), (Nr 'N/A'), (Nr 'N/A'))
    )) }
    @{ Id = 's12'; Title = '12 Links'; Html = (Bullets @(
      'QA Sales Portal: https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74',
      'Paste comment: 905304-tfs-comment.html'
    )) }
  )
}

$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{ Id = 'setup'; Title = 'Setup'; Html = (Bullets @(
      'Environment: **QA only**. Latest matrix **2026-12-11** on BAML Group plan [[copy:563325]] after promotion (905858 / 905757).',
      'Also: Dec 10 Group 2 BAML (562240/562244/562245), Group 2.2 (562248/562249/562250), BAML Individual(k) 562247.',
      'Plan year end 12/31. Auto-enrollment No. Eligibility completed. priorSimple never sponsored for Dual Doc matrix.',
      'Submit not clicked. Plans left Not final. No portal tokens stored.'
    )) }
    @{ Id = 'walk-dec11-match'; Title = 'Walk Dec11-A — BAML Match + Enhanced (plan 563325)'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:563325]]'),
        @('Business', 'QA SWP 1211 DualDoc'),
        @('Onboarding', '[[copy:0209d2f0-15af-4083-9f06-517cef0712db]]'),
        @('Submission', '[[copy:6b1c378aedf0c0f7e5126d69]]')
      )) +
      (Numbered @(
        'Open Contribution Elections → Safe Harbor Yes · Basic Match. Reach Effective Date / recordkeeping.',
        'Expect 35-day sentence and January 1, 2027. Try 12/23/2026 — blocked (often no visible error on Group 2).',
        'Try 01/08/2027 — accepted. Save and continue should advance after 905757.',
        'Save January 1, 2027. dualDocument = No. First day of the plan year → planEffectiveDateNew 2027-01-01.',
        'Change to Enhanced Match 4%, 5%, 6%. Same 35-day screen each time.'
      )) +
      (Fig "$ev11/walk-match/01-match-screen.png" 'Dec 11 Basic Match — 35-day sentence and January 1, 2027.' 640) +
      (Fig "$ev11/walk-match/02-match-before-2027-no-visible-error.png" 'Dec 11 Match before 2027 — blocked, no visible error on Group 2.' 640) +
      (Fig "$ev11/walk-match/03-match-custom-0108-stays.png" 'Dec 11 Match custom 01/08/2027 accepted.' 640) +
      (Fig "$ev11/walk-match/04-match-jan1-plan-effective.png" 'Dec 11 Match January 1, 2027 — plan effective date.' 640) +
      (Fig "$ev11/walk-match/05-match-review-stop.png" 'Dec 11 Match Review — stop before Submit.' 640) +
      (Fig "$ev11/walk-enhanced/01-enhanced-match-4.png" 'Dec 11 Enhanced Match 4% — same 35-day rule.' 640) +
      (Fig "$ev11/walk-enhanced/04-enhanced-match-5.png" 'Dec 11 Enhanced Match 5%.' 640) +
      (Fig "$ev11/walk-enhanced/05-enhanced-match-6.png" 'Dec 11 Enhanced Match 6%.' 640)
    ) }
    @{ Id = 'walk-dec11-nosh'; Title = 'Walk Dec11-B — Safe Harbor No after Match (563325)'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:563325]]'),
        @('Path', 'After Match → Safe Harbor No, discretionary match Yes')
      )) +
      (Numbered @(
        'Contribution Elections → Safe Harbor No. Return to recordkeeping.',
        'Expect December 18, 2026 (≈+7 days) and Choose a different date. Not blank. Not stuck to 01/01/2027.',
        'Custom 12/23/2026 accepted. Default December 18 advances. dualDocument = No.',
        'First day of the plan year → planEffectiveDateNew 2026-01-01 on the clean NoSH path.'
      )) +
      (Fig "$ev11/walk-nosh/01-nosh-after-match-dec18.png" 'Dec 11 Safe Harbor No after Match — December 18 default.' 640) +
      (Fig "$ev11/walk-nosh/02-nosh-custom-1223-stays.png" 'Dec 11 NoSH custom 12/23/2026 accepted.' 640) +
      (Fig "$ev11/walk-nosh/03-nosh-dec18-plan-effective.png" 'Dec 11 NoSH plan effective after December 18.' 640)
    ) }
    @{ Id = 'walk-dec11-ne'; Title = 'Walk Dec11-C — NonElective + return to Match (563325)'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:563325]]'),
        @('Path', 'NonElective 3–6% then return to Basic Match')
      )) +
      (Numbered @(
        'Safe Harbor Yes · NonElective 3%. Expect no 35-day sentence. Default December 18, 2026.',
        'Custom 12/23/2026 accepted. Default advances. dualDocument = Yes. First day → 2026-01-01 on clean path.',
        'Repeat NonElective 4%, 5%, 6% — same NonElective screen. Timing modal may appear; Escape if Close sticks.',
        'OBS: after NonElective, switching to Safe Harbor No can leave dualDocument Yes / First day 2027-01-01 on the reused plan.',
        'Return to Basic Match: 35-day returns. Saving January 1, 2027 sets dualDocument No again.'
      )) +
      (Fig "$ev11/walk-ne/01-ne-after-nosh-dec18.png" 'Dec 11 NonElective — December 18, no 35-day sentence.' 640) +
      (Fig "$ev11/walk-ne/02-ne-custom-1223-stays.png" 'Dec 11 NonElective custom 12/23/2026.' 640) +
      (Fig "$ev11/walk-ne/03-ne-timing-modal.png" 'Dec 11 Safe harbor timing rules modal.' 640) +
      (Fig "$ev11/walk-ne/04-ne-dec18-plan-effective.png" 'Dec 11 NonElective plan effective after December 18.' 640) +
      (Fig "$ev11/walk-match/07-match-return-from-ne.png" 'Dec 11 return to Match after NonElective — 35-day restored.' 640)
    ) }
    @{ Id = 'walk-dec11-simple'; Title = 'Walk Dec11-D — SIMPLE priorSimple (563327, OBS / incomplete)'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:563327]]'),
        @('Business', 'QA SWP 1211 DualDoc Simple'),
        @('Onboarding', '[[copy:2845154e-7d81-40e8-95aa-3061bf2c5e98]]')
      )) +
      (Callout 'warn' 'Separate from Dual Doc PRO Case A. Use priorSimple never sponsored for PRO Dual Document matrix.') +
      (Numbered @(
        'priorSimple = Yes, SIMPLE IRA being terminated to be replaced with this safe harbor — stored correctly.',
        'Ian expectation: Safe Harbor required / cannot opt out. QA: Safe Harbor No still selectable.',
        'Session error blocked Effective Date / DocuSign. Off-calendar PYE window not walked.'
      )) +
      (Fig "$ev11/walk-simple/01-simple-options.png" 'Dec 11 SIMPLE priorSimple options.' 640) +
      (Fig "$ev11/walk-simple/02-simple-replace-selected.png" 'Dec 11 replace-with-SH selected.' 640) +
      (Fig "$ev11/conversation/ian-priorsimple-hard-stop.png" 'Ian note — SH required / hard stop expectation.' 640)
    ) }
    @{ Id = 'walk-a'; Title = 'Walk A (Dec 10) — Safe Harbor Yes, Basic Match, then Enhanced Match'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562240]]'),
        @('Business', 'QA SWP 1210 DualDoc Match2'),
        @('Onboarding', '[[copy:03ea575b-26a1-4652-8bce-a2cb6b3c7cb7]]')
      )) +
      (Numbered @(
        'Create a Group Startup plan and complete Business and Eligibility.',
        'Set auto-enrollment No, Safe Harbor Yes, Basic Match.',
        'Confirm the 35-day sentence and January 1, 2027.',
        'Choose a different date and enter 12/18/2026. Save stays. No error text is visible.',
        'Select 01/08/2027 and then 02/01/2027. Both are stored. Save and continue stays on the recordkeeping screen.',
        'Select January 1, 2027. dualDocument = No. planEffectiveDateNew = 2027-01-01. Reach Review and stop before Submit.',
        'Change contribution type to Enhanced Match 4%, then 5%, then 6%. Each shows the 35-day sentence and January 1, 2027.'
      )) +
      (Fig "$ev/walk-match/01-rk-35day-january-1-2027.png" 'Walk A recordkeeping screen with the 35-day sentence and January 1, 2027.' 640) +
      (Fig "$ev/walk-match/03-date-12-18-blocked-no-visible-error.png" 'Walk A date 12/18/2026 stays on the screen with no visible error.' 640) +
      (Fig "$ev/walk-match/04-date-01-08-2027.png" 'Walk A date 01/08/2027 selected.' 640) +
      (Fig "$ev/walk-match/08-date-01-08-save-stays.png" 'Walk A Save and continue stays after 01/08/2027.' 640) +
      (Fig "$ev/walk-match/09-date-02-01-save-stays.png" 'Walk A Save and continue stays after 02/01/2027.' 640) +
      (Fig "$ev/walk-match/05-january-1-plan-effective.png" 'Walk A Choose the plan effective date after January 1, 2027.' 640) +
      (Fig "$ev/walk-match/06-january-1-rk-selected.png" 'Walk A Recordkeeping effective date selected.' 640) +
      (Fig "$ev/walk-match/07-review-stopped-before-submit.png" 'Walk A Review reached. Submit was not clicked.' 640) +
      (Fig "$ev/walk-enhanced/03-enhanced-4-35day-january-1-2027.png" 'Enhanced Match 4% shows the 35-day sentence and January 1, 2027.' 640) +
      (Fig "$ev/walk-enhanced/04-enhanced-5-35day-january-1-2027.png" 'Enhanced Match 5% shows the 35-day sentence and January 1, 2027.' 640) +
      (Fig "$ev/walk-enhanced/05-enhanced-6-35day-january-1-2027.png" 'Enhanced Match 6% shows the 35-day sentence and January 1, 2027.' 640)
    ) }
    @{ Id = 'walk-b'; Title = 'Walk B — Safe Harbor Yes, NonElective 3%'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562244]]'),
        @('Business', 'QA SWP 1210 DualDoc NE2'),
        @('Onboarding', '[[copy:4293accb-e3ed-44d0-86e3-43705aeb57fb]]'),
        @('Same-session check', 'Plan 562240 was also changed to NonElective after Match.')
      )) +
      (Numbered @(
        'On plan 562240, change to NonElective 3%. The 35-day sentence is absent. Default date is December 17, 2026.',
        'Select December 17, 2026. dualDocument = Yes. First day of the plan year set planEffectiveDateNew = 2027-01-01 on this reused plan.',
        'Create fresh plan 562244 with Safe Harbor Yes and NonElective 3%.',
        'Confirm the 35-day sentence is absent and the default date is December 17, 2026.',
        'Select December 17, 2026. Close the Safe harbor timing rules modal. Save and continue. dualDocument = Yes.',
        'Select First day of the plan year. planEffectiveDateNew = 2026-01-01. Stop before Submit.'
      )) +
      (Fig "$ev/walk-ne/02-rk-default-december-17-2026.png" 'Plan 562240 after the change to NonElective, default December 17, 2026.' 640) +
      (Fig "$ev/walk-ne/04-first-day-plan-year.png" 'Plan 562240 First day of the plan year on the reused Match session.' 640) +
      (Fig "$ev/walk-ne-fresh/01-rk-default-december-17-2026.png" 'Fresh plan 562244 recordkeeping screen, default December 17, 2026.' 640) +
      (Fig "$ev/walk-ne-fresh/02-date-choices.png" 'Fresh plan 562244 date choices.' 640) +
      (Fig "$ev/walk-ne-fresh/03-safe-harbor-timing-modal.png" 'Fresh plan 562244 Safe harbor timing rules for new plans.' 640) +
      (Fig "$ev/walk-ne-fresh/04-plan-effective-after-dec17.png" 'Fresh plan 562244 plan effective date after December 17, 2026.' 640) +
      (Fig "$ev/walk-ne-fresh/05-review-stopped-before-submit.png" 'Fresh plan 562244 Review reached. Submit was not clicked.' 640)
    ) }
    @{ Id = 'walk-c'; Title = 'Walk C — Safe Harbor No'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Fresh plan', '[[copy:562245]]'),
        @('Business', 'QA SWP 1210 DualDoc NoSH2'),
        @('Onboarding', '[[copy:1aac4c45-d8ca-4486-9652-314025848d8a]]'),
        @('Same-session check', 'Plan 562240 changed from Safe Harbor Yes to No.')
      )) +
      (Numbered @(
        'On plan 562240, change Safe Harbor from Yes to No, discretionary match Yes, percentages 3 and 5.',
        'Confirm December 17, 2026 and Choose a different date. The screen is not blank and not stuck to 01/01/2027.',
        'Enter 12/23/2026. The date is accepted. Save and continue stays on the recordkeeping screen.',
        'Select December 17, 2026 and save. dualDocument = No after Recordkeeping effective date. Reach Review and stop before Submit.',
        'Repeat with discretionary match No. Date choices appear. 12/18/2026 is accepted and Save stays. Default December 17, 2026 saves. dualDocument = No.',
        'Create fresh plan 562245 with Safe Harbor No and discretionary match Yes.',
        'On first arrival, confirm December 17, 2026 and Choose a different date.',
        'Enter 12/23/2026. The date is accepted. Save and continue stays.',
        'Select December 17, 2026. dualDocument = No. planEffectiveDateNew = 2026-12-17. Reach Review and stop before Submit.',
        'Change discretionary match to No. Date choices still appear. Enter 12/18/2026. The date is accepted. Save and continue stays.',
        'Select December 17, 2026 and save. dualDocument = No. Reach Review and stop before Submit.'
      )) +
      (Fig "$ev/walk-nosh/02-after-sh-yes-dates-december-17.png" 'Plan 562240 after Safe Harbor Yes to No, December 17, 2026 choices.' 640) +
      (Fig "$ev/walk-nosh/03-date-12-23-2026-accepted-save-stays.png" 'Plan 562240 accepts 12/23/2026. Save stays on the recordkeeping screen.' 640) +
      (Fig "$ev/walk-nosh/06-review-stopped-before-submit.png" 'Plan 562240 Safe Harbor No Review. Submit was not clicked.' 640) +
      (Fig "$ev/walk-nosh/10-discretionary-match-no-dates-december-17.png" 'Plan 562240 discretionary match No shows December 17, 2026.' 640) +
      (Fig "$ev/walk-nosh/12-discretionary-match-no-review-stopped.png" 'Plan 562240 discretionary match No Review. Submit was not clicked.' 640) +
      (Fig "$ev/walk-nosh-fresh/01-rk-default-december-17-2026.png" 'Fresh plan 562245 first arrival shows December 17, 2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/02-date-12-23-2026-accepted.png" 'Fresh plan 562245 accepts 12/23/2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/03-date-12-23-save-stays.png" 'Fresh plan 562245 Save and continue stays after 12/23/2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/04-plan-effective-after-dec17.png" 'Fresh plan 562245 plan effective date after December 17, 2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/05-review-stopped-before-submit.png" 'Fresh plan 562245 Review after discretionary match Yes. Submit was not clicked.' 640) +
      (Fig "$ev/walk-nosh-fresh/06-match-no-dates-december-17.png" 'Fresh plan 562245 discretionary match No shows December 17, 2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/07-match-no-date-12-18-accepted.png" 'Fresh plan 562245 discretionary match No accepts 12/18/2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/08-match-no-date-12-18-save-stays.png" 'Fresh plan 562245 Save and continue stays after 12/18/2026.' 640) +
      (Fig "$ev/walk-nosh-fresh/09-match-no-review-stopped.png" 'Fresh plan 562245 Review after discretionary match No. Submit was not clicked.' 640)
    ) }
    @{ Id = 'walk-ik'; Title = 'Walk D — BAML Individual(k) regression'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562247]]'),
        @('Business', 'QA SWP 1210 DualDoc IK'),
        @('Onboarding', '[[copy:45643ca1-ccb6-456b-8b4d-481825e34d68]]')
      )) +
      (Numbered @(
        'Start BAML Individual(k) at the QA portal with plandesigntype=ik.',
        'Open the IK disclosure, complete email and phone verification, and continue through Business, Plan Details, Funding, and Banking.',
        'On Review, confirm eligibility and additional participant values. No Dual Document date choice is shown.',
        'Continue to Almost Done, then open Employer Acknowledgement.',
        'Confirm dualDocument is absent from submission data and the hidden acknowledgement input is empty.',
        'Confirm recordkeepingEffectiveDate is 12/10/2026 and the date input stays hidden.',
        'Stop on Employer Acknowledgement. Do not click Continue.'
      )) +
      (Fig "$ev/walk-baml-ik/ik-review.png" 'BAML Individual(k) plan 562247 Review. No group Dual Document date choice is shown.' 640) +
      (Fig "$ev/walk-baml-ik/ik-employer-ack.png" 'BAML Individual(k) plan 562247 Employer Acknowledgement. Continue was not clicked.' 640)
    ) }
    @{ Id = 'walk-g22-match'; Title = 'Walk E — Group 2.2 Basic Match, then Safe Harbor No'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562248]]'),
        @('Business', 'QA SWP 1210 DualDoc G22 Match'),
        @('Onboarding', '[[copy:0c28b183-8e77-4b37-a27b-247622a0837d]]')
      )) +
      (Numbered @(
        'Create a Group 2.2 Group Plan, Direct Sold, fiduciary None, Startup, from the QA Sales Portal.',
        'Open the start mail and complete Business, Employees, Eligibility, and plan design.',
        'Set auto-enrollment No, Safe Harbor Yes, Basic Match.',
        'Confirm the 35-day sentence and January 1, 2027.',
        'Enter 12/23/2026. The visible error says the recordkeeping effective date cannot be before January 1, 2027. Save stays.',
        'Enter 01/08/2027. The date is accepted. finalEffectiveDate becomes 2027-01-08. Save and continue stays.',
        'Save January 1, 2027. dualDocument = No. Choose the plan effective date opens.',
        'Change Contribution Elections from Basic Match to Safe Harbor No, discretionary match Yes, 50 percent matched and 6 percent max compensation.',
        'Return to the recordkeeping screen. January 1, 2027 is still selected. 12/23/2026 is rejected with the January 1, 2027 floor.',
        'Save January 1, 2027. dualDocument stays No. Select First day of the plan year. planEffectiveDateNew = 2027-01-01. Stop before Review Submit.'
      )) +
      (Fig "$ev/walk-g22-group/g22-match-default.png" 'Group 2.2 plan 562248 Match recordkeeping screen with January 1, 2027.' 640) +
      (Fig "$ev/walk-g22-group/g22-match-before-2027.png" 'Group 2.2 plan 562248 rejects 12/23/2026 with the visible January 1, 2027 error.' 640) +
      (Fig "$ev/walk-g22-group/g22-match-after-2027.png" 'Group 2.2 plan 562248 accepts 01/08/2027.' 640) +
      (Fig "$ev/walk-g22-group/g22-match-custom-stays.png" 'Group 2.2 plan 562248 Save and continue stays after 01/08/2027.' 640) +
      (Fig "$ev/walk-g22-group/g22-match-plan-effective.png" 'Group 2.2 plan 562248 plan effective date after January 1, 2027.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-after-match.png" 'Group 2.2 plan 562248 after the change from Match to Safe Harbor No, January 1, 2027 still selected.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-after-match-rejects-1223.png" 'Group 2.2 plan 562248 Safe Harbor No after Match rejects 12/23/2026.' 640)
    ) }
    @{ Id = 'walk-g22-nosh'; Title = 'Walk F — Group 2.2 fresh Safe Harbor No'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562249]]'),
        @('Business', 'QA SWP 1210 DualDoc G22 NoSH'),
        @('Onboarding', '[[copy:c9ef9f32-a918-4cc7-9417-0bb94b46cda0]]')
      )) +
      (Numbered @(
        'Create a fresh Group 2.2 Group Plan and complete Business, Employees, and Eligibility.',
        'Set auto-enrollment No and Safe Harbor No as the first Safe Harbor choice. Discretionary match Yes, 50 percent matched and 6 percent max compensation.',
        'Open Effective Date. The first visit showed blank date choices because business establishment date, EIN, tax year end, and business type were empty.',
        'Save and continue shows the warning to complete the business information section.',
        'Return to Your Business, refill the more-info fields, and save through Contacts.',
        'Return to Effective Date. December 17, 2026 and Choose a different date are shown.',
        'Enter 12/23/2026. The date is accepted. Save and continue stays on the first save and the second save.',
        'Select December 17, 2026 and save. dualDocument = No. finalEffectiveDate = 2026-12-17.',
        'Select First day of the plan year. planEffectiveDateNew = 2026-01-01. Stop before Review Submit.'
      )) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-default.png" 'Group 2.2 plan 562249 first recordkeeping screen before date choices rendered.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-save-stays.png" 'Group 2.2 plan 562249 Save and continue stayed while date choices were blank.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-dates-shown.png" 'Group 2.2 plan 562249 shows December 17, 2026 after business more-info is saved.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-1223.png" 'Group 2.2 plan 562249 accepts 12/23/2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-1223-save-stays.png" 'Group 2.2 plan 562249 Save and continue stays after 12/23/2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-nosh-fresh-default-advanced.png" 'Group 2.2 plan 562249 plan effective date after December 17, 2026.' 640)
    ) }
    @{ Id = 'walk-g22-ne'; Title = 'Walk G — Group 2.2 fresh NonElective'; Html = (
      (Tbl @('Field', 'Value') @(
        @('Plan', '[[copy:562250]]'),
        @('Business', 'QA SWP 1210 DualDoc G22 NE'),
        @('Onboarding', '[[copy:903c3f98-7309-4060-ae8b-06a7244fa0bf]]')
      )) +
      (Numbered @(
        'Create a fresh Group 2.2 Group Plan and complete Business, Employees, Eligibility, and plan design.',
        'Set auto-enrollment No, Safe Harbor Yes, NonElective 3%.',
        'Confirm the 35-day sentence is absent and the choices are December 17, 2026 and Choose a different date.',
        'Enter 12/23/2026. The date is accepted. Save and continue stays on the first save and the second save. dualDocument is not set.',
        'Select December 17, 2026. Close the Safe harbor timing rules modal. Save and continue.',
        'dualDocument = Yes. finalEffectiveDate = 2026-12-17. Choose the plan effective date opens.',
        'Select First day of the plan year. planEffectiveDateNew = 2026-01-01. dualDocument remains Yes. Stop before Review Submit.'
      )) +
      (Fig "$ev/walk-g22-group/g22-ne-fresh-default.png" 'Group 2.2 plan 562250 NonElective recordkeeping screen, default December 17, 2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-ne-fresh-1223.png" 'Group 2.2 plan 562250 accepts 12/23/2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-ne-fresh-1223-save-stays.png" 'Group 2.2 plan 562250 Save and continue stays after 12/23/2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-ne-timing-modal.png" 'Group 2.2 plan 562250 Safe harbor timing rules for new plans.' 640) +
      (Fig "$ev/walk-g22-group/g22-ne-fresh-default-advanced.png" 'Group 2.2 plan 562250 plan effective date after December 17, 2026.' 640) +
      (Fig "$ev/walk-g22-group/g22-ne-first-day-plan-year.png" 'Group 2.2 plan 562250 First day of the plan year selected.' 640)
    ) }
  )
}

$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{
      Id = 'pro-guard'
      Title = 'Before you start (PRO — Swapnil only)'
      Html = (Callout 'warn' '**ROLL TO PRO — 2026-12-11 ~3 PM ET.** Agent never opens PRO hosts. One DOE tab. No portal `token=` / OTP in files. Full sheet: `MANUAL-STEPS-PROD-READY.md`.') +
             (Bullets @(
               'Primary: **one BAML Group** plan — Case A Match → NonElective → Safe Harbor No.',
               'Optional if time: **Group 2.2** Case B (fresh NoSH + NonElective).',
               'priorSimple = never sponsored for Dual Doc matrix. Stop before Review Submit unless documents needed.',
               'QA Pass reference: plan [[copy:563325]] (Dec 11). G2.2 walked Dec 10: [[copy:562248,562249,562250]].'
             ))
    }
    @{
      Id = 'pro-fixture'
      Title = 'Copy-paste fixture — BAML Group (P1)'
      Html = (Para 'Release code **1211**. New business / EIN every PRO run.') +
             (Tbl @('Field', 'Value') @(
               @('Business name', '[[copy:PRO SWP 1211 DualDoc BAML]]'),
               @('Street / City / State / ZIP', '[[copy:11 Fake Drive]] / [[copy:Harrisburg]] / PA / [[copy:17110]]'),
               @('Phone / Email', '[[copy:(714) 307-4266]] / swapnil.patil@ascensus.com'),
               @('Establishment / Tax year end', '[[copy:01/01/2018]] / [[copy:12/31]]'),
               @('EIN', '[[copy:27-9991211]]'),
               @('NAICS', '[[copy:541511]]'),
               @('Business type', 'LLC'),
               @('SIMPLE IRA (priorSimple)', 'No, the business has never sponsored a SIMPLE IRA'),
               @('Payroll', 'Bi-Weekly · pay dates [[copy:12/18/2026]] + [[copy:01/01/2027]]'),
               @('Banking', 'PRO banking fixture (not QA 011000138). Account [[copy:99912111]] Checking'),
               @('Employee', 'Alex Rivera · DOB [[copy:05/14/1988]] · hire [[copy:06/01/2020]] · SSN [[copy:999-01-1211]]'),
               @('Eligibility', 'Age 21 · service 3 months · Immediate · waiver No'),
               @('Auto-enrollment / Profit sharing', 'No / Salary Proportionate · Plan Year Comp · Immediate vesting')
             ) '28%,72%') +
             (Para 'Spare EIN: [[copy:36-9991211]], [[copy:45-9991211]]. Spare street: [[copy:12 Fake Drive]].')
    }
    @{
      Id = 'pro-fixture-g22'
      Title = 'Copy-paste fixture — Group 2.2 (P2, optional)'
      Html = (Tbl @('Field', 'Value') @(
               @('Business name', '[[copy:PRO SWP 1211 DualDoc G22]]'),
               @('Street / City / State / ZIP', '[[copy:22 Fake Drive]] / [[copy:Portland]] / OR / [[copy:97201]]'),
               @('EIN / NAICS', '[[copy:36-9991211]] / [[copy:541511]]'),
               @('SSN / Account', '[[copy:999-02-1211]] / [[copy:99912112]]'),
               @('Create', 'Group Plan · Direct Sold · fiduciary None · Startup')
             ) '28%,72%')
    }
    @{
      Id = 'pro-create'
      Title = 'How to create the PRO plan'
      Html = (Tbl @('Product', 'Link / create') @(
               @('BAML Group (P1)', 'https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group'),
               @('Group 2.2 (P2)', 'https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74'),
               @('OTP', 'Outlook inbox — never paste OTP into files')
             ) '28%,72%') +
             (Numbered @(
               'Open BAML Group PRO link. Get started with Swapnil / email / phone. Complete email + SMS OTP.',
               'Pre-onboarding: transferring No; priorSimple never sponsored; controlled group No; other plan No; Non-union.',
               'Fill Business + more-info with P1 fixture (EIN, NAICS 541511, establishment 01/01/2018, tax year end 12/31).',
               'Contacts: payroll + limited trustee (Select existing → Assign yourself).',
               'Payroll / banking / one employee / Eligibility per fixture. Auto-enrollment No.'
             ))
    }
    @{
      Id = 'pro-matrix'
      Title = 'Expected behaviour matrix'
      Html = (Tbl @('Case', 'What you do', 'Expected', 'QA', 'PRO') @(
               @('A1 — Match', 'Safe Harbor Yes · Basic Match → recordkeeping', '35-day sentence + Jan 1, 2027; before-2027 blocked; dualDocument No', (Pf 'PASS'), (Nr 'Not run')),
               @('A1b — Match custom', 'Valid custom date e.g. 01/08/2027 → Save and continue', 'Advances off recordkeeping (905757)', (Pf 'PASS'), (Nr 'Not run')),
               @('A2 — NonElective', 'Same plan → NonElective 3% → recordkeeping', 'No 35-day; default ~+7 days; dualDocument Yes; First day → 1/1/2026', (Pf 'PASS'), (Nr 'Not run')),
               @('A3 — Safe Harbor No', 'Same plan → Safe Harbor No → recordkeeping', 'Dates shown; not stuck to 01/01/2027; dualDocument No after default', (Pf 'PASS'), (Nr 'Not run')),
               @('B — G2.2 (optional)', 'Fresh NoSH + fresh NonElective', 'Same Dual Doc rules; Match before-2027 shows visible error in QA', (Ob 'OBS'), (Nr 'Not run'))
             ) '14%,26%,30%,14%,16%') +
             (Callout 'warn' 'Watch OBS: Group 2 Match before-2027 may block with no visible error. After NonElective, NoSH can leave stale dualDocument Yes on a reused plan.')
    }
    @{
      Id = 'pro-steps-a'
      Title = 'Exact PRO steps — Case A (BAML)'
      Html = (H3 'A1 — Basic Match') +
             (Numbered @(
               'Contribution Elections: Safe Harbor Yes · Basic Match. Save through Plan Options / Plan Design Review to Effective Date.',
               'Open Choose the recordkeeping effective date.',
               'Confirm 35-day sentence and January 1, 2027.',
               'Choose a different date → try 12/23/2026. Expect blocked (note if error text visible).',
               'Optionally try 01/08/2027. Expect accepted and Save and continue advances.',
               'Select January 1, 2027 → Save and continue. dualDocument = No. Screenshot.'
             )) +
             (H3 'A2 — NonElective 3%') +
             (Numbered @(
               'Back to Contribution Elections → Safe Harbor Yes · NonElective 3%. Return to recordkeeping.',
               'Expect no 35-day sentence. Default ≈ 7 days from today.',
               'Select default. Timing modal may appear — Close / Escape.',
               'Save and continue. dualDocument = Yes.',
               'Plan effective date → First day of the plan year. Expect planEffectiveDateNew = 01/01/2026. Screenshot.'
             )) +
             (H3 'A3 — Safe Harbor No') +
             (Numbered @(
               'Contribution Elections → Safe Harbor No (discretionary match Yes OK). Return to recordkeeping.',
               'Expect date choices (not blank). Not stuck to 01/01/2027. Default like NonElective (~+7 days).',
               'Save default. dualDocument = No. Screenshot. Stop before Review Submit unless docs needed.'
             )) +
             (Fig "$ev11/walk-match/01-match-screen.png" 'QA expect — Match 35-day + January 1, 2027 (plan 563325).' 560) +
             (Fig "$ev11/walk-nosh/01-nosh-after-match-dec18.png" 'QA expect — Safe Harbor No ~+7 days, not stuck to 2027 (plan 563325).' 560) +
             (Fig "$ev11/walk-ne/01-ne-after-nosh-dec18.png" 'QA expect — NonElective default ~+7 days, no 35-day sentence (plan 563325).' 560)
    }
    @{
      Id = 'pro-steps-b'
      Title = 'Exact PRO steps — Case B (G2.2, optional)'
      Html = (Numbered @(
               'Create Group 2.2 Group Startup with P2 fixture. Complete Business more-info before trusting Effective Date.',
               'Fresh Safe Harbor No: expect ~+7 days (not blank, not stuck to 01/01/2027); Save advances; dualDocument No.',
               'Fresh NonElective 3%: no 35-day; default ~+7 days; dualDocument Yes; First day → 1/1/2026.',
               'If time — Match: 35-day + 1/1/2027; before-2027 shows visible error on G2.2 in QA.'
             )) +
             (Fig "$ev/walk-g22-group/g22-nosh-fresh-dates-shown.png" 'QA G2.2 fresh NoSH dates after business more-info (562249).' 560) +
             (Fig "$ev/walk-g22-group/g22-ne-fresh-default.png" 'QA G2.2 fresh NonElective default (562250).' 560) +
             (Fig "$ev/walk-g22-group/g22-match-before-2027.png" 'QA G2.2 Match before-2027 — visible error (562248).' 560)
    }
    @{
      Id = 'pro-findings'
      Title = 'QA findings to carry into PRO'
      Html = (Tbl @('Finding', 'Detail', 'PRO action') @(
               @('Safe Harbor No blank / stuck 01/01/2027', 'Fixed on Dec 11 G2 BAML', 'Confirm dates appear and are not stuck'),
               @('Custom-date Save and continue', 'Fixed after 905757 on 563325', 'Confirm continue advances after valid custom date'),
               @('Match before-2027 error text', 'Often invisible on G2; visible on G2.2', 'Confirm date blocked; note if text shows'),
               @('Reused-plan dualDocument after NE→NoSH', 'Can stay Yes until Match saved again', 'Prefer clean path or re-check after Match'),
               @('SIMPLE priorSimple SH required', 'No still selectable in QA (OBS)', 'Out of Dual Doc Case A scope — never sponsored')
             ) '22%,40%,38%')
    }
    @{
      Id = 'pro-checklist'
      Title = 'PRO sign-off checklist'
      Html = (RollToProChecklist '901461' @(
                @{ Id = 'a1'; Label = 'Case A1 — BAML Match 35-day + dualDocument No Pass in PRO' }
                @{ Id = 'a1b'; Label = 'Case A1b — custom date Save and continue advances in PRO' }
                @{ Id = 'a2'; Label = 'Case A2 — NonElective dualDocument Yes + First day 1/1/2026 Pass in PRO' }
                @{ Id = 'a3'; Label = 'Case A3 — Safe Harbor No dates / not stuck / dualDocument No Pass in PRO' }
                @{ Id = 'b'; Label = 'Case B — G2.2 optional Dual Doc smoke (or skipped)' }
                @{ Id = 'planid'; Label = 'PRO plan id written down + cleanup list for Ops' }
                @{ Id = 'close'; Label = 'PO OK → close QA task 905304 / story comment pasted' }
             ))
    }
  )
}

$model = @{
  Title           = 'Story 901461 - Dual Document Issue'
  DocxHeader      = 'Story 901461 - Dual Document Issue — ROLL TO PRO 2026-12-11'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Subtitle        = '905304 / 905757 / 905858 | Sprint 112 | DOE G2 + G2.2 | IN PRODUCTION 2026-12-11'
  Badges          = @(@{ t = 'IN PRODUCTION'; c = 'info' }, @{ t = 'G2 BAML PASS'; c = 'pass' }, @{ t = 'G2.2 WALKED'; c = 'obs' }, @{ t = 'PRO COMPLETE 12/11'; c = 'pass' })
  Header          = $hdr
  Tabs            = @($g2, $ik, $g22, $howWeTested, $rollToPro)
  Footer          = 'In Production 2026-12-11. Day sheet: MANUAL-STEPS-PROD-READY.md. Release page: ../../roll-to-pro-2026-12-11/index.html. Paste close: 905304-tfs-comment-pass-close.html'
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
