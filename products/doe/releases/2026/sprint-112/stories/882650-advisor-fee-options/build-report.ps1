# Story 882650 — CURRENT QA report (slim). Prior full-history generator archived under archive/report-pre-current-2026-12-08/.
# Run:  .\build-report.ps1            (HTML + docx)
#       .\build-report.ps1 -NoDocx    (HTML only)
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story
$probe = $story
$qaReportLib = $null
for ($i = 0; $i -lt 10; $i++) {
  $full = Join-Path $probe 'templates\QaReport.ps1'
  if (Test-Path $full) { $qaReportLib = $full; break }
  $probe = Split-Path -Parent $probe
  if (-not $probe) { break }
}
if (-not $qaReportLib) { throw "Could not find templates\QaReport.ps1" }
. $qaReportLib

$TFS = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/'
$TODAY = '2026-12-10'
$PRO_DAY = '2026-12-10'
$PRO_PORTAL = 'https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74'
function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Fa($t) { V $t 'fail' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }
function Nf($t) { V $t 'info' }
function Bf($t) { V $t 'old' }
function Af($t) { V $t 'new' }
function Pr($t) { V $t 'prod' }

function PdfTable([string]$folder, [string[]]$want) {
  $rows = @()
  $dir = Join-Path 'pdf-library' $folder
  foreach ($name in $want) {
    $f = Get-Item (Join-Path $dir $name) -ErrorAction SilentlyContinue
    if (-not $f) { continue }
    $role = switch -Regex ($f.Name) {
      '^1-' { Bf 'BEFORE — old blank template' }
      '^2-' { Af 'AFTER — new blank template (Rev. 9/2026)' }
      '^3-' { Pr 'PRODUCTION 2026-12-03 (old template, merged)' }
      'IK-04|RETEST4-IK' { Pf 'CURRENT QA — IK-04 DocuSign' }
      'GRP-07|RETEST7-GRP' { Pf 'CURRENT QA — GRP-07 DocuSign (Opt2 + Firm EIN PASS)' }
      'GRP-05|RETEST5-GRP' { Pf 'CURRENT QA — GRP-05 DocuSign (Opt2 + Firm EIN PASS)' }
      'GRP-04|RETEST4-GRP' { Ob 'PRIOR QA — GRP-04 DocuSign (Opt2 PASS / EIN FAIL)' }
      'RJ-04|RETEST4-RJ' { Pf 'CURRENT QA — RJ-04 completed email / Cliff twin' }
      default { Nf 'Library PDF' }
    }
    $sha = (Get-FileHash $f.FullName -Algorithm SHA256).Hash.Substring(0, 12)
    $rows += , @("``$($f.Name)``", $role, ('{0:N0} B' -f $f.Length), "``$sha``")
  }
  (Para "Folder: ``pdf-library/$folder/``. Page renders under ``renders/``.") +
  (Tbl @('File', 'Role', 'Size', 'SHA-256 (12)') $rows '48%,28%,10%,14%')
}

# =====================================================================
#  HEADER — CURRENT ONLY
# =====================================================================
$hdr = Tbl $null @(
  @((Nf 'Story'), @{ raw = $true; t = "<a href=`"$($TFS)882650`">882650</a> — Revised Advisor Fee Options (Individual(k), Essentials Group, Raymond James)" }),
  @((Nf 'QA task'), @{ raw = $true; t = "<a href=`"$($TFS)900867`">900867</a> (Swapnil) | Dev <a href=`"$($TFS)900865`">900865</a> | Sprint 112 | <b>QA only</b>" }),
  @((Nf 'Report date'), "$TODAY — **ROLL TO PRO day pack**. CURRENT QA Pass held; locked GRP/RJ Opt2 reconfirmed 2026-12-09."),
  @((Nf 'What this report is'), 'CURRENT QA Pass (IK / GRP / RJ) + Locked sanity + **ROLL TO PRO** for **2026-12-10** advisor-only checkout (download Combined PDF; no sponsor Complete).')
) '16%,84%'

$hdr += H3 'What I need to do'
$hdr += Numbered @(
  "**PRO day ${PRO_DAY}:** Open tab **ROLL TO PRO** — portal link, Dec 10 test data, recreate steps, checklist.",
  'Run **advisor flow only** for IK → Essentials Group → RJ. After each: **Download Combined PDF** → drop in ``evidence/PRO-checkout/``.',
  'Tell agent: *882650 PRO PDFs ready — validate evidence/PRO-checkout* (agent verifies Opt2 + Firm EIN; rebuilds report; drafts TFS — you paste).',
  '**SIGN HERE / dates:** Jodi baseline OK — not a defect.',
  'Day pack: ``TOMORROW-ROLL-TO-PRO-2026-12-10.md`` · playbook ``PRO-FEE-FORM-PAGE-STEPS.md``.'
)

$hdr += H3 'CURRENT verdict at a glance'
$hdr += Tbl @('Form', 'Plan', 'Onboarding', 'Template', 'Opt2 + 0.5%', 'Firm EIN / other', 'Overall') @(
  @('**Individual(k)**', '[[copy:553421]]', '[[copy:1f5f8eab-b474-437a-b265-4111be055c48]]', (Pf 'Rev. 9/2026'), (Pf 'CHECKED'), (Pf 'EIN 728891347'), (Pf 'PASS')),
  @('**Essentials Group**', '[[copy:554532]]', '[[copy:fde662e8-1a78-44af-ab75-bc343c0b3717]]', (Pf 'Rev. 9/2026'), (Pf 'CHECKED'), (Pf 'EIN 728891361 (GRP-07); also GRP-05 728891353'), (Pf 'PASS')),
  @('**Raymond James**', '[[copy:553425]]', '[[copy:9a50c86d-c18f-488a-8490-69871c8e4fa5]]', (Pf 'h.PAI RJ Rev. 9/2026'), (Pf 'CHECKED'), (Pf 'EIN 728891351; Complete available'), (Pf 'PASS'))
) '14%,10%,24%,14%,12%,16%,10%'

$hdr += Callout 'pass' "<b>CURRENT QA held.</b> Opt2 + numeric Firm EIN Pass: IK-04 / GRP-05+07 / RJ-04–05. Locked GRP-08 + RJ-08 Opt2 Pass (2026-12-09). Prior fails under Archive."
$hdr += Callout 'info' "<b>PRO day $PRO_DAY — advisor only.</b> Sales Portal PRO → Opt2 0.50% → Download Combined PDF ×3 → <code>evidence/PRO-checkout/</code> → agent validates. No sponsor Complete required."

$hdr += H3 'Reference sets (every form)'
$hdr += Tbl @('Set', 'Meaning', 'Where') @(
  @((Bf 'BEFORE'), 'Old blank template from the story.', '``pdf-library/<form>/1-REFERENCE-BEFORE_...``'),
  @((Af 'AFTER'), 'New blank template from Dev (Rev. 9/2026).', '``pdf-library/<form>/2-REFERENCE-AFTER_...``'),
  @((Pr 'PRODUCTION'), 'Live PRO output 2026-12-03 on the **old** template (values masked in images).', '``pdf-library/<form>/3-PRODUCTION-...``'),
  @((Nf 'CURRENT QA'), 'What we just produced after the Opt2 fix (DocuSign / email / Cliff).', '``4-`` / ``5-`` / ``6-`` / ``7-QA-RETEST4-...`` in the same folders')
) '14%,46%,40%'

$hdr += H3 'Colour key'
$hdr += Tbl $null @(, @((Pf 'PASS'), (Fa 'FAIL'), (Ob 'OBSERVATION'), (Bf 'BEFORE'), (Af 'AFTER'), (Pr 'PRODUCTION'), (Nf 'INFO')))

$links = Tbl @('What', 'Link') @(
  @('Story / QA task', @{ raw = $true; t = "<a href=`"$($TFS)882650`">882650</a> · <a href=`"$($TFS)900867`">900867</a>" }),
  @('QA Sales Portal', @{ raw = $true; t = '<a href="https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74">retsupport-qax</a>' }),
  @('Cliff QA (EDMS_QA)', @{ raw = $true; t = '<a href="http://cliff.qa.internal.ascensus.com/edms/Main.aspx?DataSource=EDMS_QA">Cliff EDMS_QA</a> — query by Plan ID' }),
  @('Share for Ian/Jodi', '``share-ian-jodi-2026-12-08/``'),
  @('CURRENT compare strips', '``evidence/compare/strip-*-option2-CURRENT.png``'),
  @('Archive (old report)', '``archive/report-pre-current-2026-12-08/``')
) '28%,72%'

# =====================================================================
#  TAB HELPERS
# =====================================================================
function CurrentIds($plan, $onb, $biz, $cliff, $env, $state) {
  Tbl $null @(
    @((Nf 'Plan ID'), "[[copy:$plan]]"),
    @((Nf 'Onboarding ID'), "[[copy:$onb]]"),
    @((Nf 'Business'), $biz),
    @((Nf 'Cliff ADVISOR FEE OPTIONS'), $(if ($cliff) { "[[copy:$cliff]]" } else { 'Search Cliff by Plan ID (plan Not final — DocuSign PDF used)' })),
    @((Nf 'Envelope / channel'), $env),
    @((Nf 'DB state'), $state)
  ) '22%,78%'
}

function TemplateDiff($rows) {
  (Para 'Side-by-side reading of BEFORE vs AFTER. This is what changed on the form itself (not the data merge).') +
  (Tbl @('What changed', 'BEFORE (old)', 'AFTER (new Rev. 9/2026)') $rows '28%,36%,36%')
}

function CompareSection($strip, $pairs, $note) {
  $h = Para 'Stacked strip: BEFORE → AFTER → PRODUCTION (masked) → CURRENT QA. Click images to zoom.'
  if ($note) { $h += $note }
  if (Test-Path $strip) {
    $h += Fig $strip 'CURRENT Option 2 comparison strip (BEFORE / AFTER / PROD / QA).' 900
  }
  foreach ($p in $pairs) {
    if (Test-Path $p.p) { $h += Fig $p.p $p.c 720 }
  }
  $h
}

# ---------- IK ----------
$ikIds = CurrentIds '553421' '1f5f8eab-b474-437a-b265-4111be055c48' 'QA SWP 1208 G22 FeeForm IK4' $null 'DocuSign advisor pre-sign envelope B55824A3…' 'Not final (advisor packet only — enough for Opt2)'
$ikVerdict = Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template footer', 'CP iTags Rev. 9/2026', 'Matches', (Pf 'PASS')),
  @('Option 2 checkbox', 'CHECKED when 0.5% elected', 'CHECKED + 0.5%', (Pf 'PASS')),
  @('Section A merge', 'Firm / EIN / advisor / address', 'Merged (Firm Phone = CRD phone OBS)', (Pf 'PASS')),
  @('SIGN HERE / date', 'Yellow tags / date behaviour', 'Baseline OK (Jodi confirmed)', (Pf 'PASS'))
) '22%,28%,32%,18%'
$ikDiff = TemplateDiff @(
  @('Option 2 calculation', 'Balance-forward / last business day of quarter', 'Average daily balance of the Plan'),
  @('Payment wording', '"a check is issued"', '"payment is issued"'),
  @('Section A labels', 'Required * markers + duplicate EIN/account lines', 'Cleaned Payment Information block'),
  @('Footer', 'CP IPDU Rev. 8/2023 ©2023', 'CP iTags Rev. 9/2026 ©2026')
)
$ikPics = CompareSection 'evidence/compare/strip-IK-option2-CURRENT.png' @(
  @{ p = 'evidence/compare/pair-IK-before-vs-after-p1.png'; c = 'Full page 1: BEFORE (left/old) vs AFTER (right/new).' },
  @{ p = 'evidence/IK-04/03-opt2-checkbox-crop-PASS.png'; c = 'CURRENT IK-04: Option 2 checkbox crop — PASS.' },
  @{ p = 'evidence/IK-04/02-docusign-p1-opt2-checkbox-PASS.png'; c = 'CURRENT IK-04 DocuSign page 1.' }
) (Callout 'pass' 'CURRENT IK-04 closes Defect 1 on Individual(k).')
$ikChan = Tbl @('Channel', 'File', 'Result') @(
  @('DocuSign advisor pre-sign', '``pdf-library/IK-Individual-k/6-QA-RETEST4-IK-04_plan553421_docusign-advisor-presign.pdf``', (Pf 'Opt2 PASS')),
  @('Share copy', '``share-ian-jodi-2026-12-08/IK-04_…_Opt2-PASS.pdf``', (Pf 'Ready')),
  @('Cliff / completed email', 'Not run to Complete (advisor-only)', (Ob 'N/A for this verdict'))
) '22%,55%,23%'
$ikGallery = FigGrid @(
  @{ p = 'evidence/IK-04/01-advisor-fees-opt2-0.5pct.png'; c = 'Fee election UI 0.50%.' },
  @{ p = 'evidence/IK-04/09c-opt2-only.png'; c = 'Opt2 checkbox line.' },
  @{ p = 'evidence/IK-04/08-pdf-render-p1.png'; c = 'Rendered DocuSign page 1.' },
  @{ p = 'evidence/IK-04/10-crop-sectionA.png'; c = 'Section A crop.' }
) 2 420
$ikPdfs = PdfTable 'IK-Individual-k' @(
  '1-REFERENCE-BEFORE_old-template-Rev-8-2023.pdf',
  '2-REFERENCE-AFTER_new-template-Rev-9-2026.pdf',
  '3-PRODUCTION-2026-12-03_old-template-merged.pdf',
  '6-QA-RETEST4-IK-04_plan553421_docusign-advisor-presign.pdf'
)

# ---------- GRP ----------
$grpIds = CurrentIds '554532' 'fde662e8-1a78-44af-ab75-bc343c0b3717' 'QA SWP 1209 G22 FeeForm GRP7 (also GRP-05 plan 553433 PASS)' $null 'DocuSign advisor pre-sign envelope 73312B9A… (GRP-05 was 75DD2673…)' 'Not final (advisor DocuSign — enough for Opt2 + Firm EIN)'
$grpVerdict = Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template footer', 'UFE iTags Rev. 9/2026 (3 pages)', 'Matches', (Pf 'PASS')),
  @('Option 2 checkbox', 'CHECKED + 0.5%', 'CHECKED + 0.5% (GRP-05 + GRP-07)', (Pf 'PASS')),
  @('Plan Name / Plan ID', 'Merged', 'GRP-07: …GRP7 401k / 554532 (GRP-05: 553433)', (Pf 'PASS')),
  @('Firm EIN', 'Numeric digits (not blank / not firm name)', 'GRP-07 `728891361`; GRP-05 `728891353`', (Pf 'PASS')),
  @('Firm Name', 'Dealer / RIA name', 'QA River Dealer', (Pf 'PASS')),
  @('SIGN HERE / date', 'Baseline yellow tags', 'Baseline OK (Jodi confirmed)', (Pf 'PASS'))
) '22%,28%,32%,18%'
$grpDiff = TemplateDiff @(
  @('AFCA / Options 3–4', 'Present on old Group form', 'Removed on Rev. 9/2026'),
  @('Per Capita / Pro Rata sub-boxes', 'Under Opt 1 & 2', 'Removed'),
  @('Option 2 calc', 'Prior balance wording', 'Average daily balance'),
  @('Layout', '4 pages', '3 pages; Section A on page 1')
)
$grpPics = CompareSection 'evidence/compare/strip-GRP-option2-CURRENT.png' @(
  @{ p = 'evidence/compare/pair-GRP-before-vs-after-p1.png'; c = 'Page 1 BEFORE vs AFTER.' },
  @{ p = 'evidence/GRP-05/02-docusign-p1-opt2-PASS-ein-PASS.png'; c = 'CURRENT GRP-05: Opt2 PASS + Firm EIN numeric PASS.' },
  @{ p = 'evidence/GRP-05/10-crop-sectionA.png'; c = 'CURRENT GRP-05 Section A: Firm Name + EIN 728891353.' },
  @{ p = 'evidence/GRP-04/02-docusign-p1-opt2-PASS-ein-FAIL.png'; c = 'PRIOR GRP-04 same evening: Firm EIN still showed firm name (archived).' }
) (Callout 'pass' 'GRP-05 closed name-in-EIN; GRP-07 (2026-12-09) reconfirmed numeric Firm EIN after GRP-06 blank. Prior GRP-04 FAIL retained for history.')
$grpChan = Tbl @('Channel', 'File', 'Result') @(
  @('DocuSign GRP-07 (latest)', '``pdf-library/GRP-Essentials-Group/9-QA-RETEST7-GRP-07_plan554532_docusign-advisor-presign.pdf``', (Pf 'Opt2 + EIN PASS')),
  @('DocuSign GRP-05', '``pdf-library/GRP-Essentials-Group/8-QA-RETEST5-GRP-05_plan553433_docusign-advisor-presign.pdf``', (Pf 'Opt2 + EIN PASS')),
  @('Share copy (GRP-05)', '``share-ian-jodi-2026-12-08/GRP-05_…_Opt2-PASS_FirmEIN-PASS.pdf``', (Pf 'Ready')),
  @('Prior FAIL (history)', '``share-ian-jodi-2026-12-08/prior-GRP-04-FirmEIN-FAIL/``', (Ob 'Archived')),
  @('Cliff', 'Not Complete (advisor-only)', (Ob 'N/A for this verdict'))
) '22%,55%,23%'
$grpGallery = FigGrid @(
  @{ p = 'evidence/GRP-05/02-docusign-p1-opt2-PASS-ein-PASS.png'; c = 'GRP-05 DocuSign p1 Opt2 + EIN PASS.' },
  @{ p = 'evidence/GRP-05/09c-opt2-only.png'; c = 'Opt2 checkbox + 0.5%.' },
  @{ p = 'evidence/GRP-05/12-crop-firm-ein.png'; c = 'GRP-05 Firm EIN crop 728891353.' },
  @{ p = 'evidence/GRP-07/02-review-fee-opt2.png'; c = 'GRP-07 Review: EIN + account bound before Continue.' }
) 2 420
$grpPdfs = PdfTable 'GRP-Essentials-Group' @(
  '1-REFERENCE-BEFORE_old-template-Rev-1-2020.pdf',
  '2-REFERENCE-AFTER_new-template-Rev-9-2026.pdf',
  '3-PRODUCTION-2026-12-03_old-template-merged.pdf',
  '7-QA-RETEST4-GRP-04_plan553422_docusign-advisor-presign.pdf',
  '8-QA-RETEST5-GRP-05_plan553433_docusign-advisor-presign.pdf',
  '9-QA-RETEST7-GRP-07_plan554532_docusign-advisor-presign.pdf'
)

# ---------- RJ ----------
$rjIds = CurrentIds '553425' '9a50c86d-c18f-488a-8490-69871c8e4fa5' 'QA SWP 1208 G22 FeeForm RJ4' '36731602' 'Completed email zip → Advisor_Fee_Option_Form.pdf; envelope 4F2929A5…' 'Complete, 13 docs'
$rjVerdict = Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template footer', 'h.PAI Raymond James iTags Rev. 9/2026', 'Matches', (Pf 'PASS')),
  @('Plan Name / Plan ID', 'Merged', 'QA SWP 1208 G22 FeeForm RJ4 401k / 553425', (Pf 'PASS')),
  @('Option 2 checkbox', 'CHECKED + 0.5%', 'CHECKED + 0.5%', (Pf 'PASS')),
  @('Firm EIN', 'Numeric EIN', '728891351', (Pf 'PASS')),
  @('Section A', 'Firm / advisor / address / phone', 'Merged (CRD No. + Account blank OBS; phone CRD)', (Pf 'PASS')),
  @('Completed email + Cliff', 'Same fee form after Complete', 'Email PDF filed; Cliff Doc 36731602', (Pf 'PASS')),
  @('SIGN HERE / dates', 'Baseline + signed stamps on completed', 'Completed packet signed', (Pf 'PASS'))
) '22%,28%,32%,18%'
$rjDiff = TemplateDiff @(
  @('AFCA wording / Per Capita sub-boxes', 'Present on old RJ', 'Removed on Rev. 9/2026'),
  @('Option 2 calc', 'Prior wording', 'Average daily balance + (pro rata…)'),
  @('Payment wording', '"a check is issued"', '"payment is issued"'),
  @('Footer', 'Prior RJ revision', 'h.PAI Raymond James iTags Rev. 9/2026 ©2026')
)
$rjPics = CompareSection 'evidence/compare/strip-RJ-option2-CURRENT.png' @(
  @{ p = 'evidence/compare/pair-RJ-before-vs-after-p1.png'; c = 'Page 1 BEFORE vs AFTER (what changed on the blank form).' },
  @{ p = 'evidence/RJ-04/09c-opt2-only.png'; c = 'CURRENT RJ-04 completed PDF — Option 2 band.' },
  @{ p = 'evidence/RJ-04/08-pdf-render-p1.png'; c = 'CURRENT RJ-04 completed PDF page 1 (email/Cliff twin).' },
  @{ p = 'evidence/RJ-04/10-crop-sectionA.png'; c = 'CURRENT RJ-04 Section A (numeric Firm EIN).' }
) (Callout 'pass' 'CURRENT RJ-04 closes Opt2 FAIL from RJ-03. Advisor + sponsor Complete.')
$rjChan = Tbl @('Channel', 'File', 'Result') @(
  @('Completed email PDF', '``pdf-library/RJ-Raymond-James/7-QA-RETEST4-RJ-04_plan553425_email-signed.pdf``', (Pf 'Opt2 PASS')),
  @('Share copy', '``share-ian-jodi-2026-12-08/RJ-04_…_Opt2-PASS.pdf``', (Pf 'Ready')),
  @('Zip backup (all completed docs)', '``evidence/RJ-04/completed-docs-backup/``', (Pf 'Filed from Downloads')),
  @('Cliff', 'Plan 553425 · Doc [[copy:36731602]] ADVISOR FEE OPTIONS', (Pf 'Complete'))
) '22%,55%,23%'
$rjGallery = FigGrid @(
  @{ p = 'evidence/RJ-04/01-advisor-fees-opt2-0.5pct.png'; c = 'Fee election UI.' },
  @{ p = 'evidence/RJ-04/09-crop-opt2-checkbox-line.png'; c = 'Opt2 checkbox line.' },
  @{ p = 'evidence/RJ-04/08-pdf-render-p1.png'; c = 'Completed PDF page 1.' },
  @{ p = 'evidence/RJ-04/08-pdf-render-p2.png'; c = 'Completed PDF page 2.' }
) 2 420
$rjPdfs = PdfTable 'RJ-Raymond-James' @(
  '1-REFERENCE-BEFORE_old-template-Rev-7-2023.pdf',
  '2-REFERENCE-AFTER_new-template-Rev-9-2026.pdf',
  '3-PRODUCTION-2026-12-03_old-template-merged.pdf',
  '7-QA-RETEST4-RJ-04_plan553425_email-signed.pdf'
)

function MakeCurrentTab($id, $title, $ids, $verdict, $diff, $chan, $pics, $pdfs, $gallery) {
  @{ Id = $id; Title = $title; Sections = @(
    @{ Id = 's1'; Title = '1 IDs (click to copy)'; Html = $ids },
    @{ Id = 's2'; Title = '2 CURRENT execution verdict'; Html = $verdict },
    @{ Id = 's3'; Title = '3 Template BEFORE → AFTER (what changed)'; Html = $diff },
    @{ Id = 's4'; Title = '4 Output channels (DocuSign / email / Cliff)'; Html = $chan },
    @{ Id = 's5'; Title = '5 Compare images'; Html = $pics },
    @{ Id = 's6'; Title = '6 PDF files (local)'; Html = $pdfs },
    @{ Id = 's7'; Title = '7 CURRENT gallery'; Html = $gallery },
    @{ Id = 's8'; Title = '8 Links'; Html = $links }
  ) }
}

# ---------- ARCHIVE ----------
$archHtml = ''
$archHtml += Callout 'info' 'This tab holds <b>prior</b> runs that found defects and drove the fix. They are not the upload package. Full prior HTML/docx: <code>archive/report-pre-current-2026-12-08/</code>.'
$archHtml += H3 'How the defects moved'
$archHtml += Tbl @('When', 'Run', 'What we saw', 'Disposition') @(
  @('2026-12-03', 'IK-01/02, GRP-01/02, RJ-01/02', 'Opt2 unchecked (IK) or entire form blank (GRP/RJ)', 'Filed as Defects 1 / 3 / 4'),
  @('2026-12-07', 'RJ-03 551284', 'Merge fixed; Opt2 still UNCHECKED', 'Drove Ajay checkbox fix'),
  @('2026-12-07', 'IK-03 551285 / GRP-03 551286', 'Opt2 still UNCHECKED; GRP Firm EIN = name', 'Confirmed pre-fix'),
  @("$TODAY", 'IK-04 / GRP-04 / RJ-04', 'Opt2 CHECKED on all three; GRP-04 EIN still FAIL', 'Drove GRP-05 EIN retest'),
  @("$TODAY evening", 'GRP-05 553433', 'Firm EIN numeric 728891353 + Opt2 CHECKED', 'CURRENT (name-in-EIN closed)'),
  @('2026-12-09', 'GRP-06 553435-ish / GRP-07 554532', 'GRP-06 blank Firm EIN FAIL → GRP-07 careful bind PASS `728891361`', 'CURRENT GRP tab = GRP-07'),
  @('2026-12-09', 'SIGN HERE / dates', 'Yellow tags / date stamps questioned', 'Jodi: baseline OK — not a defect')
) '12%,22%,40%,26%'
$archHtml += H3 'Prior plan IDs (history only)'
$archHtml += Para 'IK: [[copy:550158, 550172, 551285, 553421]] · GRP: [[copy:550163, 550174, 551286, 553422, 553433, 554532]] · RJ: [[copy:550164, 550175, 551284, 553425]]'
$archHtml += H3 'Prior compare strips (failing QA row)'
$archHtml += FigGrid @(
  @{ p = 'evidence/compare/strip-IK-option2.png'; c = 'Archive IK strip (retest 2 FAIL row).' },
  @{ p = 'evidence/compare/strip-RJ-option2.png'; c = 'Archive RJ strip (retest 2 FAIL row).' },
  @{ p = 'evidence/compare/strip-GRP-option2.png'; c = 'Archive GRP strip.' },
  @{ p = 'evidence/RJ-03/09c-opt2-only.png'; c = 'RJ-03 Opt2 UNCHECKED (prior FAIL).' }
) 2 400
$archHtml += H3 'Artifact links'
$archHtml += Tbl @('Artifact', 'Path') @(
  @('Legacy full report HTML', '``archive/report-pre-current-2026-12-08/882650-Advisor-Fee-Options-QA-Report-BEFORE-CURRENT-slim.html``'),
  @('Legacy build script', '``archive/report-pre-current-2026-12-08/build-report-legacy-full-history.ps1``'),
  @('Observations log', '``observations.md``'),
  @('Prior RJ-03 share PDF', '``share-ian-jodi-2026-12-08/prior-RJ-03-Opt2-FAIL/``'),
  @('Prior GRP-04 Firm EIN FAIL PDF', '``share-ian-jodi-2026-12-08/prior-GRP-04-FirmEIN-FAIL/``')
) '30%,70%'
$archHtml += $links

$archTab = @{ Id = 'ARCH'; Title = 'Archive (prior runs)'; Sections = @(
  @{ Id = 's1'; Title = '1 Prior history'; Html = $archHtml }
)}

$howWeTested = @{
  Id = 'steps'
  Title = 'How we tested'
  Sections = @(
    @{
      Id = 'setup'
      Title = 'Setup (all CURRENT walks)'
      Html = (Bullets @(
                'Environment: **QA only** (`retsupport-qax`, `secure-qa`, Cliff `EDMS_QA`). Agent never opens PRO.',
                'Sales Portal: Group 2.2 Ascensus · Advisor Sold · Fee Based · Startup. Advisor CRD `6249274` / Dealer CRD `7310482` (must differ).',
                'Fee path: **Option 2 asset-based 0.50%** on CURRENT IK / GRP / RJ; overnight also covered **Option 1 flat `$2500`** on IK-06.',
                'RIA payment contact: same as dealer — enter Firm EIN + Account (do not skip bind). Phone for sponsor SMS: use CRD `4435644600` (not `717-555-xxxx`).',
                'OTP via `Get-QaOtp.ps1` — show in chat only. Never store portal `token=`, OTP, or `.env`.',
                'Verify on DocuSign Combined PDF (and completed email / Cliff when Complete): Option checkbox + rate, Section A Firm EIN numeric.'
             )) +
             (Para 'Sales Portal QA: ') +
             (Tbl @('Tool','URL / command') @(
               @('Sales Portal QA', @{ raw = $true; t = '<a href="https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74">retsupport-qax Sales Portal</a>' }),
               @('Cliff EDMS_QA', @{ raw = $true; t = '<a href="http://cliff.qa.internal.ascensus.com/edms/Main.aspx?DataSource=EDMS_QA">Cliff EDMS_QA</a>' }),
               @('Open helper', '``.\products\doe\Open-QaApp.ps1 -Group 2.2 -App SalesPortal``')
             ) '22%,78%')
    }
    @{
      Id = 'walk-ik'
      Title = 'Walk A — Individual(k) CURRENT (IK-04 Opt2)'
      Html = (Tbl @('Field','Value') @(
                @('Plan', '[[copy:553421]]'),
                @('Onboarding', '[[copy:1f5f8eab-b474-437a-b265-4111be055c48]]'),
                @('Business', 'QA SWP 1208 G22 FeeForm IK4 (ADDR pattern per run)')
             )) +
             (Numbered @(
               'Sales Portal → Individual(k) CoPilot Daily · Advisor Sold · Fee Based · Startup → Generate email.',
               'Advisor OTP → fee collection **Asset-based 0.50%** → RIA same-as-dealer with EIN + account → Review → DocuSign.',
               'Download Combined PDF. Confirm Option 2 checkbox CHECKED + `0.5` and Firm EIN numeric (not blank / not firm name).',
               'Optional: finish sponsor Complete for email/Cliff twin (RJ-04/RJ-05 style).'
             )) +
             (Fig 'evidence/IK-04/01-advisor-fees-opt2-0.5pct.png' 'IK-04: fee page Option 2 0.50%.' 700) +
             (Fig 'evidence/IK-04/02-docusign-p1-opt2-checkbox-PASS.png' 'IK-04 DocuSign p1: Opt2 CHECKED.' 700) +
             (Fig 'evidence/IK-04/10-crop-sectionA.png' 'IK-04 Section A: Firm EIN numeric PASS.' 700)
    }
    @{
      Id = 'walk-grp'
      Title = 'Walk B — Essentials Group CURRENT (GRP-05 / GRP-07 Opt2 + Firm EIN)'
      Html = (Tbl @('Field','Value') @(
                @('Plan GRP-05', '[[copy:553433]]'),
                @('Plan GRP-07', '[[copy:554532]]'),
                @('Business GRP-07', 'QA SWP 1209 G22 FeeForm GRP7')
             )) +
             (Numbered @(
               'Sales Portal → Group Plan · Newport · Advisor Sold · Fee Based · Startup.',
               'Fee Collection: Opt2 **0.50%** Pro rata → same-as-dealer → type EIN + account → confirm on Review before Continue (``PRO-FEE-FORM-PAGE-STEPS.md``).',
               'GRP-05 PDF: Firm EIN **`728891353`** PASS (closed GRP-04 name-in-EIN).',
               'GRP-07 retest 2026-12-09: Firm EIN **`728891361`** PASS (closed GRP-06 blank EIN); Opt2 CHECKED + `0.5` held.'
             )) +
             (Fig 'evidence/GRP-05/02-docusign-p1-opt2-PASS-ein-PASS.png' 'GRP-05: Opt2 + Firm EIN PASS.' 700) +
             (Fig 'evidence/GRP-05/12-crop-firm-ein.png' 'GRP-05 crop: numeric Firm EIN.' 640) +
             (Fig 'evidence/GRP-07/02-review-fee-opt2.png' 'GRP-07 Review: Dealer EIN + account visible before Continue.' 700)
    }
    @{
      Id = 'walk-rj'
      Title = 'Walk C — Raymond James CURRENT (RJ-04 / RJ-05 Complete)'
      Html = (Tbl @('Field','Value') @(
                @('Plan (RJ-04 share)', '[[copy:553425]]'),
                @('Onboarding', '[[copy:9a50c86d-c18f-488a-8490-69871c8e4fa5]]'),
                @('Cliff Doc (RJ-04)', '[[copy:36731602]]'),
                @('RJ-05 Complete plan', '[[copy:553435]]')
             )) +
             (Numbered @(
               'Sales Portal → Group · Raymond James 3(38) · Advisor Sold · Fee Based · Startup.',
               'Opt2 0.50%; complete advisor + sponsor DocuSign when proving delivery.',
               'Completed email / Cliff: Opt2 CHECKED + Firm EIN numeric. RJ-05 also closed CRD / Account / Employer Name.'
             )) +
             (Fig 'evidence/RJ-05/01-fee-collection-opt2-0.5pct.png' 'RJ-05: fee collection Opt2 0.50%.' 700) +
             (Fig 'evidence/RJ-05/05-sponsor-allset.png' 'RJ-05: sponsor You''re all set after signing_complete.' 640)
    }
    @{
      Id = 'walk-opt1'
      Title = 'Walk D — Option 1 flat dollar (IK-06 overnight)'
      Html = (Tbl @('Field','Value') @(
                @('Plan', '[[copy:553436]]'),
                @('Onboarding', '[[copy:037b2ba6-9d74-46fa-8415-5d9be4bd7513]]'),
                @('Fee', 'Flat Amount **$2500** (Option 1)')
             )) +
             (Numbered @(
               'Same IK CoPilot path; on fee page choose **Flat Amount** `$2500` (Pro rata) instead of asset %.',
               'Advisor DocuSign: Option 1 checkbox CHECKED + `2500`; Option 2 unchecked; Section A EIN numeric.',
               'OBS: sponsor Complete blocked if business phone is synthetic `717-555-xxxx` (SMS OTP never issues). Use `4435644600`.'
             )) +
             (Fig 'evidence/IK-06/01-fee-opt1-flat-2500.png' 'IK-06: Option 1 flat $2500 on fee page.' 700) +
             (Fig 'evidence/IK-06/03-advisor-allset.png' 'IK-06: advisor all-set after Opt1 DocuSign.' 640)
    }
  )
}

$lockedTab = @{
  Id = 'locked'
  Title = 'Locked PDF ready to PRO'
  Sections = @(
    @{
      Id = 'locked-summary'
      Title = '1 Locked-template sanity (2026-12-09) — separate from CURRENT'
      Html = (Callout 'info' '<b>Purpose:</b> After Aashay locked the fee-form templates (~10:42), retest advisor-only DocuSign Opt2 <b>0.50%</b> + Firm EIN on IK / Essentials Group / Raymond James. This tab is <b>not</b> the CURRENT Pass package (IK-04 / GRP-07 / RJ-04).') +
             (Tbl @('Form', 'Run', 'Plan', 'Onboarding', 'Opt2 + 0.5%', 'Firm EIN', 'Overall') @(
               @('**Individual(k)**', 'LOCKED-IK manual PDF', '— (manual)', 'Envelope [[copy:C4EE2EA6-E444-85E3-8185-CD2A2FCD096D]]', (Ob 'This packet = Opt1 $555 (not Opt2)'), (Pf '991234515 numeric'), (Pf 'PASS — DocuSign + Firm EIN merge')),
               @('**Essentials Group**', 'LOCKED-GRP-08', '[[copy:554834]]', '[[copy:465d27c6-caec-456e-ab73-7f92a0d06512]]', (Pf 'CHECKED'), (Pf '728891372'), (Pf 'PASS')),
               @('**Raymond James**', 'LOCKED-RJ-08', '[[copy:554835]]', '[[copy:7d30f516-15e6-4d03-8734-f6cdd2d0b547]]', (Pf 'CHECKED'), (Pf '728891374'), (Pf 'PASS'))
             ) '12%,12%,10%,24%,14%,12%,16%') +
             (Callout 'pass' '<b>Locked after template lock:</b> GRP-08 + RJ-08 Opt2 CHECKED + Firm EIN PASS. IK DocuSign prepare works manually (agent session hung at ~98%); Swapnil PDF filed under <code>LOCKED-IK-09</code>. Opt2 checkbox for IK remains covered by CURRENT <b>IK-04</b>.')
    }
    @{
      Id = 'locked-ik'
      Title = '2 LOCKED-IK — Individual(k) manual PDF verify (after agent 98% hang)'
      Html = (Tbl @('Field', 'Value') @(
                @('Source PDF', '`Downloads\\…\\Advisor_Fee_Option_Form.pdf` → `evidence/LOCKED-IK-09/docusign-advisor-presign.pdf`'),
                @('SHA256 / size', '`3AB3004D…` · 219,050 B'),
                @('Envelope', '[[copy:C4EE2EA6-E444-85E3-8185-CD2A2FCD096D]]'),
                @('Template', 'Individual(k) CP iTags (**Rev. 9/2026**) · 2 pages'),
                @('Option 1', (Pf 'CHECKED') + ' ZapfDingbats `n` @ X=54.8 Y=533.9 · amount **`$555`**'),
                @('Option 2', (Ob 'Not elected on this packet') + ' — rate blank; no check glyph @ Opt2 Y≈447'),
                @('Firm Name', '`RJ QA re-Test Corporation LLC`'),
                @('Firm EIN', (Pf '991234515') + ' numeric Helvetica overlay (not firm-name mapping)'),
                @('Advisor / CRD / Acct', '`A. Reiley Crosby` · `6249274` · `12345000`'),
                @('Firm Phone', (Ob '4435644600') + ' — known CRD-phone OBS'),
                @('Agent IK-08/09', (Fa 'Preparing docs ~98% → workflow error') + ' — session; Swapnil manual was quick')
             )) +
             (Numbered @(
               'Agent LOCKED-IK-08 (554698) + redo IK-09 (554836) both hung at Preparing documents ~98% then workflow error.',
               'Swapnil re-ran Individual(k) DocuSign manually — packet ready quickly; PDF copied into evidence.',
               'PdfPig verify: Opt1 CHECKED + `$555`; Firm EIN numeric `991234515` PASS; Section A advisor/CRD/account/address merge PASS.',
               'This sample is <b>Opt1</b>, not locked Opt2 0.50%. Opt2 checkbox PASS for IK stays on CURRENT IK-04. Locked Opt2 PDF evidence: GRP-08 + RJ-08.'
             )) +
             (Fig 'evidence/LOCKED-IK-09/02-review-fee.png' 'Prior IK-09 agent run: Review Fee Collection Opt2 + EIN bind (before DocuSign hang).' 700) +
             (Fig 'evidence/LOCKED-IK-09/04-preparing-docs-98pct.png' 'Agent hang: Preparing documents ~98% (session).' 700)
    }
    @{
      Id = 'locked-grp'
      Title = '3 LOCKED-GRP-08 — Essentials Group PASS'
      Html = (Tbl @('Field', 'Value') @(
                @('Plan', '[[copy:554834]]'),
                @('Onboarding', '[[copy:465d27c6-caec-456e-ab73-7f92a0d06512]]'),
                @('Business', 'QA SWP 1209 G22 Locked GRP8 · ADDR-36'),
                @('Firm EIN / Acct', '`728891372` / `88001371`'),
                @('Envelope', '[[copy:85E32853-D419-80C6-819F-126565C209C3]]')
             )) +
             (Numbered @(
               'Sales Portal → Essentials Group Newport · Advisor Sold · Fee Based · Startup (locked).',
               'Fee Collection Opt2 0.50% Pro rata → same-as-dealer → digit-by-digit EIN + account → Review shows bind.',
               'DocuSign: Opt2 CHECKED + `0.5%` + Firm EIN numeric → Sign Here → `signing_complete`.'
             )) +
             (Fig 'evidence/LOCKED-GRP-08/02-review-fee.png' 'LOCKED-GRP-08: Review Fee Collection before DocuSign.' 700) +
             (Fig 'evidence/LOCKED-GRP-08/04-docusign-p1-opt2-ein.png' 'LOCKED-GRP-08: Opt2 + Firm EIN on DocuSign / EnvelopePDF.' 700)
    }
    @{
      Id = 'locked-rj'
      Title = '4 LOCKED-RJ-08 — Raymond James PASS'
      Html = (Tbl @('Field', 'Value') @(
                @('Plan', '[[copy:554835]]'),
                @('Onboarding', '[[copy:7d30f516-15e6-4d03-8734-f6cdd2d0b547]]'),
                @('Business', 'QA SWP 1209 G22 Locked RJ8 · ADDR-37'),
                @('Firm EIN / Acct', '`728891374` / `88001373`'),
                @('Envelope', '[[copy:4AB9283C-844B-8F10-818B-7CBBCEC4094F]]')
             )) +
             (Numbered @(
               'Sales Portal → Raymond James 3(38) · Advisor Sold · Fee Based · Startup (locked).',
               'Advisor spine → Opt2 0.50% → RIA EIN bind → Review → client business → Acknowledgement → DocuSign.',
               'Viewer “page cannot be displayed” — Print opened EnvelopePDF; Opt2 + Firm EIN verified PASS.',
               'Sign Here → Finish → Ready to Finish → `event=signing_complete` → You''re All Set.'
             )) +
             (Fig 'evidence/LOCKED-RJ-08/02-review-fee.png' 'LOCKED-RJ-08: Review Fee Collection Opt2 + EIN.' 700) +
             (Fig 'evidence/LOCKED-RJ-08/04-docusign-p1-opt2-ein.png' 'LOCKED-RJ-08: EnvelopePDF Opt2 + Firm EIN PASS.' 700) +
             (Fig 'evidence/LOCKED-RJ-08/05-youre-all-set.png' 'LOCKED-RJ-08: advisor You''re All Set after signing_complete.' 640)
    }
  )
}

$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{
      Id = 'pro-guard'
      Title = "1 Before you start — PRO day $PRO_DAY (Swapnil only)"
      Html = (Callout 'warn' "**ROLL TO PRO — $PRO_DAY.** Agent never opens PRO hosts. You run every click. No portal ``token=`` / OTP in files.") +
             (Bullets @(
               @{ raw = $true; t = "<b>Day pack:</b> <code>TOMORROW-ROLL-TO-PRO-2026-12-10.md</code> · playbook <code>PRO-FEE-FORM-PAGE-STEPS.md</code> · drop PDFs in <code>evidence/PRO-checkout/</code>." },
               @{ raw = $true; t = '<b>Scope:</b> <b>Advisor flow only</b> for all three forms (stop after DocuSign Finish). No sponsor Complete required.' },
               @{ raw = $true; t = 'QA Pass held: IK-04 / GRP-05+07 / RJ-04–05 · Locked GRP-08 + RJ-08 Opt2. SIGN HERE / dates OK (Jodi).' },
               @{ raw = $true; t = 'Phone for OTP: SMS-capable (<code>4435644600</code>). Do not use <code>717-555-xxxx</code>.' },
               @{ raw = $true; t = 'After each case: <b>More Options → Download Combined PDF</b> → <code>evidence/PRO-checkout/</code> → then agent validates.' }
             ))
    }
    @{
      Id = 'pro-links'
      Title = '2 PRO portal + links'
      Html = (Callout 'info' 'Host must be <code>retsupport.unqork.io</code> — <b>no</b> <code>-qa</code> / <code>-qax</code>. Stop if wrong.') +
             (Tbl @('What', 'Open / path') @(
               @('Sales Portal (PRO)', @{ raw = $true; t = "<a href=`"$PRO_PORTAL`" target=`"_blank`" rel=`"noopener`">Open PRO Sales Portal</a><br/><code class=`"c`">$PRO_PORTAL</code>" }),
               @('Outlook (OTP / start mail)', @{ raw = $true; t = '<a href="https://outlook.cloud.microsoft/mail/inbox" target="_blank" rel="noopener">outlook.cloud.microsoft</a>' }),
               @('ADO story / QA task', @{ raw = $true; t = "<a href=`"$($TFS)882650`">882650</a> · <a href=`"$($TFS)900867`">900867</a>" }),
               @('QA Hub report', '`882650-Advisor-Fee-Options-QA-Report.html` (this file)'),
               @('PDF drop folder', '`evidence/PRO-checkout/`')
             ) '28%,72%')
    }
    @{
      Id = 'pro-matrix'
      Title = '3 Behaviour matrix (QA Pass · PRO Not run until walked)'
      Html = (Tbl @('Case', 'What you do', 'Expected on Combined PDF', 'QA', "PRO $PRO_DAY") @(
               @('1 Individual(k)', 'Sales Portal IK CoPilot Daily · Opt2 0.50% · advisor DocuSign', 'Opt2 CHECKED + 0.5 · Firm EIN digits', (Pf 'IK-04 PASS'), (Nr 'Not run')),
               @('2 Essentials Group', 'Sales Portal Group Newport · Opt2 0.50% · advisor DocuSign', 'Opt2 CHECKED + 0.5 · Firm EIN digits', (Pf 'GRP-07 / LOCKED-GRP-08 PASS'), (Nr 'Not run')),
               @('3 Raymond James', 'Sales Portal Group RJ · Opt2 0.50% · advisor DocuSign', 'Opt2 CHECKED + 0.5 · Firm EIN digits', (Pf 'RJ-04 / LOCKED-RJ-08 PASS'), (Nr 'Not run'))
             ) '14%,28%,28%,15%,15%')
    }
    @{
      Id = 'pro-data'
      Title = '4 Dec 10 test data (MMDD = 1210) — recreate pack'
      Html = (Callout 'pass' '<b>Shared:</b> Swapnil Patil · <code>swapnil.patil@ascensus.com</code> · Advisor CRD <code>6249274</code> · Dealer CRD <code>7310482</code> · OTP phone <code>4435644600</code> · Fee <b>Opt2 0.50% Pro rata</b> · RIA same-as-dealer + type EIN + Account.') +
             (Tbl @('Case', 'Sales Portal', 'Business', 'Firm EIN', 'Account', 'Street') @(
               @('1 IK', 'Individual(k) · Daily · Advisor Sold · Fee Based · Startup', '`PRO 882650 IK 1210`', '`27-9991210`', '`99912101`', '`1 Fake Drive`'),
               @('2 GRP', 'Group · Newport · Advisor Sold · Fee Based · Startup', '`PRO 882650 GRP 1210`', '`36-9991210`', '`99912102`', '`2 Fake Drive`'),
               @('3 RJ', 'Group · Raymond James · Advisor Sold · Fee Based · Startup', '`PRO 882650 RJ 1210`', '`45-9991210`', '`99912103`', '`3 Fake Drive`')
             ) '8%,28%,20%,14%,12%,18%') +
             (Para 'Do **not** reuse QA EINs (`72-8891…`). PDF Firm EIN drops the hyphen.')
    }
    @{
      Id = 'pro-shared'
      Title = '5 Shared advisor steps (recreate — only Sales Portal row changes)'
      Html = (Callout 'pass' '<b>Firm EIN bind:</b> Fee Collection → same-as-dealer → type EIN + Account → Review must show EIN + account → only then Continue.') +
             (Tbl @('Page','What you do','Enter / pick','Gate before leaving') @(
               @('1 Sales Portal', 'Create plan', 'Case table above', 'Email sent'),
               @('2 Advisor landing', 'Phone + Get started', 'SMS phone', 'Email + SMS OTP OK'),
               @('3 Welcome / transition', 'Continue ×2', '—', 'Advisor Information'),
               @('4 IRA Info', 'Answer + Save', 'Existing **No** · never SIMPLE', 'Related Groups'),
               @('5 Related Groups', 'Answer + Save', 'Controlled **No** · other plan **No** · Non-union', 'Advisor Information'),
               @('6 Advisor Information', 'Confirm + Save', 'CRD / address OK', 'Dealer Information'),
               @('7 Dealer Information', 'CRD + Save', '`7310482`; fill name if blank', 'Fund Lineup'),
               @('8 Fund Lineup', 'Select + Save ×2', 'Hybrid', 'Fee Collection'),
               @('9 Fee Collection', 'Opt2 + RIA bind', '0.50% · Pro rata · same-as-dealer · EIN · Account', 'EIN+acct still visible'),
               @('10 Review', 'Expand Fee Collection', 'Asset / 0.5% / Pro rata / EIN digits / Account', '**Stop if EIN blank**'),
               @('11 Client (minimum)', 'Business + Skip', 'Address / email / phone → Additional **No** → Confirm', 'Acknowledgement'),
               @('12 DocuSign', 'Download then Finish', 'Download Combined PDF → Sign → Finish', 'PDF in PRO-checkout/')
             ) '14%,18%,36%,32%')
    }
    @{
      Id = 'pro-ik'
      Title = '6 Case 1 — Individual(k) · verify on PDF'
      Html = (Para 'Use Dec 10 row **PRO 882650 IK 1210** / EIN `27-9991210` / acct `99912101`.') +
             (Fig 'evidence/IK-04/09c-opt2-only.png' 'Expect: Option 2 CHECKED + 0.5% (QA IK-04 reference).' 640) +
             (Fig 'evidence/IK-04/10-crop-sectionA.png' 'Expect: Section A Firm EIN digits + firm / advisor (QA IK-04 reference).' 640)
    }
    @{
      Id = 'pro-grp'
      Title = '7 Case 2 — Essentials Group · verify on PDF'
      Html = (Para 'Use Dec 10 row **PRO 882650 GRP 1210** / EIN `36-9991210` / acct `99912102`.') +
             (Fig 'evidence/GRP-07/02-review-fee-opt2.png' 'Before DocuSign: Review must show Dealer EIN + account (GRP-07 gate).' 640) +
             (Fig 'evidence/LOCKED-GRP-08/04-docusign-p1-opt2-ein.png' 'Expect: Opt2 + Firm EIN (LOCKED-GRP-08 reference).' 640)
    }
    @{
      Id = 'pro-rj'
      Title = '8 Case 3 — Raymond James · verify on PDF'
      Html = (Para 'Use Dec 10 row **PRO 882650 RJ 1210** / EIN `45-9991210` / acct `99912103`.') +
             (Fig 'evidence/LOCKED-RJ-08/04-docusign-p1-opt2-ein.png' 'Expect: Opt2 + Firm EIN (LOCKED-RJ-08 reference).' 640) +
             (Fig 'evidence/RJ-04/10-crop-sectionA.png' 'Expect: Section A Firm EIN digits (QA RJ-04 reference).' 640)
    }
    @{
      Id = 'pro-checklist'
      Title = '9 PRO sign-off checklist (saves in this browser)'
      Html = (Para "Tick as you finish each $PRO_DAY advisor-only case. Status persists via localStorage.") +
             (RollToProChecklist '882650' @(
                @{ Id = 'ik-opt2'; Label = 'Case 1 — Individual(k) advisor Opt2 + Firm EIN (Combined PDF saved)' }
                @{ Id = 'grp-opt2'; Label = 'Case 2 — Essentials Group advisor Opt2 + Firm EIN (Combined PDF saved)' }
                @{ Id = 'rj-opt2'; Label = 'Case 3 — Raymond James advisor Opt2 + Firm EIN (Combined PDF saved)' }
                @{ Id = 'pdfs-to-agent'; Label = 'All three Combined PDFs in evidence/PRO-checkout/ (or Chat)' }
                @{ Id = 'agent-ok'; Label = 'Agent validated all three PDFs Pass' }
                @{ Id = 'close'; Label = 'Paste TFS close → Done on task 900867' }
             ))
    }
    @{
      Id = 'pro-handoff'
      Title = '10 After PRO — what you say / what agent does'
      Html = (Callout 'info' '<b>Cue for agent:</b> <i>882650 PRO PDFs ready — validate evidence/PRO-checkout</i>') +
             (Numbered @(
               'Save files as ``PRO-882650-IK-Combined.pdf``, ``PRO-882650-GRP-Combined.pdf``, ``PRO-882650-RJ-Combined.pdf`` under ``evidence/PRO-checkout/`` (no token=).',
               'Agent verifies Opt2 CHECKED + 0.5 + Firm EIN digits on each PDF (PdfPig / crops).',
               'Agent updates observations, ROLL TO PRO matrix → Pass/Fail, rebuilds HTML+Word, refreshes Stories Home.',
               'Agent drafts TFS close text only — **you** paste into 900867 and mark Done.',
               'You set checklist statuses above (Pass / Fail / Blocked) to match agent result.'
             ))
    }
  )
}

# =====================================================================
#  ASSEMBLE
# =====================================================================
$tfsComment = Get-Content (Join-Path $story '900867-tfs-comment.html') -Raw
$footer = "<details class=`"card`"><summary>Paste-ready TFS comment (draft only, not posted)</summary>$tfsComment</details>"
$footer += Para "Report rebuilt $TODAY for ROLL TO PRO day pack (How we tested + Locked + ROLL TO PRO). Generator ``build-report.ps1``. Day sheet ``TOMORROW-ROLL-TO-PRO-2026-12-10.md``."

$model = @{
  Title = 'Story 882650 — Advisor Fee Options (ROLL TO PRO 2026-12-10)'
  Subtitle = "QA task 900867 | Sprint 112 | PRO day $PRO_DAY | CURRENT Pass held | Locked GRP+RJ Opt2 PASS | Advisor-only checkout"
  DocxHeader = '882650 Advisor Fee Options — ROLL TO PRO 2026-12-10'
  Badges = @(
    @{ t = 'ROLL TO PRO 12/10'; c = 'info' },
    @{ t = 'IK-04 Opt2 + EIN PASS'; c = 'pass' },
    @{ t = 'GRP-07 Opt2 + EIN PASS'; c = 'pass' },
    @{ t = 'RJ-04 Opt2 + EIN PASS'; c = 'pass' },
    @{ t = 'Locked GRP+RJ PASS'; c = 'pass' },
    @{ t = 'Advisor-only PRO'; c = 'info' }
  )
  Header = $hdr
  Tabs = @(
    (MakeCurrentTab 'IK' 'Individual(k) CURRENT' $ikIds $ikVerdict $ikDiff $ikChan $ikPics $ikPdfs $ikGallery),
    (MakeCurrentTab 'GRP' 'Essentials Group CURRENT' $grpIds $grpVerdict $grpDiff $grpChan $grpPics $grpPdfs $grpGallery),
    (MakeCurrentTab 'RJ' 'Raymond James CURRENT' $rjIds $rjVerdict $rjDiff $rjChan $rjPics $rjPdfs $rjGallery),
    $howWeTested,
    $lockedTab,
    $rollToPro,
    $archTab
  )
  Footer = $footer
}

$args2 = @{ Model = $model; Dir = $story; Name = '882650-Advisor-Fee-Options-QA-Report' }
if (-not $NoDocx) { $args2.Docx = $true }
Write-QaReport @args2
