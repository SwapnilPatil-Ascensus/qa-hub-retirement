# Story 908357 BAML RCMA PDF-only QA pack. Local only. No TFS write.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story
& (Join-Path $story 'export-pdf-evidence.ps1') | Out-Null
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'
. (Join-Path $story 'visual-review-html.ps1')

$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }
function In($t) { V $t 'info' }
function L($text, $url) { @{ t = (Link $text $url); raw = $true } }
function Tid([int]$id) { L "$id" "$tfs/$id" }

$hdr = (H3 'What this is') +
  (Para 'Sprint <b>113</b> — <b>BAML RCMA Agreement Update effective 1/4/2027</b>. Compare <b>two PDFs with sponsor data</b>: PROD current (Sept 2026 brochure) vs Jan 2027 release candidate. <b>PDF-only</b> — Group 2 BAML app not run. TFS read-only.') +
  (Tbl @('Field', 'Value') @(
    @('Story', (Tid 908357)),
    @('QA task', (Tid 909061)),
    @('PDF analysis', (Tid 909311)),
    @('PROD with data', (L 'PROD_WithData_Sep2026_Brochure.pdf' 'evidence/pdf/PROD_WithData_Sep2026_Brochure.pdf')),
    @('Jan 4 2027 with data', (L 'BamlRCMAWithData_After_Jan2027.pdf' 'evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf')),
    @('Pages', '92 PROD → 94 release'),
    @('SHA256 PROD', 'f6071142…73a090a'),
    @('SHA256 release', '8f5562a1…37a84c'),
    @('Author', 'Swapnil Patil · 2026-12-24')
  ) '22%,78%') +
  (Callout 'ok' '<b>Verdict: Pass (PDF-only).</b> Brochure effective date and Item 2/4 disclosures match story 908357. Field mapping intact on both PDFs. Sponsor <i>values</i> differ by sample plan (PROD Sharp IQ vs QA stub Baml RCMA) — not a story defect.')

$visual = @{
  Id = 'visual'
  Title = 'Visual review'
  Sections = @(
    @{ Id = 'scope'; Title = 'What to verify'; Html = (Get-VisualReviewHtml) }
    @{ Id = 'cover'; Title = 'Brochure cover (PDF page 42)'; Html = (
      (FigGrid @(
        @{ p = 'evidence/pdf-pages/PROD_p42-cover-annotated.png'; c = 'PROD — September 18, 2026 (red box)' }
        @{ p = 'evidence/pdf-pages/AFTER_p42-cover-annotated.png'; c = 'Release — January 4, 2027 (blue box)' }
      ) 2 480)
    ) }
    @{ Id = 'item2'; Title = 'Item 2 Material Changes (PDF page 43)'; Html = (
      (FigGrid @(
        @{ p = 'evidence/pdf-pages/PROD_p43-item2-annotated.png'; c = 'PROD interim — Support Fees / old Analytics' }
        @{ p = 'evidence/pdf-pages/AFTER_p43-item2-annotated.png'; c = 'Release interim — FSA + new Analytics' }
      ) 2 480) +
      (Fig 'evidence/pdf-pages/AFTER_p44-history-annotated.png' 'Release only — Sept 18, 2026 Brochure Update (page 44).' 720)
    ) }
    @{ Id = 'fields'; Title = 'Field mapping (PDF pages 3–4)'; Html = (
      (FigGrid @(
        @{ p = 'evidence/pdf-pages/PROD_p03-fields-annotated.png'; c = 'PROD p.3 — plan / business / address' }
        @{ p = 'evidence/pdf-pages/AFTER_p03-fields-annotated.png'; c = 'Release p.3 — same slots' }
        @{ p = 'evidence/pdf-pages/PROD_p04-fields-annotated.png'; c = 'PROD p.4 — fiduciary · EIN · sign block' }
        @{ p = 'evidence/pdf-pages/AFTER_p04-fields-annotated.png'; c = 'Release p.4 — unsigned [[SertifiSStamp_1]]' }
      ) 2 480) +
      (Para (Link 'Field mapping table' 'reference/FIELD-MAPPING-RETEST.md'))
    ) }
  )
}

$compare = @{
  Id = 'compare'
  Title = 'PDF compare'
  Sections = @(
    @{ Id = 'delta'; Title = 'PROD vs Jan 2027 release'; Html = (
      (Tbl @('Area', 'PROD with data', 'Jan 4 2027 release') @(
        @('Pages', '92', (Pf '94')),
        @('Brochure p.42', 'Sept 18, 2026', (Pf 'Jan 4, 2027')),
        @('Item 2 p.43', 'Support Fees interim', (Pf 'FSA + Analytics interim')),
        @('History p.44+', (Nr 'N/A'), (Pf 'Sept 2026 update section')),
        @('RCMA Application merge', (Pf 'Populated'), (Pf 'Populated')),
        @('Sponsor sample data', 'Sharp IQ Consulting plan', (Ob 'Baml RCMA LLC stub plan'))
      ) '24%,38%,38%') +
      (Para (Link 'Full retest' 'PDF-COMPARE.md') + ' · ' + (Link 'FIELD-MAPPING-RETEST.md' 'reference/FIELD-MAPPING-RETEST.md'))
    ) }
    @{ Id = 'map-tbl'; Title = 'Six merge fields (spot check p.3–4)'; Html = (
      (Tbl @('Field', 'PROD value', 'Release value', 'Slot OK?') @(
        @('legalPlanName', 'Sharp IQ Consulting LLC Ik Plan', 'Baml RCMA LLC Ik Plan', (Pf 'Yes')),
        @('businessName', 'Sharp IQ Consulting LLC', 'Baml RCMA LLC', (Pf 'Yes')),
        @('businessAddress', 'Murfreesboro TN (full on p.3)', 'Miami FL (full on p.3)', (Pf 'Yes')),
        @('businessEIN', '41-2416403', '84-2300000', (Pf 'Yes')),
        @('planFiduciary1', 'Vonedwin Watley', 'BAML RCMA', (Pf 'Yes')),
        @('SertifiSStamp_1', 'Signed block + date on PROD', 'Placeholder on stub', (Ob 'Expected unsigned'))
      ) '18%,28%,28%,26%')
    ) }
  )
}

$how = @{
  Id = 'how'
  Title = 'How we tested'
  Sections = @(
    @{ Id = 'walk-a'; Title = 'Walk A — PdfPig text compare'; Html = (
      (Numbered @(
        'Compared <b>PROD_WithData_Sep2026_Brochure.pdf</b> vs <b>BamlRCMAWithData_After_Jan2027.pdf</b>.',
        'Verified brochure dates, Item 2 bullets, page count, merge fields on pages 3–4.',
        'No Group 2 BAML UI; no PRO portal automation.'
      )) +
      (Para (Link 'PROD extract' 'evidence/text/PROD_WithData-extract-full.txt') + ' · ' + (Link 'Release extract' 'evidence/text/After_WithData-extract-full.txt'))
    ) }
    @{ Id = 'walk-b'; Title = 'Walk B — PDF page screenshots'; Html = (
      (Numbered @(
        'Rendered pages 3, 4, 42–44 from both PDFs (<code>export-pdf-evidence.ps1</code>).',
        'Burned-in boxes on <code>evidence/pdf-pages/*-annotated.png</code> (this tab).',
        'Zoom: click any image in the HTML report.'
      ))
    ) }
  )
}

$cases = @{
  Id = 'cases'
  Title = 'Test cases'
  Sections = @(
    @{ Id = 'tc-sum'; Title = 'Summary'; Html = (
      (Tbl @('ID', 'Case', 'Result') @(
        @('TC-908357-006', 'Brochure Sept → Jan 2027', (Pf 'Pass')),
        @('TC-908357-007', '94 pages', (Pf 'Pass')),
        @('TC-908357-010', 'PROD vs release WithData', (Pf 'Pass (brochure delta)')),
        @('TC-908357-003', 'Field mapping six fields', (Pf 'Pass')),
        @('TC-908357-006b', 'Sertifi stamp behaviour', (Ob 'Unsigned vs signed')),
        @('TC-908357-013', 'G2 BAML E2E', (In 'N/A'))
      ) '20%,50%,30%') +
      (Para (Link 'Full cases' 'test-cases.md'))
    ) }
  )
}

$PRO_DAY = 'Sunday 2027-01-03'
$PRO_PORTAL = 'https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik'

$rollToPro = @{
  Id = 'rollpro'
  Title = 'ROLL TO PRO'
  Sections = @(
    @{
      Id = 'pro-guard'
      Title = "1 Before you start — PRO day $PRO_DAY (Swapnil only)"
      Html = (Callout 'warn' ("<b>ROLL TO PRO — $PRO_DAY.</b> Agent never opens PRO. You run every click. No <code>token=</code> / OTP in files.")) +
             (Bullets @(
               @{ raw = $true; t = '<b>Day pack:</b> <code>ROLL-TO-PRO-2027-01-03.md</code> · E2E <code>MANUAL-STEPS-PROD-BAML-RCMA-E2E.md</code> · PDF <code>PDF-VERIFICATION-PRO-CHECKLIST.md</code>' },
               @{ raw = $true; t = '<b>Scope:</b> One full <b>BAML Individual(k)</b> sponsor flow through DocuSign + RCMA Combined PDF.' },
               @{ raw = $true; t = 'QA held: <b>PDF-only Pass</b> (brochure Jan 4 2027 · 94 pp · field map). PRO proves live envelope.' },
               @{ raw = $true; t = 'Save PDF to <code>evidence/PRO-checkout/PRO-908357-BAML-IK-Combined.pdf</code> then cue agent.' }
             ))
    }
    @{
      Id = 'pro-links'
      Title = '2 PRO portal + links'
      Html = (Callout 'info' 'Portal <code>secure.ascensus.com</code> → Unqork <code>retsupport.unqork.io</code> (no -qa/-qax).') +
             (Tbl @('What', 'Open / path') @(
               @('BAML IK PRO entry', @{ raw = $true; t = "<a href=`"$PRO_PORTAL`" target=`"_blank`" rel=`"noopener`">Open PRO BAML IK</a><br/><code class=`"c`">$PRO_PORTAL</code>" }),
               @('Outlook', @{ raw = $true; t = '<a href="https://outlook.cloud.microsoft/mail/inbox" target="_blank" rel="noopener">Completed Docs / OTP mail</a>' }),
               @('TFS', @{ raw = $true; t = "<a href=`"$tfs/908357`">908357</a> · <a href=`"$tfs/909061`">909061</a>" }),
               @('Screen atlas', (L 'FIELDS-BAML-IK.md' '../../../../../../../knowledge/onboarding-kb/doe/group2/FIELDS-BAML-IK.md'))
             ) '28%,72%')
    }
    @{
      Id = 'pro-matrix'
      Title = '3 Behaviour matrix'
      Html = (Tbl @('Case', 'What you do', 'PDF expectation', 'QA PDF', "PRO $PRO_DAY") @(
               @('BAML IK E2E', 'Portal → dual OTP → business → DocuSign Finish', '94 pp · Jan 4 2027 brochure · signed RCMA', (Pf 'Pass (PDF-only)'), (Nr 'Not run until walked'))
             ) '18%,32%,28%,11%,11%')
    }
    @{
      Id = 'pro-data'
      Title = '4 Test data — PRO 908357 BAML IK 0103'
      Html = (Tbl @('Field', 'Value') @(
               @('Business', '<code>PRO 908357 BAML IK 0103</code>'),
               @('Address', '10 Fake Drive · Boston MA 02110'),
               @('EIN', '<code>12-9990103</code> (fresh; do not reuse QA 72-889…)'),
               @('Email / phone', 'swapnil.patil@ascensus.com · SMS-capable phone'),
               @('Transfer / prior plan', 'No / No'),
               @('PDF filename', '<code>evidence/PRO-checkout/PRO-908357-BAML-IK-Combined.pdf</code>')
             ) '32%,68%')
    }
    @{
      Id = 'pro-pdf'
      Title = '5 PDF verification (reference crops — QA release)'
      Html = (Para 'On PRO Combined PDF, match brochure + field slots below.') +
             (FigGrid @(
               @{ p = 'evidence/pdf-pages/AFTER_p42-cover-annotated.png'; c = 'Expect ~p.42 January 4, 2027' }
               @{ p = 'evidence/pdf-pages/AFTER_p43-item2-annotated.png'; c = 'Expect ~p.43 Item 2 FSA / Analytics' }
               @{ p = 'evidence/pdf-pages/AFTER_p04-fields-annotated.png'; c = 'Expect signed block (not [[SertifiSStamp_1]])' }
             ) 2 420) +
             (Para (Link 'Full checklist' 'PDF-VERIFICATION-PRO-CHECKLIST.md'))
    }
  )
}

$rollToPro.Sections += @{
  Id = 'pro-checklist'
  Title = '6 PRO sign-off checklist (saves in this browser)'
  Html = (Para "Tick as you finish $PRO_DAY checkout.") +
         (RollToProChecklist '908357' @(
            @{ Id = 'promote'; Label = 'Promote / roll confirmed for 908357 RCMA' }
            @{ Id = 'e2e'; Label = 'BAML IK PRO E2E complete (DocuSign signing_complete)' }
            @{ Id = 'pdf-save'; Label = 'Combined PDF saved under evidence/PRO-checkout/' }
            @{ Id = 'pdf-visual'; Label = 'Visual PDF check: 94 pp · Jan 4 2027 · Item 2 · signed stamp' }
            @{ Id = 'agent'; Label = 'Agent validated PRO PDF Pass' }
            @{ Id = 'tfs'; Label = 'Paste TFS close on 909061 (Swapnil)' }
         ))
}

$trace = @{
  Id = 'tfs'
  Title = 'TFS traceability'
  Sections = @(
    @{ Id = 'children'; Title = '908357 children'; Html = (
      (Tbl @('ID', 'Title', 'Owner', 'State') @(
        @((Tid 909311), 'Analyze PDF / field mappings', 'Aashay', 'Done'),
        @((Tid 911189), 'Stub testing Dev and QA', 'Himanshu Mishra', 'In Progress'),
        @((Tid 909061), 'QA Verification', 'Swapnil Patil', 'In Progress')
      ) '12%,40%,22%,26%')
    ) }
    @{ Id = 'prior'; Title = '850005 (prior RCMA)'; Html = (
      (Para 'PRO brochure baseline aligns with <b>850005</b> / Sept 18, 2026 effective band. TrakIT 28809 · Generate PDF API <code>68907ad81933d4fa3329c290</code>.') +
      (Para (Link '850005' "$tfs/850005"))
    ) }
  )
}

$model = @{
  Title = '908357 — BAML RCMA Agreement Update (PDF-only)'
  Subtitle = 'Group 2 BAML · Sprint 113 · PROD vs Jan 2027 WithData · 2026-12-24'
  DocxHeader = '908357 BAML RCMA PDF QA'
  DocxHeaderRight = 'PDF-only — Non-PROD'
  Badges = @(
    @{ t = 'PDF-only PASS'; c = 'pass' }
    @{ t = 'PROD WithData'; c = 'pass' }
    @{ t = 'Jan 2027 WithData'; c = 'pass' }
    @{ t = 'Field map OK'; c = 'pass' }
    @{ t = 'G2 app N/A'; c = 'warn' }
    @{ t = 'Roll 2027-01-03'; c = 'info' }
  )
  Header = $hdr
  Tabs = @($visual, $compare, $how, $cases, $rollToPro, $trace)
  Footer = '<p style="font-size:9pt">Evidence PNGs generated from PDFs. Re-run <code>build-report.ps1</code> after PDF updates.</p>'
}

$a = @{ Model = $model; Dir = $story; Name = '908357-BAML-RCMA-PDF-QA-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

$homeGen = 'C:\Development\workspace\qa-hub\templates\Build-StoriesHome.ps1'
if (Test-Path $homeGen) { & powershell -NoProfile -ExecutionPolicy Bypass -File $homeGen | Out-Null }