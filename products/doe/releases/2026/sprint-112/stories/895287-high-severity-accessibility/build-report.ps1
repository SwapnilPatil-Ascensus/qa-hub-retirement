# Story 895287 — Fix 2 High Severity Accessibility Issues (AI85 / AI87). Local only. No TFS.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story

$probe = $story
$qaReportLib = $null
for ($i = 0; $i -lt 8; $i++) {
  foreach ($cand in @('templates\QaReport.ps1', 'tools\QaReport.ps1')) {
    $full = Join-Path $probe $cand
    if (Test-Path $full) { $qaReportLib = $full; break }
  }
  if ($qaReportLib) { break }
  $probe = Split-Path -Parent $probe
  if (-not $probe) { break }
}
if (-not $qaReportLib) { throw "Could not find QaReport.ps1" }
. $qaReportLib

function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Fa($t) { V $t 'fail' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }

$tfsStory = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895287'
$tfsQa    = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901682'
$tfsDev   = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901680'
$tfsPromo = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901676'
$tfsPro   = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/903207'
$hubReport = 'http://qahub.localhost/f/hub/products/doe/releases/2026/sprint-112/stories/895287-high-severity-accessibility/895287-High-Severity-Accessibility-QA-Report.html'
$shareFile = 'https://usablenet.sharefile.com/public/share/web-s5f72e42342c54290b2708a85962da0e4'
$appEntry  = 'https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group'
$openApp   = '.\products\doe\Open-QaApp.ps1 -Group 2 -App BamlGroup'

$hdr = ''
$hdr += H3 'Links (TFS · Hub · audit · app)'
$hdr += "<p style=`"margin:4px 0 8px 0;font-size:10pt`">" +
  (Link 'TFS Story 895287' $tfsStory) + ' · ' + (Link 'QA task 901682' $tfsQa) + ' · ' + (Link 'Dev 901680' $tfsDev) + ' · ' + (Link 'QA Promotion 901676' $tfsPromo) + ' · ' + (Link 'PRO promotion task 903207' $tfsPro) + '<br>' +
  (Link 'Hub report (this file)' $hubReport) + ' · ' + (Link 'Paste-ready ADO comment' '901682-tfs-comment.html') + '<br>' +
  'UsableNet overall results: ' + (Link 'ShareFile Detailed + Executive' $shareFile) + '<br>' +
  'QA app entry: ' + (Link 'BAML Group initialize' $appEntry) + ' · <code>' + (Esc $openApp) + '</code></p>'

$hdr += Tbl $null @(
  @((V 'Story' 'info'), @{ t = ((Link '895287' $tfsStory) + ' — Fix 2 High Severity Accessibility Issues (UsableNet WCAG 2.2 AA)'); raw = $true }),
  @((V 'Tasks' 'info'), @{ t = ((Link 'Dev 901680' $tfsDev) + ' (Done · Matheus) · ' + (Link 'QA Promotion 901676' $tfsPromo) + ' (Done · Aashay) · ' + (Link 'QA Testing 901682' $tfsQa) + ' (In Progress · Swapnil) · ' + (Link 'PRO promotion 903207' $tfsPro) + ' (To Do)'); raw = $true }),
  @((V 'What it is' 'info'), 'UsableNet Oct 2026 audit of Group 2 DOE: High-2 / Medium-112 / Low-404. This story only fixes the **2 High** findings: **AI85** and **AI87** (not AI81).'),
  @((V 'Defect' 'info'), 'Header progress bars on `sponsor-plan-onboarding-baml/yourbusiness` used `role="progressbar"` with **no accessible name**. `aria-valuenow/min/max` lived inside a CSS style block so the browser ignored them. WCAG **1.3.1 Info and Relationships**.'),
  @((V 'Fix' 'info'), 'Progress Bar library module: AI85 `.progress-bar-po` → `aria-labelledby="plan-onboarding-title"` + value attrs; AI87 `.progress-bar-rs` → `aria-labelledby="review-sign-title"` + value attrs. Titles carry matching ids.'),
  @((V 'Where to test' 'info'), 'Group 2 BAML (preferred) or any flow that loads the Progress Bar library on **Your Business**. Look at the header labels **Plan onboarding** and **Review & Sign**.'),
  @((V 'QA verdict' 'pass'), '**PASS** on plan **553430** (BAML Group). Live DOM on retsupport-qax matches Matheus fix. Stopped on Your Business (Not final — do not reuse).')
) '16%,84%'

$hdr += H3 'What I need to do'
$hdr += '<ol style="margin:2px 0 8px 0;font-size:10pt">' +
  '<li style="margin-bottom:3px"><b>PASS in QA.</b> AI85 and AI87 progress bars now expose accessible names and aria values on Your Business.</li>' +
  '<li style="margin-bottom:3px">Paste ' + (Link '901682-tfs-comment.html' '901682-tfs-comment.html') + ' into ADO when ready (agent does not write TFS).</li>' +
  '<li style="margin-bottom:3px">Matheus / Aashay: confirm PRO promotion task 903207 when QA sign-off is pasted.</li>' +
  '<li style="margin-bottom:3px">Optional: open AQA issue pages if you have UsableNet login (not required for this DOM pass).</li>' +
  '</ol>'

$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Check', 'Plan', 'Expected', 'Actual', 'Overall') @(
  @('AI85 Plan onboarding bar', '553430', 'Accessible name + valuemin/max/now on element', 'aria-labelledby=plan-onboarding-title · name Plan onboarding · 0/100/0', (Pf 'PASS')),
  @('AI87 Review &amp; Sign bar', '553430', 'Accessible name + valuemin/max/now on element', 'aria-labelledby=review-sign-title · name Review &amp; Sign · 0/100/0', (Pf 'PASS'))
) '22%,10%,28%,28%,12%'

function MakeBaml {
  $ids = Para 'Plan [[copy:553430]] · Onboarding [[copy:a97a8b2b-949c-4392-a2cc-d45e611be38c]] · Submission [[copy:6b18612004a2a1493d33cb79]] · Env **retsupport-qax** · Style **baml** · Step **yourbusiness**'

  # Leading comma keeps a 1-row table as a real row (PowerShell otherwise flattens it into one column).
  $trace = Tbl @('Run', 'Product', 'Entry', 'Plan', 'Onboarding', 'Result') @(
    , @('A11Y-01', 'BAML Group Startup', 'secure-qa …/baml/initialize?plandesigntype=group', '553430', 'a97a8b2b-…', (Pf 'PASS'))
  ) '10%,16%,30%,10%,16%,18%'

  $verdict = Tbl @('Check', 'Expected', 'Actual (553430)', 'Status') @(
    @('AI85 · .progress-bar-po', 'role=progressbar with accessible name; aria-valuemin/max/now on element', 'labelledby=plan-onboarding-title → Plan onboarding; valuemin=0 valuemax=100 valuenow=0', (Pf 'PASS')),
    @('AI87 · .progress-bar-rs', 'Same for Review & Sign bar', 'labelledby=review-sign-title → Review & Sign; valuemin=0 valuemax=100 valuenow=0', (Pf 'PASS')),
    @('Title ids present', '#plan-onboarding-title and #review-sign-title exist and match labelledby', 'Both ids present with visible title text', (Pf 'PASS')),
    @('UsableNet High map', 'Story Highs = AI85 + AI87 on Group your business sheet', 'Detailed Report sheet **3 - Group your business** rows severity=high', (Pf 'PASS'))
  ) '18%,32%,32%,18%'

  $howValidated = ''
  $howValidated += Para '**How this was validated (PASS)**'
  $howValidated += Numbered @(
    'Pulled story 895287 + Dev task 901680 (read-only). Matheus documented AI85/AI87 as unnamed progressbars in the Group your business header.',
    'Downloaded UsableNet ShareFile package. Detailed Report xlsx sheet **3 - Group your business** lists AI85 and AI87 as **High** / SC 1.3.1 / Header.',
    'Opened QA BAML Group via `Open-QaApp.ps1 -Group 2 -App BamlGroup` → Get started (email + phone OTP via Get-QaOtp, chat only) → pre-onboarding: Transferring=No; SIMPLE IRA never; Related groups No/No/Non-union → Welcome → Let''s get started.',
    'Landed on `.../sponsor-plan-onboarding-baml/yourbusiness/...`. Queried live DOM for `.progress-bar-po` and `.progress-bar-rs` (DevTools Inspect — see steps below).',
    'Confirmed both bars expose `aria-labelledby`, resolve to visible titles, and carry `aria-valuemin/max/now` on the element (not buried in CSS).',
    'Did **not** need UsableNet AQA login for the QA pass/fail call. Did **not** open PRO. Stopped on Your Business; plan 553430 is Not final — do not reuse.'
  )
  $howValidated += Callout 'info' '**About screenshot 04 (floating green QA validation AI85 + AI87 box):** that box is **not** in the real Merrill app. The agent injected a temporary HTML overlay only for the evidence screenshot. **You do not need that box.** Manual check: right-click the thin progress bar, Inspect, read attributes on `.progress-bar-po` / `.progress-bar-rs`.'
  $howValidated += Callout 'obs' '**Who officially confirms accessibility?** For **this story QA task**, checking that Matheus ARIA attributes are present in QA is the intended sign-off (per Dev notes). A full **UsableNet re-audit / AQA re-run** is a separate partner step if the team wants formal audit closure — you are not expected to run UsableNet yourself. Paste the QA comment; PRO promotion (903207) is still a separate task.'

  $stepsPath = Join-Path $story 'evidence\_manual-steps-fragment.html'
  $steps = [IO.File]::ReadAllText($stepsPath, [Text.Encoding]::UTF8)
  $steps = $steps.Replace('{{OPEN_CMD}}', (Esc $openApp)).Replace('{{APP_LINK}}', (Link $appEntry $appEntry))

  $cases = Tbl @('Case', 'Scenario', 'Expected', 'Result') @(
    @('TC-895287-001', 'AI85 Plan onboarding progressbar has accessible name on Your Business', 'aria-labelledby resolves; values on element', (Pf 'PASS')),
    @('TC-895287-002', 'AI87 Review &amp; Sign progressbar has accessible name on Your Business', 'aria-labelledby resolves; values on element', (Pf 'PASS')),
    @('TC-895287-003', 'Map UsableNet High IDs to Group your business sheet', 'AI85 + AI87 High only for this story', (Pf 'PASS'))
  ) '16%,40%,28%,16%'

  $gallery = ''
  $gallery += Fig 'evidence/01-baml-group-entry-landing.png' '01 — QA entry: BAML Group landing (Get started). How you create the run.' 720
  $gallery += Fig 'evidence/02-usablenet-high-severity-AI85-AI87.png' '02 — UsableNet Detailed Report High rows: AI85 + AI87 on Group your business (SC 1.3.1).' 720
  $gallery += Fig 'evidence/03-yourbusiness-progressbars-highlighted.png' '03 — Your Business header with Plan onboarding / Review &amp; Sign bars highlighted (QA plan 553430).' 720
  $gallery += Fig 'evidence/04-dom-aria-validation-panel-PASS.png' '04 — Evidence overlay the agent added for the screenshot only (not in the real app). Attributes shown = what Inspect should show on .progress-bar-po / .progress-bar-rs → PASS.' 720
  $gallery += Fig 'evidence/05-sharefile-overall-results.png' '05 — UsableNet ShareFile overall results (Detailed Report + Executive Summary).' 720

  $links = "<p style=`"margin:4px 0 8px 0;font-size:10pt`">TFS " + (Link '895287' $tfsStory) + ' · QA ' + (Link '901682' $tfsQa) + ' · Dev ' + (Link '901680' $tfsDev) + '<br>' +
    'App ' + (Link 'BAML Group initialize' $appEntry) + ' · ShareFile ' + (Link 'overall results' $shareFile) + '<br>' +
    'Evidence folder · Detailed_Report_UsableNet.xlsx · Executive_Summary PDF · run-log.md · test-cases.md</p>'

  @(
    @{ Id = 's1';  Title = '1 Traceability'; Html = ($ids + $trace) },
    @{ Id = 's2';  Title = '2 Execution verdict'; Html = $verdict },
    @{ Id = 's3';  Title = '3 How validated (PASS)'; Html = $howValidated },
    @{ Id = 's4';  Title = '4 Manual steps (create + where)'; Html = $steps },
    @{ Id = 's5';  Title = '5 Test cases'; Html = $cases },
    @{ Id = 's6';  Title = '6 Module / deliverables'; Html = (Para 'Module promoted: **Progress Bar** (Library) · Workspace Onboarding > Sponsor Plan Onboarding. Contains contentBeneProgressBarPO + Review & Sign content. Dev notes: source/901680. Promo notes: source/901676.') },
    @{ Id = 's11'; Title = '11 Evidence gallery (5 screenshots)'; Html = $gallery },
    @{ Id = 's12'; Title = '12 Links'; Html = $links }
  )
}

$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{
      Id = 'setup'
      Title = 'Setup'
      Html = (Bullets @(
                'Environment: **QA only** (`retsupport-qax`, style **baml**).',
                'Entry: `Open-QaApp.ps1 -Group 2 -App BamlGroup` or BAML Group initialize link.',
                'Stop on **Your Business** (plan Not final — do not reuse). No PRO. No tokens stored.',
                'UsableNet High map = AI85 + AI87 only for this story.'
             ))
    }
    @{
      Id = 'walk-a'
      Title = 'Walk A — BAML Your Business DOM (plan 553430)'
      Html = (Tbl @('Field','Value') @(
                @('Plan', '[[copy:553430]]'),
                @('Onboarding', '[[copy:a97a8b2b-949c-4392-a2cc-d45e611be38c]]'),
                @('Step', 'sponsor-plan-onboarding-baml / yourbusiness')
             )) +
             (Numbered @(
               'Open BAML Group → Get started → OTP → Transferring=No / SIMPLE IRA never / Related groups No → Welcome → Let''s get started.',
               'Land on Your Business. Inspect `.progress-bar-po` (Plan onboarding) and `.progress-bar-rs` (Review & Sign).',
               '**Expect AI85:** `aria-labelledby=plan-onboarding-title` + valuemin/max/now on the element.',
               '**Expect AI87:** `aria-labelledby=review-sign-title` + valuemin/max/now on the element.',
               'Stop — do not need full Complete for this story.'
             )) +
             (Fig 'evidence/01-baml-group-entry-landing.png' 'Walk A: BAML Group landing.' 720) +
             (Fig 'evidence/03-yourbusiness-progressbars-highlighted.png' 'Walk A: Your Business progress bars.' 720) +
             (Fig 'evidence/04-dom-aria-validation-panel-PASS.png' 'Walk A: DOM attrs PASS (overlay is evidence-only).' 720)
    }
    @{
      Id = 'walk-map'
      Title = 'Walk B — UsableNet High ID map'
      Html = (Numbered @(
               'Open ShareFile Detailed Report → sheet **3 - Group your business**.',
               'Confirm High rows are **AI85** and **AI87** (SC 1.3.1 Header) — the only Highs in this story.'
             )) +
             (Fig 'evidence/02-usablenet-high-severity-AI85-AI87.png' 'Walk B: UsableNet High AI85 + AI87.' 720) +
             (Fig 'evidence/05-sharefile-overall-results.png' 'Walk B: ShareFile overall results.' 720)
    }
  )
}

$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{
      Id = 'pro-guard'
      Title = 'Before you start (PRO — Swapnil only)'
      Html = (Callout 'warn' '**ROLL TO PRO — manual.** Agent never opens PRO. PRO promotion task **903207** is separate. One DOE tab. No tokens in files.') +
             (Bullets @(
               'QA Pass on plan 553430 (Your Business DOM).',
               'You only need Inspect on the two header progress bars — not a UsableNet re-audit unless the team asks.'
             ))
    }
    @{
      Id = 'pro-create'
      Title = 'How to create the PRO check'
      Html = (Para 'PRO BAML Group (or any Group 2 flow that loads the Progress Bar library on **Your Business**).') +
             (Numbered @(
               'Open PRO BAML Group initialize → Get started → reach **Your Business**.',
               'Right-click the thin **Plan onboarding** bar → Inspect → `.progress-bar-po`.',
               'Inspect **Review & Sign** bar → `.progress-bar-rs`.',
               'Stop on Your Business unless release checkout needs more.'
             ))
    }
    @{
      Id = 'pro-matrix'
      Title = 'Expected behaviour matrix'
      Html = (Tbl @('Case','What you do','Expected','QA','PRO') @(
                @('1 — AI85', 'Inspect .progress-bar-po', 'aria-labelledby=plan-onboarding-title + valuemin/max/now', (Pf 'PASS'), (Nr 'Not run')),
                @('2 — AI87', 'Inspect .progress-bar-rs', 'aria-labelledby=review-sign-title + valuemin/max/now', (Pf 'PASS'), (Nr 'Not run'))
             ) '14%,26%,34%,13%,13%')
    }
    @{
      Id = 'pro-steps'
      Title = 'Exact PRO steps'
      Html = (Numbered @(
               'Create / open PRO BAML Group → land on Your Business.',
               'Inspect `.progress-bar-po` — must resolve accessible name **Plan onboarding** and expose aria values on the element (not only in CSS).',
               'Inspect `.progress-bar-rs` — same for **Review & Sign**.',
               '**Pass if** both match Matheus fix. **Fail if** role=progressbar with no name or values missing on the element.'
             ))
    }
    @{
      Id = 'pro-checklist'
      Title = 'PRO sign-off checklist'
      Html = (RollToProChecklist '895287' @(
                @{ Id = 'ai85'; Label = 'AI85 Plan onboarding bar Pass in PRO' }
                @{ Id = 'ai87'; Label = 'AI87 Review & Sign bar Pass in PRO' }
                @{ Id = 'promo'; Label = 'PRO promotion task 903207 acknowledged' }
                @{ Id = 'close'; Label = 'PO OK → close QA task 901682' }
             ))
    }
  )
}

$model = @{
  Title           = 'Story 895287 - High Severity Accessibility (AI85 / AI87)'
  DocxHeader      = 'Story 895287 - High Severity Accessibility'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Subtitle        = '901682 QA Testing | Sprint 112 | Group 2 DOE / BAML | ROLL TO PRO ready | Run 2026-12-08'
  Badges          = @(
    @{ t = 'ROLL TO PRO'; c = 'info' },
    @{ t = 'PASS'; c = 'pass' },
    @{ t = 'AI85 PASS'; c = 'pass' },
    @{ t = 'AI87 PASS'; c = 'pass' },
    @{ t = 'QA ONLY'; c = 'info' }
  )
  Header          = $hdr
  Tabs            = @(
    @{ Id = 'BAML'; Title = 'Group 2 BAML Your Business'; Sections = (MakeBaml) },
    $howWeTested,
    $rollToPro
  )
  Footer          = ("<details class=`"card`"><summary>Paste-ready TFS comment (draft only, not posted)</summary>" + (Get-Content (Join-Path $story '901682-tfs-comment.html') -Raw -Encoding UTF8 -ErrorAction SilentlyContinue) + "</details>")
}

$a = @{ Model = $model; Dir = $story; Name = '895287-High-Severity-Accessibility-QA-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

$p = $story
for ($i = 0; $i -lt 8; $i++) {
  $homeGen = Join-Path $p 'templates\Build-StoriesHome.ps1'
  if (Test-Path $homeGen) {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $homeGen | Out-Null
    break
  }
  $p = Split-Path -Parent $p
  if (-not $p) { break }
}
