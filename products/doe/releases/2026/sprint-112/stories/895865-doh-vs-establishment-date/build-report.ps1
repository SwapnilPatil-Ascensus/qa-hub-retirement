# Story 895865 — DOH equals business establishment date. Local only. No TFS.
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

$tfsStory = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895865'
$tfsQa    = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901235'
$tfsDev   = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901230'
$tfsPromo = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901232'
$manual   = 'MANUAL-STEPS-PROD-READY.md'
$hubReport = 'http://qahub.localhost/f/hub/products/doe/releases/2026/sprint-112/stories/895865-doh-vs-establishment-date/895865-DOH-Equals-Establishment-QA-Report.html'

$hdr = ''
$hdr += H3 'Links (TFS · Hub · playbook · evidence)'
$hdr += Para ("<a href=`"$tfsStory`">TFS Story 895865</a> · <a href=`"$tfsQa`">QA task 901235</a> · <a href=`"$tfsDev`">Dev Testing 901230</a> · <a href=`"$tfsPromo`">QA Promotion 901232</a><br>" +
  "<a href=`"$hubReport`">Hub report (this file)</a> · <a href=`"$manual`">PROD-ready manual steps</a> · <a href=`"901235-tfs-comment.html`">Paste-ready ADO comment</a><br>" +
  "Evidence: <a href=`"evidence/qa-g22-group/`">G2.2 Essentials</a> · <a href=`"evidence/qa-g22-rj/`">G2.2 Raymond James</a> · <a href=`"evidence/qa-g22-onedigital/`">G2.2 One Digital</a> · <a href=`"evidence/qa-g2-baml/`">Group 2 BAML</a> · <a href=`"evidence/dev-testing/`">Dev Testing</a> · <a href=`"evidence/teams/`">Teams</a>")

$hdr += Tbl $null @(
  @((V 'Story' 'info'), "<a href=`"$tfsStory`">895865</a> — Allow participant date of hire equal to business establishment date (all products)"),
  @((V 'Tasks' 'info'), "<a href=`"$tfsDev`">Dev Testing 901230</a> (Done) · <a href=`"$tfsQa`">QA Testing 901235</a> (In Progress) · <a href=`"$tfsPromo`">QA Promotion 901232</a> (Done)"),
  @((V 'Rule' 'info'), 'Error <b>only</b> when hire date <b>H &lt; E</b> (business establishment). <b>H = E</b> and <b>H &gt; E</b> allowed. Message: <code>Date of hire cannot be before business establishment date.</code>'),
  @((V 'Where tested' 'info'), 'Sponsor → <b>Employees</b> → Add employee → Employment information → <b>Date of hire</b> vs Business more info → <b>Establishment date</b>.'),
  @((V 'Dates' 'info'), 'E = establishment (Business more info). H = Date of hire (Employees). Ignore birth/pay/effective/eligibility dates for this story.'),
  @((V 'Teams' 'info'), 'Erik Youdal + Ian Macphail: change H&lt;=E → H&lt;E. <a href=`"evidence/teams/03-teams-erik-ian-confirm-H-lt-E.png`">Teams shot</a>.'),
  @((V 'Scope' 'info'), 'Startup / new applications only. AC: all Group 2 and Group 2.2. Three G2.2 Group fiduciary products: Essentials (Newport/None), Raymond James, One Digital 3(38).')
) '16%,84%'

$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Product', 'Plan', 'Path', 'H&lt;E', 'H=E', 'H&gt;E', 'Overall') @(
  @('G2.2 Essentials Group', '551242', 'Direct Sold · None · Startup', (Pf 'Pass'), (Pf 'Pass'), (Pf 'Pass'), (Pf 'Pass')),
  @('G2.2 Raymond James', '—', 'Advisor Sold · Fee Based · RJ · Startup', (Nr 'Pending'), (Nr 'Pending'), (Nr 'Pending'), (Nr 'Pending')),
  @('G2.2 One Digital 3(38)', '—', 'Advisor Sold · Fee Based · One Digital · Startup', (Nr 'Pending'), (Nr 'Pending'), (Nr 'Pending'), (Nr 'Pending')),
  @('G2.2 IK CoPilot', '551240', 'Advisor Sold Fee Based', (Ob 'N/A'), (Ob 'N/A'), (Ob 'N/A'), (Ob 'No hire-date screen')),
  @('Group 2 BAML Group', '551283', 'BAML initialize Group · Startup', (Pf 'Pass'), (Pf 'Pass'), (Pf 'Pass'), (Pf 'Pass'))
) '20%,10%,24%,10%,10%,10%,16%'

$hdr += H3 'PROD / QA playbook (short)'
$hdr += Para 'Full detail with Sales Portal selections, email subjects, advisor→sponsor handoff, and test-data patterns: <b><a href="MANUAL-STEPS-PROD-READY.md">MANUAL-STEPS-PROD-READY.md</a></b> (repeat the same steps in PRO on checkout day — Swapnil only opens PRO).'
$hdr += Numbered @(
  '<b>Sales Portal</b> (QA: Dynamic:Ascensus) → Group Plan → Advisor Sold → Fee Based → fiduciary <b>Newport</b> / <b>Raymond James</b> / <b>One Digital 3(38)</b> → Startup → turnover/seasonal/3(16) = No → CRD 6249274 (retype email after lookup) → unique business name → <b>Generate welcome email</b>.',
  'Open start mail → <b>Get started</b> → Advisor OTP → advisor spine (+ DocuSign if Fee Based) → sponsor start mail.',
  'Sponsor: Business more info → set <b>E</b> (screenshot) → Contacts/Payroll → Employees → Enter manually.',
  'On Date of hire: H=E−1 (error shot) · H=E (allow shot) · H=E+1 (allow shot). Stop before Review Submit unless told. Log plan in PLAN-LEDGER. Do not reuse Not final.'
)

function MakeG22 {
  $trace = Tbl @('Run', 'Product', 'Sales Portal path', 'Plan', 'Onboarding', 'Result') @(
    @('G22-GRP-01', 'Essentials Group', 'Direct Sold · None · Startup', '551242', '451930dd-…', (Pf 'Pass')),
    @('G22-RJ-01', 'Raymond James', 'Advisor Sold · Fee Based · RJ · Startup', '—', '—', (Nr 'Pending')),
    @('G22-OD-01', 'One Digital 3(38)', 'Advisor Sold · Fee Based · One Digital · Startup', '—', '—', (Nr 'Pending')),
    @('G22-IK-01', 'IK CoPilot', 'Advisor Sold · Fee Based · Startup', '551240', 'a2a0b225-…', (Ob 'No hire-date screen'))
  ) '10%,16%,28%,10%,16%,20%'

  $verdict = Tbl @('Check', 'Expected', 'Actual (551242 Essentials)', 'Status') @(
    @('H = E − 1 day', 'Error: Date of hire cannot be before business establishment date.', '12/01/2026 → exact red message', (Pf 'Pass')),
    @('H = E', 'No hire-date error', '12/02/2026 → no hire-date error', (Pf 'Pass')),
    @('H = E + 1 day', 'No hire-date error', '12/03/2026 → no hire-date error', (Pf 'Pass')),
    @('E / model alignment', 'UI day = businessEstablishmentDate / hiddenEstablishmentDate', 'UI 12/02/2026; model 2026-12-02', (Pf 'Pass'))
  ) '18%,32%,32%,18%'

  $fixture = Tbl @('Role', 'Value on 551242', 'Notes') @(
    @('Business', 'QA SWP 1207 DOH Group', 'Unique per run'),
    @('ADDR', '991 Hire Date Way, Harrisburg PA 17110', 'New ADDR each plan'),
    @('EIN', '72-8891322', 'Do not reuse'),
    @('E (establishment)', '12/02/2026', 'Business more info'),
    @('H &lt; E / H = E / H &gt; E', '12/01 · 12/02 · 12/03', 'Employees modal only')
  ) '22%,28%,50%'

  $steps = Numbered @(
    'Open Sales Portal QA (`Open-QaApp.ps1 -Group 2.2 -App SalesPortal`). Sign in if Unqork SSO prompts (Swapnil).',
    'For Essentials Direct Sold smoke: Group Plan → Direct Sold → fiduciary None → Startup → Generate (or open existing) → reach sponsor Employees.',
    'For advisor Group products: Group Plan → Advisor Sold → Fee Based → Newport / Raymond James / One Digital 3(38) → Startup → No/No/No → CRD 6249274 → retype swapnil.patil@ascensus.com → business name → Generate welcome email.',
    'Advisor start mail → Get started → phone (714) 307-4266 → OTPs (chat only) → Dealer CRD ≠ advisor (7310482) → fees/DocuSign as required → sponsor mail.',
    'Sponsor: set establishment <b>E</b> on Business more info (screenshot 00). Employees → Date of hire tests (screenshots 01–03).',
    'See MANUAL-STEPS-PROD-READY.md for the PROD-repeatable version of every selection.'
  )

  $gallery = ''
  $gallery += Fig 'evidence/qa-g22-group/01-doh-before-establishment-error.png' 'G2.2 Essentials 551242: H=12/01 (before E=12/02) — error.' 720
  $gallery += Fig 'evidence/qa-g22-group/02-doh-equals-establishment-allowed.png' 'G2.2 Essentials 551242: H=12/02 equals E — allowed.' 720
  $gallery += Fig 'evidence/qa-g22-group/03-doh-after-establishment-allowed.png' 'G2.2 Essentials 551242: H=12/03 after E — allowed.' 720
  $gallery += Fig 'evidence/dev-testing/01-tfs-comment-doh-before-error.png' 'Dev Testing 901230 (DEVX): before = error.' 720
  $gallery += Fig 'evidence/dev-testing/02-tfs-comment-doh-equals-allowed.png' 'Dev Testing 901230 (DEVX): equal = allowed.' 720
  $gallery += Fig 'evidence/teams/03-teams-erik-ian-confirm-H-lt-E.png' 'Teams: Erik + Ian confirm H&lt;E.' 720
  if (Test-Path (Join-Path $story 'evidence/qa-g22-rj/00-sales-portal-filled-rj.png')) {
    $gallery += Fig 'evidence/qa-g22-rj/00-sales-portal-filled-rj.png' 'Sales Portal filled for Raymond James Advisor Sold (email generate in progress / pending Outlook).' 720
  }

  @(
    @{ Id = 's1'; Title = '1 Traceability'; Html = $trace },
    @{ Id = 's2'; Title = '2 Execution verdict'; Html = $verdict },
    @{ Id = 's3'; Title = '3 Date fixture'; Html = $fixture },
    @{ Id = 's4'; Title = '4 Rule (Teams / AC)'; Html = (Para 'Error only when participantDOH &lt; businessEstablishmentDate. Equal and after allowed. Message text unchanged for the before case.') },
    @{ Id = 's5'; Title = '5 Manual steps (detail)'; Html = $steps },
    @{ Id = 's6'; Title = '6 PROD-ready playbook'; Html = (Para 'Open <a href="MANUAL-STEPS-PROD-READY.md">MANUAL-STEPS-PROD-READY.md</a> — Sales Portal cascade, email subjects, advisor→sponsor, where E and H are entered, evidence file names.') },
    @{ Id = 's11'; Title = '11 Evidence gallery'; Html = $gallery },
    @{ Id = 's12'; Title = '12 Links'; Html = (Para "<a href=`"$tfsStory`">895865</a> · <a href=`"$tfsQa`">901235</a> · run-log.md · test-cases.md · observations.md") }
  )
}

function MakeG2 {
  $trace = Tbl @('Run', 'Product', 'Entry', 'Plan', 'Onboarding', 'Result') @(
    @('G2-BAML-01', 'BAML Group Startup', 'secure-qa …/baml/initialize?plandesigntype=group', '551283', '81c1589f-…', (Pf 'Pass')),
    @('G2-SB-01', 'ShareBuilder SoloK Plus Startup', 'partner-site → SoloK Plus', '—', '—', (Nr 'Optional / not required once BAML Group Pass'))
  ) '10%,18%,28%,10%,16%,18%'
  $verdict = Tbl @('Check', 'Expected', 'Actual (551283 BAML Group)', 'Status') @(
    @('H = E − 1 day', 'Error: Date of hire cannot be before business establishment date.', '12/01/2026 → exact red message', (Pf 'Pass')),
    @('H = E', 'No hire-date error', '12/02/2026 → no hire-date error', (Pf 'Pass')),
    @('H = E + 1 day', 'No hire-date error', '12/03/2026 → no hire-date error', (Pf 'Pass')),
    @('E / model alignment', 'UI day = businessEstablishmentDate / hiddenEstablishmentDate', 'UI 12/02/2026; model 2026-12-02', (Pf 'Pass'))
  ) '18%,32%,32%,18%'
  $fixture = Tbl @('Role', 'Value on 551283', 'Notes') @(
    @('Business', 'QA Hub DOH G2 BAML LLC', 'Unique per run'),
    @('ADDR', '100 Merrill Way, Charlotte NC 28202', 'New ADDR each plan'),
    @('EIN', '72-8891330', 'Do not reuse'),
    @('E (establishment)', '12/02/2026', 'Tell us more about the business'),
    @('H &lt; E / H = E / H &gt; E', '12/01 · 12/02 · 12/03', 'Employees modal only')
  ) '22%,28%,50%'
  $cases = Tbl @('Case', 'Scenario', 'Expected', 'Result') @(
    @('TC-895865-009', 'H = E on Group 2 Startup', 'Allowed', (Pf 'Pass')),
    @('TC-895865-010', 'H &lt; E on Group 2 Startup', 'Error message', (Pf 'Pass')),
    @('TC-895865-011', 'H &gt; E on Group 2 Startup', 'Allowed', (Pf 'Pass'))
  ) '16%,34%,30%,20%'
  $steps = Numbered @(
    'QA: `Open-QaApp.ps1 -Group 2 -App BamlGroup` → landing → phone OTP → pre-onboarding: Transferring = No; SIMPLE IRA = never sponsored; related groups No / No / Non-union.',
    "Welcome -> Let's get started -> Your Business (name/address) -> Tell us more: set E (screenshot 00) + EIN/NAICS/type.",
    'Skip Contacts / Payroll / Banking as needed → Business Review Continue → Employees → Enter manually.',
    'Date of hire: H=E−1 (error shot 01) · H=E (allow 02) · H=E+1 (allow 03). Stop before Review Submit. Log plan in PLAN-LEDGER.'
  )
  $gallery = ''
  $gallery += Fig 'evidence/qa-g2-baml/00-establishment-date-E.png' 'G2 BAML 551283: Establishment E=12/02/2026 (Business more info).' 720
  $gallery += Fig 'evidence/qa-g2-baml/01-doh-before-establishment-error.png' 'G2 BAML 551283: H=12/01 before E — error.' 720
  $gallery += Fig 'evidence/qa-g2-baml/02-doh-equals-establishment-allowed.png' 'G2 BAML 551283: H=12/02 equals E — allowed.' 720
  $gallery += Fig 'evidence/qa-g2-baml/03-doh-after-establishment-allowed.png' 'G2 BAML 551283: H=12/03 after E — allowed.' 720
  @(
    @{ Id = 's1'; Title = '1 Traceability'; Html = $trace },
    @{ Id = 's2'; Title = '2 Execution verdict'; Html = $verdict },
    @{ Id = 's3'; Title = '3 Date fixture'; Html = $fixture },
    @{ Id = 's7'; Title = '7 Test cases'; Html = $cases },
    @{ Id = 's8'; Title = '8 Manual steps'; Html = $steps },
    @{ Id = 's6'; Title = '6 PROD-ready playbook'; Html = (Para '<a href="MANUAL-STEPS-PROD-READY.md">MANUAL-STEPS-PROD-READY.md</a> section B — Group 2 Startup.') },
    @{ Id = 's11'; Title = '11 Evidence gallery'; Html = $gallery }
  )
}

$commentHtml = Get-Content (Join-Path $story '901235-tfs-comment.html') -Raw

$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{
      Id = 'setup'
      Title = 'Setup'
      Html = (Bullets @(
                'Environment: **QA only**. Full playbook: ``MANUAL-STEPS-PROD-READY.md``.',
                'Rule: error **only** when hire date **H &lt; E**. **H = E** and **H &gt; E** allowed.',
                'E = Business → more info → establishment date. H = Employees → Add employee → Date of hire.',
                'Fixture used in QA: **E = 12/02/2026**; H = 12/01 (fail) / 12/02 (pass) / 12/03 (pass).',
                'Startup / new applications only. No portal tokens stored.'
             ))
    }
    @{
      Id = 'walk-g22'
      Title = 'Walk A — Group 2.2 Essentials (plan 551242)'
      Html = (Tbl @('Field','Value') @(
                @('Plan', '[[copy:551242]]'),
                @('Path', 'G2.2 Sales Portal / Direct Sold smoke → sponsor Employees')
             )) +
             (Numbered @(
               'Create Startup Group plan; on Business more info set **E = 12/02/2026**.',
               'Employees → Add employee → try **H = 12/01** → expect hire-date error.',
               'Set **H = 12/02** (equals E) → no hire-date error.',
               'Set **H = 12/03** (after E) → no hire-date error.'
             )) +
             (Fig 'evidence/qa-g22-group/01-doh-before-establishment-error.png' 'Walk A: H before E — error.' 720) +
             (Fig 'evidence/qa-g22-group/02-doh-equals-establishment-allowed.png' 'Walk A: H equals E — allowed.' 720) +
             (Fig 'evidence/qa-g22-group/03-doh-after-establishment-allowed.png' 'Walk A: H after E — allowed.' 720)
    }
    @{
      Id = 'walk-g2'
      Title = 'Walk B — Group 2 BAML (plan 551283)'
      Html = (Tbl @('Field','Value') @(
                @('Plan', '[[copy:551283]]'),
                @('Path', 'BAML Group Startup → Business E → Employees H')
             )) +
             (Numbered @(
               'BAML Group Startup; set establishment **E = 12/02/2026**.',
               'Repeat H &lt; E / H = E / H &gt; E on Employees — same expected outcomes as Walk A.'
             )) +
             (Fig 'evidence/qa-g2-baml/00-establishment-date-E.png' 'Walk B: establishment E set.' 720) +
             (Fig 'evidence/qa-g2-baml/01-doh-before-establishment-error.png' 'Walk B: H before E — error.' 720) +
             (Fig 'evidence/qa-g2-baml/02-doh-equals-establishment-allowed.png' 'Walk B: H equals E — allowed.' 720) +
             (Fig 'evidence/qa-g2-baml/03-doh-after-establishment-allowed.png' 'Walk B: H after E — allowed.' 720)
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
      Html = (Callout 'warn' '**ROLL TO PRO — manual.** Agent never opens PRO. Follow ``MANUAL-STEPS-PROD-READY.md``. One DOE tab. No tokens/OTP in files.') +
             (Bullets @(
               'QA Pass: G2.2 Essentials 551242 + G2 BAML 551283.',
               'Still pending in QA (optional PRO smoke if time): G2.2 Raymond James + One Digital Advisor Sold.',
               'Startup only — do not use Transfer to prove this story.'
             ))
    }
    @{
      Id = 'pro-create'
      Title = 'How to create the PRO plan'
      Html = (Para 'PRO Sales Portal / BAML Group (Swapnil): Startup Group path that reaches sponsor **Employees**. Unique business name. Set **E** on Business more info, then test **H** on Employees.') +
             (Tbl @('Product','Create') @(
               @('G2.2 Essentials', 'Group Plan · Newport or Direct Sold None · Startup'),
               @('G2 BAML', 'BAML Group initialize / Startup'),
               @('G2.2 RJ / One Digital', 'Optional — same H vs E on Employees if hire-date screen present')
             ) '28%,72%')
    }
    @{
      Id = 'pro-matrix'
      Title = 'Expected behaviour matrix'
      Html = (Tbl @('Case','What you do','Expected','QA','PRO') @(
                @('1 — H &lt; E', 'E fixed; hire = E−1 day', 'Error: Date of hire cannot be before business establishment date', (Pf 'PASS'), (Nr 'Not run')),
                @('2 — H = E', 'hire = same calendar day as E', 'No hire-date error; can continue', (Pf 'PASS'), (Nr 'Not run')),
                @('3 — H &gt; E', 'hire = E+1 day', 'No hire-date error', (Pf 'PASS'), (Nr 'Not run'))
             ) '14%,28%,30%,14%,14%')
    }
    @{
      Id = 'pro-steps'
      Title = 'Exact PRO steps'
      Html = (Numbered @(
               'Create PRO Startup plan → sponsor Business more info → set establishment **E** (write it down).',
               'Employees → Add employee → set hire **H = E − 1** → confirm error message.',
               'Change hire to **H = E** → error clears; save/continue OK.',
               'Change hire to **H = E + 1** → still OK.',
               'Optional: repeat on a second product (BAML or RJ). Do not confuse with birth/pay/effective dates.'
             ))
    }
    @{
      Id = 'pro-checklist'
      Title = 'PRO sign-off checklist'
      Html = (RollToProChecklist '895865' @(
                @{ Id = 'hlt'; Label = 'Case 1 — H &lt; E shows error in PRO' }
                @{ Id = 'heq'; Label = 'Case 2 — H = E allowed in PRO' }
                @{ Id = 'hgt'; Label = 'Case 3 — H &gt; E allowed in PRO' }
                @{ Id = 'g2'; Label = 'Group 2 and/or G2.2 product covered in PRO' }
                @{ Id = 'close'; Label = 'PO OK → close QA task 901235' }
             ))
    }
  )
}

$model = @{
  Title           = 'Story 895865 — DOH equals business establishment date'
  DocxHeader      = 'Story 895865 — DOH equals establishment'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Subtitle        = '901235 QA Testing | Sprint 112 | G2 + G2.2 Startup | ROLL TO PRO ready | Updated 2026-12-09'
  Badges          = @(@{ t = 'ROLL TO PRO'; c = 'info' }, @{ t = 'G2.2 ESSENTIALS PASS'; c = 'pass' }, @{ t = 'G2 BAML PASS'; c = 'pass' }, @{ t = 'RJ / ONE DIGITAL PENDING'; c = 'nr' }, @{ t = 'Startup only'; c = 'info' })
  Header          = $hdr
  Tabs            = @(
    @{ Id = 'G22'; Title = 'Group 2.2 Startup'; Sections = (MakeG22) },
    @{ Id = 'G2';  Title = 'Group 2 Startup';   Sections = (MakeG2) },
    $howWeTested,
    $rollToPro
  )
  Footer          = $commentHtml
}

$a = @{ Model = $model; Dir = $story; Name = '895865-DOH-Equals-Establishment-QA-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

Write-Host "Report written under $story"
