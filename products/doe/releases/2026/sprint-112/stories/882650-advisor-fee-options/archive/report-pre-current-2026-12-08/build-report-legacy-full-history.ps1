# Builds the single QA report for story 882650 (HTML with 3 tabs + Word). Local only. No app, no TFS.
# Run:  .\build-report.ps1            (HTML + docx)
#       .\build-report.ps1 -NoDocx    (HTML only)
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story
. "$story\..\..\..\..\..\tools\QaReport.ps1"

$TFS = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/'
$P = @{ pass = 'pass'; fail = 'fail'; obs = 'obs'; nr = 'nr' }
function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Fa($t) { V $t 'fail' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }
function Bf($t) { V $t 'old' }
function Af($t) { V $t 'new' }
function Pr($t) { V $t 'prod' }
function Nf($t) { V $t 'info' }

# ---------- PDF library table (computed from disk) ----------
function PdfTable([string]$folder) {
  $rows = @()
  foreach ($f in (Get-ChildItem (Join-Path 'pdf-library' $folder) -Filter *.pdf | Sort-Object Name)) {
    $role = switch -Regex ($f.Name) {
      '^1-' { Bf 'Reference BEFORE (old template)' } '^2-' { Af 'Reference AFTER (new template from dev)' }
      '^3-' { Pr 'PRODUCTION 2026-12-03 (old template, merged)' } '^4-' { Nf 'QA run 1' } '^5-' { Nf 'QA retest 2' } '^6-' { Nf 'QA retest 3/4' } default { '' } }
    $sha = (Get-FileHash $f.FullName -Algorithm SHA256).Hash.Substring(0, 12)
    $rows += , @("``$($f.Name)``", $role, ('{0:N0} B' -f $f.Length), "``$sha``")
  }
  (Para "Folder: ``releases/2026/sprint-112/stories/882650-advisor-fee-options/pdf-library/$folder/`` (page renders in the ``renders`` sub-folder). The originals are unchanged under ``reference/`` and ``evidence/``.") +
  (Tbl @('File', 'What it is', 'Size', 'SHA-256 (first 12)') $rows '46%,22%,12%,20%')
}

function Gallery($figs) { FigGrid $figs 2 440 }

# =====================================================================
#  COMMON HEADER
# =====================================================================
$hdr = ''
$hdr += Tbl $null @(
  @((Nf 'Story'), "[$($TFS)882650]  **882650** - [Group 2.2 Advisor Sold] - Revised Advisor Fee options form"),
  @((Nf 'Tasks'), "Dev **900865** Done (Aashay) | QA deployment **900866** To Do on 12/3 | **QA task 900867** In Progress (Swapnil) | PRO deployment **900869** To Do"),
  @((Nf 'Sprint / env'), 'Sprint 112 | **QA only** (never PRO) | Sales Portal `retsupport-qax` | DocuSign demo | Cliff `EDMS_QA` | Outlook web'),
  @((Nf 'Scope'), 'Three PDFs change: **Individual(k)**, **Essentials Group**, **Raymond James**. Acceptance: new templates replace the old ones; signing tags and field mappings verified against the before/after PDFs, in DocuSign, in the completed-documents email and in Cliff.'),
  @((Nf 'Runs'), 'Run 1 on 2026-12-03 (IK-01, GRP-01, RJ-01). **Retest 2** the same evening (IK-02, GRP-02, RJ-02). **RJ-03 / IK-03 / GRP-03** on 2026-12-07. **IK-04** on 2026-12-08 after Ajay Opt2 checkbox fix — IK PASS.')
) '14%,86%'
# fix links in the first row: Fmt does not make links, so replace
$hdr = $hdr.Replace("[$($TFS)882650]  ", "<a href=`"$($TFS)882650`">TFS</a> ")

$hdr += H3 'What I need to do'
$hdr += Numbered @(
  '**Read the verdict table below.** Templates PASS on all three. **IK-04 Option 2 checkbox is FIXED (CHECKED + 0.5%).** Blank text merge is fixed on RJ-03 and GRP-03. **Option 2 checkbox still UNCHECKED** on RJ-03 and GRP-03. GRP Firm EIN incorrectly shows firm name.',
  '**Paste the TFS comment** (task 900867) from the draft at the bottom. Do not update TFS from here.',
  'Option 2 checkbox mapping remains open across **all three** forms. GRP also has a Firm EIN mapping defect.',
  'Find the documents in **Cliff** by plan ID. Each tab starts with plan IDs and onboarding IDs, comma separated, ready to paste.'
)
$hdr += H3 'Verdict at a glance'
$hdr += Tbl @('Form', 'Plan IDs', 'Template (new text)', 'Field merge', 'Signatures', 'Delivery', 'Overall') @(
  @('**Individual(k)**', '[[copy:550158, 550172, 551285, 553421]]', (Pf 'PASS'), (Pf 'IK-04: Opt2 box CHECKED + 0.5%'), (Ob 'IK-04 advisor DocuSign only'), (Ob 'Not final'), (Pf 'PASS')),
  @('**Essentials Group**', '[[copy:550163, 550174, 551286]]', (Pf 'PASS'), (Fa 'GRP-03: blank fixed; Opt2 box UNCHECKED; Firm EIN=name'), (Ob 'GRP-03 advisor DocuSign only'), (Ob 'Not final'), (Fa 'FAIL Opt2 + EIN')),
  @('**Raymond James**', '[[copy:550164, 550175, 551284]]', (Pf 'PASS'), (Fa 'RJ-03: Opt2 box UNCHECKED (fields otherwise merge)'), (Pf 'Advisor + Sponsor signed RJ-03'), (Pf 'Complete, 12 docs'), (Fa 'FAIL Opt2 checkbox'))
) '14%,18%,11%,24%,14%,12%,7%'
$hdr += Callout 'fail' '<b>PROD baseline (12/3).</b> The production PDFs on the old templates merge everything: Plan Name, Plan ID, Option 2 {X} and %, Pro Rata {X}, Section A (8 fields), Advisor Name and Employer Name, signatures and dates. Individual(k) has no Plan Name or Plan ID fields. The yellow SIGN HERE arrows and the date under the signature are also in PROD, so they are baseline, not regressions. QA on the new templates fills less than PROD does.'

$hdr += H3 'Reference sets used for every comparison'
$hdr += Tbl @('Set', 'Meaning', 'Where') @(
  @((Bf 'BEFORE'), 'Old template, blank (from `reference/before`). IK Rev 8/2023, Group Rev 1/2020, RJ Rev 7/2023.', '`pdf-library/<form>/1-REFERENCE-BEFORE_...pdf`'),
  @((Af 'AFTER'), 'New template, blank (from dev, `reference/after`). All three Rev 9/2026.', '`pdf-library/<form>/2-REFERENCE-AFTER_...pdf`'),
  @((Pr 'PRODUCTION'), 'What production generated on 2026-12-03 (old template, merged). Real names are masked in every image.', '`pdf-library/<form>/3-PRODUCTION-2026-12-03_...pdf` (original in `reference/Prod -12032026`)'),
  @((Nf 'QA'), 'What QA generated: DocuSign pre-sign, email, Cliff. Run 1 files start with `4-`, retest 2 files with `5-`.', '`pdf-library/<form>/4-QA-RUN1...`, `5-QA-RETEST2...`')
) '14%,50%,36%'

$hdr += H3 'Colour key'
$hdr += Tbl $null @(, @((Pf 'PASS'), (Fa 'FAIL'), (Ob 'OBSERVATION'), (Nr 'NOT RUN'), (Bf 'BEFORE'), (Af 'AFTER'), (Pr 'PRODUCTION'), (Nf 'INFO')))

$hdr += H3 'Questions for Dev (Aashay)'
$hdr += Numbered @(
  'Are the iTag field names in the new templates mapped to the DOE payload? Plan Name, Plan ID, Option 1/2 check boxes and amounts, Section A, Advisor Name, Employer Name merge in PROD and not in QA (Group, RJ), and Option 2 {X} is missing on Individual(k).',
  'Was the QA deployment (task 900866, To Do on 12/3) the full change or only the template files? The templates are served, so some of it is in.',
  'The Per Capita / Pro Rata sub-boxes are gone from the new Group and RJ templates. Is that intended?',
  'Individual(k) Firm Phone merges the advisor (CRD) phone. Which source is wanted: dealer, RIA payment contact, or advisor?'
)

# =====================================================================
#  TAB BUILDERS
# =====================================================================
function RunIdsSection($runs, $intro) {
  $plans = ($runs | ForEach-Object { $_.plan }) -join ', '
  $onbs = ($runs | ForEach-Object { $_.onb }) -join ', '
  $docs = ($runs | Where-Object { $_.cliff } | ForEach-Object { $_.cliff }) -join ', '
  $h = Tbl $null @(
    @((Nf 'Plan IDs'), "[[copy:$plans]]"),
    @((Nf 'Onboarding IDs'), "[[copy:$onbs]]"),
    @((Nf 'Cliff document IDs'), $(if ($docs) { "[[copy:$docs]] (run 1). Retest 2: search by plan ID, see the steps below." } else { 'Not recorded. Search by plan ID.' }))
  ) '18%,82%'
  $rows = @()
  foreach ($r in $runs) {
    $rows += , @("**$($r.run)**", "[[copy:$($r.plan)]]", "[[copy:$($r.onb)]]", $r.biz, $r.cliffTxt, $r.env, $r.state, $r.res)
  }
  $h += Tbl @('Run', 'Plan ID', 'Onboarding ID', 'Sponsor business name', 'Cliff', 'DocuSign envelope', 'DB state (12/4)', 'Result') $rows '6%,8%,19%,15%,12%,18%,10%,12%'
  $h += Para 'Find it in Cliff: open Cliff QA, data source `EDMS_QA`, query **PLAN ID = <plan id>**, open the document typed **ADVISOR FEE OPTIONS**, view or export the PDF. DB state is from `Get-QaPlanStates.ps1` (read only).'
  $h += $intro
  $h
}

function ChannelSection($rows, $note) {
  $h = Para 'The same Advisor Fee Options document leaves the system three ways. The content must be identical in all of them; only the signing marks differ.'
  $h += Tbl @('Channel', 'When', 'What changes vs the one before it') @(
    @((Nf 'DocuSign pre-sign'), 'Before the advisor (or sponsor) signs. Saved from the DocuSign Download menu.', 'Watermark "In Process". No signature stamps. Merge values are already visible, so the field defects show here first.'),
    @((Nf 'Completed email'), 'After the sponsor signs. Mail "Completed: Your documents are ready for download", attachment Advisor Fee Option Form.pdf.', 'Watermark gone, both signatures and dates stamped. Merge values the same as pre-sign.'),
    @((Nf 'Cliff'), 'After the plan is Complete. Cliff QA, EDMS_QA.', 'Same file as the email (differs only by the export timestamp and the PKCS#7 signature).')
  ) '16%,40%,44%'
  $h += H3 'Files per channel'
  $h += Tbl @('Run', 'Channel', 'File', 'Size', 'Template', 'Merge fields', 'Signatures') $rows '7%,13%,30%,9%,12%,15%,14%'
  if ($note) { $h += $note }
  $h
}

function StepsSection($form, $sp, $sponsorSteps) {
  $h = Para "Same flow for all three forms. Only the **Sales Portal picks** (3 fields) and the **sponsor screens** differ. The advisor and dealer screens and their data are the same."
  $h += H3 'Step 0 - Sales Portal picks for this form'
  $h += $sp
  $h += H3 'Advisor flow (in order)'
  $h += Tbl @('#', 'Screen', 'Do', 'Data') @(
    @('1', 'Sales Portal', 'Enter the picks above, Advisor CRD, **retype the email** after the lookup, Generate welcome email **once**. Wait about 60 s.', 'CRD [[copy:6249274]], email [[copy:swapnil.patil@ascensus.com]]'),
    @('2', 'Outlook', 'Open the advisor start mail ("Set up your ... plan"). Click Get started.', 'Not the Welcome mail'),
    @('3', 'Landing + OTP', 'Enter name, email, phone. Email code and phone code: get them from SQL (`Get-QaOtp.ps1 -OnboardingId <id>`), show in chat only. SMS code only after Resend.', 'Swapnil / Patil / [[copy:(714) 307-4266]]'),
    @('4', 'Advisor information', 'CRD lookup fills firm and advisor name. **Retype email.** The advisor name and phone on the PDF come from this lookup, not from what you type.', 'CRD [[copy:6249274]] (A. Reiley Crosby, GREENSPRING ADVISORS, LLC)'),
    @('5', 'Dealer information', 'Dealer CRD must differ from the advisor CRD (error: "Dealer CRD cannot be equal to Advisor CRD").', 'Dealer CRD [[copy:7310482]], street [[copy:1 Test Drive]], Harrisburg, PA, [[copy:17110]], phone [[copy:(714) 307-4266]]'),
    @('6', 'Fund lineup (Group, RJ only)', 'Accept the lineup shown. IK uses Hybrid on its own screen.', 'No data'),
    @('7', 'Fee collection', 'Pick **Collect an asset-based amount from the plan assets** and type the rate. For the Option 1 case pick the flat dollar choice and type the amount.', 'Rate [[copy:0.50]] (prints 0.5 %), flat dollar [[copy:500]] (prints $ 500)'),
    @('8', 'RIA payment contact', 'Fill the firm that receives the fee: firm name, EIN, account number, address, phone if the screen has one (IK has none).', 'Use the dealer row of the data table'),
    @('9', 'Review, acknowledgement', 'Confirm. "Let us do it" opens DocuSign.', ''),
    @('10', 'DocuSign (advisor)', '**Before signing**, download the Advisor Fee Options pre-sign PDF. Then sign and finish.', 'Save as `<run>-docusign-advisor-presign.pdf`')
  ) '4%,16%,50%,30%'
  $h += H3 'Sponsor flow (in order)'
  $h += $sponsorSteps
  $h += H3 'Then verify'
  $h += Numbered @(
    'Run `.\Get-QaPlanStates.ps1`. Wait for **Complete** before you open Cliff. Add the plan to `Docs/PLAN-LEDGER.md` the moment it has an id.',
    'Outlook: Welcome mail and "Completed: Your documents are ready for download" (attachment Advisor Fee Option Form.pdf). Save it.',
    'Cliff QA: query the plan ID, open ADVISOR FEE OPTIONS, export the PDF.',
    'Name the files with the pattern in the **PDF files** section, then work down the **What to verify** table. Compare the three copies page by page.'
  )
  $h
}

function DataSection($rows, $note) {
  $h = H3 'Fixed values (all three forms)'
  $h += Tbl @('Field', 'Value (click to copy)', 'Note') @(
    @('First / last name', '[[copy:Swapnil]] / [[copy:Patil]]', 'Advisor, dealer contact, sponsor, owner'),
    @('Email, every role', '[[copy:swapnil.patil@ascensus.com]]', 'Retype after every CRD lookup'),
    @('Phone', '[[copy:(714) 307-4266]] or digits [[copy:7143074266]]', ''),
    @('Advisor CRD / Dealer CRD', '[[copy:6249274]] / [[copy:7310482]]', 'Dealer must differ from advisor'),
    @('Advisor / dealer street', '[[copy:1 Test Drive]], Harrisburg, Pennsylvania, [[copy:17110]]', 'Pick the state from the list'),
    @('Establishment date, tax year end, owner birth date', '[[copy:01/01/2018]], [[copy:12/31]], [[copy:01/01/1980]]', ''),
    @('Business type', 'LLC', 'Prior non-IRA plan No, taxes Yes, other participants No'),
    @('Option 2 rate / Option 1 flat dollar', '[[copy:0.50]] / [[copy:500]]', 'Prints 0.5 % and $ 500'),
    @('Sponsor SSN (owner)', 'Any synthetic number, area 900', 'Type on screen only. Never write it in a file.')
  ) '28%,42%,30%'
  $h += H3 'Values that must be new for this run (never reuse across plans)'
  $h += $rows
  $h += Para 'Date used in the names: **1204** (Dec 4). Change 1204 to the run date. If "Is this the right EIN?" appears, click Go Back and take a spare EIN from `COPY-PASTE-PROD-AND-QA-RUN-SHEET.md` section 4. That sheet also holds the PRO rules. This report is QA only.'
  if ($note) { $h += $note }
  $h
}

$sponsorIK = Tbl @('#', 'Screen', 'Do', 'Data') @(
  @('1', 'Outlook', 'Open the sponsor start mail ("Set up your Individual(k) plan"). Get started.', ''),
  @('2', 'OTP', 'Email code, then phone code from SQL (chat only).', '[[copy:(714) 307-4266]]'),
  @('3', 'Business information', 'Business name, EIN, address, NAICS, establishment date, tax year end.', 'See the data table'),
  @('4', 'Owner, banking, review', 'Owner details, banking, review.', 'Routing [[copy:011000138]], account [[copy:333555222]], checking'),
  @('5', 'Acknowledgement', 'Continue. If the bar stops at 98 % the document loader is slow (took 64 min on 12/3). Do not restart; recheck in 10 minutes.', ''),
  @('6', 'DocuSign (sponsor)', 'Download the pre-sign copy, sign, finish.', 'Save as `<run>-docusign-sponsor-presign.pdf`')
) '4%,18%,48%,30%'
$sponsorGRP = Tbl @('#', 'Screen', 'Do', 'Data') @(
  @('1', 'Outlook', 'Open the sponsor start mail ("Set up your ... plan"). Get started.', ''),
  @('2', 'OTP', 'Email code, then phone code from SQL (chat only).', '[[copy:(714) 307-4266]]'),
  @('3', 'Business and contacts', 'Business information, payroll contact, limited trustee.', 'See the data table'),
  @('4', 'Banking, employees', 'Banking, one employee, plan design defaults.', 'Routing [[copy:011000138]], account [[copy:333555222]], checking'),
  @('5', 'Review, acknowledgement', 'Continue to the final step.', ''),
  @('6', 'DocuSign (sponsor)', 'Download the pre-sign copy (3 pages for Group, 2 for RJ), sign, finish.', 'Save as `<run>-docusign-sponsor-presign.pdf`')
) '4%,18%,48%,30%'

# =====================================================================
#  INDIVIDUAL(K)
# =====================================================================
$IKruns = @(
  @{ run = 'IK-01'; plan = '550158'; onb = 'da1ba645-709e-4704-95a3-a5366cfd852a'; biz = 'QA SWP 1203 G22 FeeForm IK'; cliff = '36570232'; cliffTxt = 'Doc 36570232 (2 pages)'; env = '9A412B2D-846E-8AC3-8160-ADD0C4C2036B'; state = 'Complete, 8 docs'; res = (Fa 'FAIL') },
  @{ run = 'IK-02'; plan = '550172'; onb = '85e96009-0fff-4809-9046-3e1ee2f9dc79'; biz = 'QA SWP 1203 G22 FeeForm IK2'; cliff = ''; cliffTxt = 'Search plan 550172'; env = 'BC522256-2FC2-870A-8180-F41542C9035F'; state = 'Complete, 8 docs'; res = (Fa 'FAIL') },
  @{ run = 'IK-03'; plan = '551285'; onb = '12db4e63-8a61-47d4-801e-16504852c99a'; biz = 'QA SWP 1207 G22 FeeForm IK3'; cliff = ''; cliffTxt = 'Not final (advisor DocuSign)'; env = 'DFD423C8-B9C8-8051-81F5-8D88D5C6072A'; state = 'Not final (advisor DocuSign)'; res = (Fa 'FAIL Opt2 checkbox') },
  @{ run = 'IK-04'; plan = '553421'; onb = '1f5f8eab-b474-437a-b265-4111be055c48'; biz = 'QA SWP 1208 G22 FeeForm IK4'; cliff = ''; cliffTxt = 'Not final (advisor DocuSign)'; env = 'B55824A3-34F2-8F73-802B-D9C964C40803'; state = 'Not final (advisor DocuSign)'; res = (Pf 'PASS Opt2 checkbox') }
)
$ikVerdict1 = Tbl @('Check', 'Expected', 'Actual (all three channels unless noted)', 'Status') @(
  @('Template revision', 'CP iTags Rev. 9/2026, (c) 2026', 'Matches AFTER, page 1 and 2 footers', (Pf 'PASS')),
  @('Wording', 'Daily "average daily balance", "(pro rata based on/upon account balance)", "payment is issued"', 'Matches AFTER word for word', (Pf 'PASS')),
  @('Section A layout', 'No `*`, no "Check this box" line, no duplicate EIN/Account lines', 'Cleaned, as AFTER', (Pf 'PASS')),
  @('Page 2 trademark line', 'Removed', 'Removed', (Pf 'PASS')),
  @('Option 2 checkbox', '{X} ticked when asset-based fee is chosen', '{O} **unchecked** in DocuSign, email and Cliff', (Fa 'FAIL')),
  @('Option 2 rate', '0.5 %', '0.5 % merged', (Pf 'PASS')),
  @('Section A (8 fields)', 'Firm, EIN, advisor, CRD, account, address, city/state/zip, phone', '7 merged (QA River Dealer, EIN 728891203, account 88001203, 1 Test Drive Harrisburg PA 17110). **Phone shows the advisor CRD phone 4435644600**', (Ob 'OBS')),
  @('Page 2 names', 'Advisor Name and Employer Name filled', 'Filled', (Pf 'PASS')),
  @('Signatures', 'Both stamped with date, watermark gone', 'Both stamped 12/3/2026, watermark gone', (Pf 'PASS')),
  @('Delivery', 'DocuSign, email, Cliff', 'Email 1:18 PM (316,185 B); Cliff doc 36570232 (316,186 B). Sponsor stuck at 98 % for 64 min', (Ob 'PASS, slow'))
) '18%,28%,42%,12%'
$ikVerdict2 = Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template revision and wording', 'Rev. 9/2026 text', 'Matches AFTER (pre-sign advisor, pre-sign sponsor, email)', (Pf 'PASS')),
  @('Option 2 checkbox (rate 0.50 typed)', '{X} ticked', '{O} **unchecked**, same as run 1', (Fa 'FAIL')),
  @('Option 2 rate', '0.5 %', '0.5 % merged', (Pf 'PASS')),
  @('Section A', 'All fields from the RIA payment contact', 'QA Walnut Dealer, EIN 728891210, account 88001209, 610 Walnut Street, advisor and CRD merged', (Pf 'PASS')),
  @('Firm phone', 'Firm or RIA phone', 'Advisor CRD phone again', (Ob 'OBS')),
  @('Page 2 names', 'Filled', 'A. Reiley Crosby / Walnut Sponsor', (Pf 'PASS')),
  @('Signatures', 'Both stamped', 'Both stamped', (Pf 'PASS')),
  @('Delivery', 'Email with the PDF', 'Plan Complete, 8 docs. Email PDF 317,818 B. Cliff not exported in the retest', (Pf 'PASS'))
) '18%,28%,42%,12%'
$ikVerdict3 = Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template revision', 'CP iTags Rev. 9/2026', 'Matches AFTER on advisor DocuSign page 1', (Pf 'PASS')),
  @('Option 2 checkbox (claimed fix)', '{X} ticked when asset-based 0.50% elected', '{O} **still unchecked** on advisor DocuSign pre-sign', (Fa 'FAIL')),
  @('Option 2 rate', '0.5 %', '0.5 % merged', (Pf 'PASS')),
  @('Section A', 'Dealer / RIA payment contact fields', 'QA River Dealer, EIN 728891343, A. Reiley Crosby, CRD 6249274, acct 88001342, 1 Test Drive', (Pf 'PASS')),
  @('Delivery', 'Advisor DocuSign pre-sign enough for checkbox verdict', 'Stopped at advisor DocuSign (Not final). Envelope DFD423C8…', (Ob 'Not final'))
) '18%,28%,42%,12%'
$ikVerdict = (H3 'IK-01 - plan 550158 (run 1)') + $ikVerdict1 + (H3 'IK-02 - plan 550172 (retest 2, all values populated)') + $ikVerdict2 +
  (H3 'IK-04 - plan 553421 (2026-12-08 Ajay Opt2 checkbox retest)') +
  (Callout 'pass' '<b>IK-04:</b> Individual(k) Option 2 checkbox is <b>FIXED</b>. Box CHECKED with <code>0.5 %</code> and Section A merge on advisor DocuSign (envelope <code>B55824A3…</code>). Evidence <code>evidence/IK-04/</code>.') +
  (H3 'IK-03 - plan 551285 (2026-12-07 Opt2 checkbox retest)') + $ikVerdict3 +
  (Callout 'fail' '<b>IK-03:</b> Claimed Individual(k) Option 2 checkbox fix was <b>not</b> fixed at that time. IK-04 on 12/8 confirms the later fix.')

$ikDiff = Tbl @('Area', 'BEFORE (Rev. 8/2023)', 'AFTER / QA (Rev. 9/2026)', 'PRODUCTION 12/3 (old, merged)') @(
  @('Footer', (Bf 'CP IPDU (Rev. 8/2023), (c) 2023'), (Af 'CP iTags (Rev. 9/2026), (c) 2026'), (Pr 'Same as BEFORE')),
  @('Valuation wording', (Bf '"total market value of the Plan as of the last business day of the quarter"'), (Af '"average daily balance of the Plan"'), (Pr 'Same as BEFORE')),
  @('Option headings', (Bf 'No basis text'), (Af '"(pro rata based on / upon account balance)"'), (Pr 'Same as BEFORE')),
  @('Payment wording', (Bf '"a check is issued ..."'), (Af '"payment is issued ..."'), (Pr 'Same as BEFORE')),
  @('Section A', (Bf 'Fields marked `*`, line "*Check this box ...", EIN and Account repeated at the bottom'), (Af 'No `*`, no check-box line, no duplicate lines'), (Pr 'Same as BEFORE, all 8 fields filled')),
  @('Page 2', (Bf 'Trademark line at the bottom'), (Af 'Trademark line removed'), (Pr 'Same as BEFORE')),
  @('Option 2 check box', (Bf 'Blank'), (Af 'Blank'), (Pr '{X} ticked, % filled')),
  @('Plan Name / Plan ID', (Bf 'None'), (Af 'None'), (Pr 'None'))
) '16%,28%,28%,28%'
$ikDiff += Fig 'evidence/compare/pair-IK-before-vs-after-p1.png' 'IK page 1. Left: BEFORE (old, blank). Right: AFTER (new, blank). Read the wording changes in the table above.' 720
$ikDiff += Fig 'evidence/compare/pair-IK-before-vs-after-p2.png' 'IK page 2. Left: BEFORE. Right: AFTER. The trademark line is gone from the right side.' 720

$ikChan = ChannelSection @(
  @('IK-01', 'DocuSign advisor pre-sign', '`4-QA-RUN1-IK-01_plan550158_docusign-advisor-presign.pdf`', '238,821 B', (Pf 'Rev 9/2026'), (Fa 'Opt 2 {O}; Section A merged'), 'None (watermark)'),
  @('IK-01', 'Completed email', '`4-QA-RUN1-IK-01_plan550158_email-signed.pdf`', '316,185 B', (Pf 'Rev 9/2026'), (Fa 'Same as pre-sign'), (Pf 'Both stamped')),
  @('IK-01', 'Cliff (doc 36570232)', '`4-QA-RUN1-IK-01_plan550158_cliff-signed.pdf`', '316,186 B', (Pf 'Rev 9/2026'), (Fa 'Same as email'), (Pf 'Both stamped')),
  @('IK-02', 'DocuSign advisor pre-sign', '`5-QA-RETEST2-IK-02_plan550172_docusign-advisor-presign.pdf`', '239,240 B', (Pf 'Rev 9/2026'), (Fa 'Opt 2 {O}; Section A merged'), 'None (watermark)'),
  @('IK-02', 'DocuSign sponsor pre-sign', '`5-QA-RETEST2-IK-02_plan550172_docusign-sponsor-presign.pdf`', '231,481 B', (Pf 'Rev 9/2026'), (Fa 'Same'), 'Advisor stamped'),
  @('IK-02', 'Completed email', '`5-QA-RETEST2-IK-02_plan550172_email-signed.pdf`', '317,818 B', (Pf 'Rev 9/2026'), (Fa 'Same'), (Pf 'Both stamped'))
) (Callout 'obs' 'Cliff export for IK-02 was not taken. Cliff for IK-01 is a byte-level copy of the email (1 byte of size difference, same content).')

$ikPics = Para 'Each image stacks the same area from four PDFs. Read the coloured bar first: slate = BEFORE, blue = AFTER, teal = PRODUCTION (values masked in light blue), green or red = QA result.'
$ikPics += Fig 'evidence/compare/strip-IK-option2.png' 'Option 2 line. PROD ticks the box and fills the %. QA (red) fills the % but leaves the box unticked.' 700
$ikPics += Fig 'evidence/compare/strip-IK-sectionA.png' 'Section A, Payment Information. PROD and QA both fill the fields; the new layout drops the `*` marks.' 700
$ikPics += Fig 'evidence/compare/strip-IK-signature.png' 'Page 2 name lines. QA (green) fills Advisor Name and Employer Name like PROD does.' 700
$ikPics += Fig 'evidence/compare/pair-IK-prod-vs-qa-p1.png' 'Page 1 full page. Left: PRODUCTION 12/3 (masked). Right: QA retest 2 (plan 550172).' 720
$ikPics += Fig 'evidence/compare/pair-IK-prod-vs-qa-p2.png' 'Page 2 full page. Left: PRODUCTION 12/3 (masked). Right: QA retest 2.' 720

$ikVerify = Para '**Story scope for this form:** replace the Individual(k) Advisor Fee Options and Elections PDF. Dev did not change the questions asked on the screens. Check the PDF only.'
$ikVerify += Tbl @('#', 'What to see in the PDF', 'Where', 'Expected (AFTER)', 'PROD today', 'Run 1', 'Retest 2') @(
  @('V1', 'Revision and copyright', 'Footer p1, p2', 'CP iTags (Rev. 9/2026), (c) 2026', (Pr 'Rev 8/2023, (c) 2023'), (Pf 'PASS'), (Pf 'PASS')),
  @('V2', 'Valuation wording', 'p1 Option 2', '"average daily balance of the Plan"', (Pr 'last business day of the quarter'), (Pf 'PASS'), (Pf 'PASS')),
  @('V3', 'Headings and payment wording', 'p1 Options 1, 2', '"(pro rata ...)", "payment is issued"', (Pr 'a check is issued'), (Pf 'PASS'), (Pf 'PASS')),
  @('V4', 'Section A layout', 'p1', 'No `*`, no check-box line, no duplicates', (Pr '`*` and duplicates'), (Pf 'PASS'), (Pf 'PASS')),
  @('V5', 'Trademark line', 'p2 bottom', 'Gone', (Pr 'Present'), (Pf 'PASS'), (Pf 'PASS')),
  @('V6', '**Option 2 checkbox**', 'p1 Section B', '{X} when asset-based fee is picked', (Pr '{X}'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V7', 'Option 2 rate', 'p1 Section B', 'Typed rate, 0.5 %', (Pr 'Filled'), (Pf 'PASS'), (Pf 'PASS')),
  @('V8', 'Option 1 checkbox and $ amount', 'p1 Section B', '{X} and $ 500 when flat dollar is picked', (Pr 'Not seen'), (Nr 'NOT RUN'), (Nr 'NOT RUN')),
  @('V9', 'Section A: firm, EIN, advisor, CRD, account, address, city/state/zip', 'p1', 'Merged from RIA payment contact and CRD lookup', (Pr 'All filled'), (Pf 'PASS'), (Pf 'PASS')),
  @('V10', 'Firm phone', 'p1 Section A', 'Firm or RIA phone', (Pr 'Filled'), (Ob 'OBS: advisor phone'), (Ob 'OBS: advisor phone')),
  @('V11', 'Advisor Name, Employer Name', 'p2', 'Filled', (Pr 'Filled'), (Pf 'PASS'), (Pf 'PASS')),
  @('V12', 'Signatures, dates, watermark', 'p2', 'Both stamped, watermark gone on completed copies', (Pr 'Same'), (Pf 'PASS'), (Pf 'PASS')),
  @('V13', 'Identical in DocuSign, email, Cliff', 'All', 'Same content, only signing marks differ', (Pr 'n/a'), (Pf 'PASS'), (Pf 'PASS'))
) '4%,20%,10%,24%,16%,13%,13%'
$ikVerify += Para 'Not part of the old or new design, so no check: yellow SIGN HERE arrows and the date under the signature also appear in PROD.'

$ikCases = Tbl @('Case', 'Scenario', 'Expected', 'IK-01', 'IK-02') @(
  @('TC-882650-001', 'Reference PDFs present and compared', 'before, after and PROD files on disk, differences listed', (Pf 'PASS'), (Pf 'PASS')),
  @('TC-882650-002', 'Sales Portal CRD lookup and email overwrite', 'Email retyped; start mail reaches Swapnil', (Pf 'PASS'), (Pf 'PASS')),
  @('TC-882650-003', 'Dealer CRD must differ from advisor CRD', 'Same CRD blocked; 7310482 accepted', (Pf 'PASS'), (Nr 'NOT RUN')),
  @('TC-882650-004', 'New template and wording in DocuSign, email, Cliff', 'Matches AFTER', (Pf 'PASS'), (Pf 'PASS')),
  @('TC-882650-005', 'Option 2 checkbox and rate (V6, V7)', '{X} and 0.5 %', (Fa 'FAIL'), (Fa 'FAIL')),
  @('TC-882650-006', 'Section A and phone (V9, V10)', 'All fields merged, firm phone', (Ob 'OBS'), (Ob 'OBS')),
  @('TC-882650-007', 'Signing tags, both signatures, watermark (V12)', 'Both stamped', (Pf 'PASS'), (Pf 'PASS')),
  @('TC-882650-008', 'Sponsor completion and DocuSign', 'Plan Complete', (Ob 'PASS, 64 min'), (Pf 'PASS')),
  @('TC-882650-009', 'Completed email and Welcome email', 'Both arrive, PDF attached', (Pf 'PASS'), (Pf 'PASS')),
  @('TC-882650-010', 'Cliff copy equals email copy', 'Same content', (Pf 'PASS'), (Nr 'NOT RUN')),
  @('TC-882650-011', 'Option 1 flat dollar path (V8)', '{X} Option 1 and $ 500', (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '16%,32%,26%,13%,13%'

$ikSP = Tbl @('Pick', 'Individual(k)', 'Same for Group and RJ?') @(
  @('Plan type', 'Individual(k) Plan', (Ob 'Different: Group Plan')),
  @('Partner', 'Ascensus', (Pf 'Same')),
  @('Valuation', 'Daily', (Pf 'Same')),
  @('Distribution / compensation', 'Advisor Sold / Fee Based', (Pf 'Same')),
  @('Fiduciary provider', 'Not shown', (Ob 'Different: Group = not Raymond James; RJ = Raymond James')),
  @('Plan status', 'Startup', (Pf 'Same')),
  @('Referral source', 'Google / web search', (Pf 'Same'))
) '24%,36%,40%'
$ikSteps = StepsSection 'IK' $ikSP $sponsorIK

$ikDataRows = Tbl @('Field', 'Value (click to copy)') @(
  @('Business name', '[[copy:QA SWP 1204 Ascensus G22 IK]]'),
  @('Sponsor street, city, state, zip', '[[copy:1 Fake Drive]], Raleigh, North Carolina, [[copy:27601]]'),
  @('Sponsor EIN', '[[copy:27-9991204]]'),
  @('Dealer EIN (must differ from sponsor)', '[[copy:72-9991204]]'),
  @('Dealer account number', '[[copy:88001204]]'),
  @('Sponsor account number', '[[copy:99912041]]'),
  @('NAICS', '[[copy:541511]]')
) '40%,60%'
$ikData = DataSection $ikDataRows $null

$ikPdfs = PdfTable 'IK-Individual-k'

$ikGallery = Gallery @(
  @{ p = 'evidence/IK-FeeBased/01-advisor-start-email-cropped.png'; c = 'Advisor start mail.' },
  @{ p = 'evidence/IK-FeeBased/03-advisor-info-crd6249274.png'; c = 'Advisor information after the CRD lookup.' },
  @{ p = 'evidence/IK-FeeBased/04-dealer-info-crd7310482.png'; c = 'Dealer information with a different CRD.' },
  @{ p = 'evidence/IK-FeeBased/05-advisor-fee-election-highlighted.png'; c = 'Fee election: asset-based, 0.50.' },
  @{ p = 'evidence/IK-FeeBased/06-ria-payment-contact-highlighted.png'; c = 'RIA payment contact. No phone field on this screen.' },
  @{ p = 'evidence/IK-FeeBased/08-docusign-advisor-page1-highlighted.png'; c = 'DocuSign advisor, page 1, before signing. Option 2 box is empty.' },
  @{ p = 'evidence/IK-FeeBased/09-docusign-advisor-signed-highlighted.png'; c = 'DocuSign advisor after signing.' },
  @{ p = 'evidence/IK-FeeBased/13-sponsor-98pct-blocker-highlighted.png'; c = 'Sponsor stopped at 98 % for about 64 minutes.' },
  @{ p = 'evidence/IK-FeeBased/16-email-completed-docs-cropped.png'; c = 'Completed-documents mail, 1:18 PM.' },
  @{ p = 'evidence/IK-FeeBased/17-email-welcome-550158-cropped.png'; c = 'Welcome mail, 1:16 PM.' },
  @{ p = 'evidence/IK-FeeBased/18-cliff-550158-6docs-highlighted.png'; c = 'Cliff QA, plan 550158, documents list.' },
  @{ p = 'evidence/IK-FeeBased/19-cliff-docview-550158-p1-highlighted.png'; c = 'Cliff document view, page 1: Option 2 box empty.' },
  @{ p = 'evidence/IK-FeeBased/20-cliff-docview-550158-p2-highlighted.png'; c = 'Cliff document view, page 2: both signatures.' },
  @{ p = 'evidence/IK-02/email-fee-form-p1.png'; c = 'Retest 2 (plan 550172), email PDF page 1.' },
  @{ p = 'evidence/IK-02/email-fee-form-p2.png'; c = 'Retest 2 (plan 550172), email PDF page 2.' },
  @{ p = 'evidence/IK-04/01-advisor-fees-opt2-0.5pct.png'; c = 'IK-04 advisor fee election: asset-based 0.5% selected.' },
  @{ p = 'evidence/IK-04/02-docusign-p1-opt2-checkbox-PASS.png'; c = 'IK-04 DocuSign page 1: Option 2 checkbox CHECKED with 0.5%.' },
  @{ p = 'evidence/IK-04/09c-opt2-only.png'; c = 'IK-04 crop: Option 2 box checked with 0.5% filled.' },
  @{ p = 'evidence/IK-03/03-opt2-checkbox-crop-FAIL.png'; c = 'IK-03 crop (prior FAIL): Option 2 box unchecked with 0.5 filled.' }
)

# =====================================================================
#  ESSENTIALS GROUP
# =====================================================================
$GRPruns = @(
  @{ run = 'GRP-01'; plan = '550163'; onb = '4b27dc89-2f0e-4331-9f03-2b15e45c95b0'; biz = 'QA SWP 1203 G22 FeeForm Group'; cliff = '36575099'; cliffTxt = 'Doc 36575099 (3 pages)'; env = 'Not recorded'; state = 'Complete, 15 docs'; res = (Fa 'FAIL') },
  @{ run = 'GRP-02'; plan = '550174'; onb = '5e8a7214-caf5-43dd-888e-46c02fa40e3b'; biz = 'QA SWP 1203 G22 FeeForm Group2'; cliff = ''; cliffTxt = 'Search plan 550174'; env = '92F02463-B18A-83BC-8141-6AF908C6030F'; state = 'Complete, 7 docs'; res = (Fa 'FAIL') },
  @{ run = 'GRP-03'; plan = '551286'; onb = '23160a94-773b-48fd-82d5-53085c20bb04'; biz = 'QA SWP 1207 G22 FeeForm GRP3'; cliff = ''; cliffTxt = 'Not final (advisor DocuSign)'; env = '2CF9280D-90CC-84E2-81CC-1C913AC607C1'; state = 'Not final (advisor DocuSign)'; res = (Fa 'FAIL Opt2 + EIN') }
)
$grpVerdict3 = (H3 'GRP-03 - plan 551286 (2026-12-07 blank-merge retest)') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template vs AFTER', '3 pages, UFE iTags Rev. 9/2026; AFCA gone; daily wording; Section A on p1', 'Matches AFTER footer and layout', (Pf 'PASS')),
  @('Plan Name and Plan ID', 'Merged', 'QA SWP 1207 G22 FeeForm GRP3 401k / 551286', (Pf 'PASS')),
  @('Option 2 rate', '0.5 %', '0.5 % filled', (Pf 'PASS')),
  @('Option 2 checkbox', '{X} when asset-based fee selected', 'UNCHECKED while 0.5% fills (same class as RJ/IK)', (Fa 'FAIL')),
  @('Section A (most fields)', 'Firm / EIN / advisor / CRD / account / address / phone', 'Firm, advisor, CRD, acct, address, city/state/zip, phone merge', (Pf 'PASS')),
  @('Firm EIN mapping', '728891345 (RIA dealer EIN)', 'Shows firm name `QA River Dealer` instead of EIN', (Fa 'FAIL')),
  @('Advisor Name (p3)', 'Filled', 'A. Reiley Crosby', (Pf 'PASS')),
  @('Flow', 'Advisor DocuSign enough for merge/checkbox verdict', 'Stopped at advisor pre-sign (Not final)', (Ob 'Not final'))
) '24%,26%,38%,12%')
$grpVerdict = $grpVerdict3 + (Callout 'pass' '<b>GRP-03 vs GRP-01/02:</b> the full blank-merge defect is <b>fixed</b> — Plan Name/ID, 0.5%, and most Section A now populate.') + (Callout 'fail' '<b>Still open on GRP-03:</b> Option 2 checkbox stays empty (same as RJ-03 / IK-03), and Firm EIN maps the dealer <b>name</b> instead of EIN <code>728891345</code>. Evidence: <code>evidence/GRP-03/</code>, PDF 255,393 B SHA256 1C90E6BA….') + (H3 'GRP-01 - plan 550163 (run 1)') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template', '3 pages, UFE iTags Rev. 9/2026, (c) 2026', '3 pages, matches AFTER', (Pf 'PASS')),
  @('AFCA options 3, 4 and Sections C, D', 'Gone', 'Gone', (Pf 'PASS')),
  @('Section A on page 1', 'Moved up, no `*`', 'As AFTER', (Pf 'PASS')),
  @('Plan Name, Plan ID, Option 2, Section A, names', 'Merged', 'Blank. Some inputs were empty in run 1, so retest 2 was needed to prove it', (Fa 'FAIL')),
  @('Signatures', 'Both stamped', 'Both stamped, watermark gone', (Pf 'PASS')),
  @('Delivery', 'DocuSign, email, Cliff', 'Completed mail received. Cliff doc 36575099, 3 pages (323,691 B). Email PDF not saved in run 1', (Pf 'PASS'))
) '24%,26%,38%,12%') + (H3 'GRP-02 - plan 550174 (retest 2, all values populated)') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template', '3 pages, Rev. 9/2026', 'Matches AFTER on pre-sign advisor, pre-sign sponsor and email', (Pf 'PASS')),
  @('Plan Name and Plan ID', 'Merged (PROD does)', 'Blank', (Fa 'FAIL')),
  @('Option 2 checkbox and %', '{X} and 0.5 %', 'Both blank', (Fa 'FAIL')),
  @('Section A (8 fields)', 'Merged from RIA payment contact and CRD', 'All 8 blank', (Fa 'FAIL')),
  @('Advisor Name, Employer Name (page 3)', 'Filled', 'Blank', (Fa 'FAIL')),
  @('Pro Rata / Per Capita sub-boxes', 'Removed by the new template', 'Absent (PROD ticks Pro Rata)', (Ob 'Confirm')),
  @('Signatures', 'Both stamped', 'Both stamped', (Pf 'PASS')),
  @('Delivery', 'Email with the PDF', 'Plan Complete, 7 docs. Email PDF 324,954 B', (Pf 'PASS'))
) '24%,26%,38%,12%') + (Callout 'fail' '**Reading (GRP-01/02):** with every value populated the form was still empty. GRP-03 shows that blank merge is now fixed; Opt2 checkbox + Firm EIN remain.')

$grpDiff = Tbl @('Area', 'BEFORE (Rev. 1/2020, 4 pages)', 'AFTER / QA (Rev. 9/2026, 3 pages)', 'PRODUCTION 12/3 (old, merged)') @(
  @('Footer', (Bf 'UFE Advisor Fee Options and Elections, Rev. 1/2020'), (Af 'UFE ... iTags (Rev. 9/2026), (c) 2026'), (Pr 'Same as BEFORE')),
  @('Pages', (Bf '4'), (Af '3'), (Pr '4')),
  @('Option 2 wording', (Bf '"(not including the Plan''s AFCA)", total market value at last business day'), (Af '"(pro rata based upon account balance)", average daily balance'), (Pr 'Same as BEFORE, filled')),
  @('Payment wording', (Bf '"a check is issued ..."'), (Af '"payment is issued ..."'), (Pr 'Same as BEFORE')),
  @('Per Capita / Pro Rata', (Bf 'Two sub-boxes under Option 2'), (Af 'Removed'), (Pr 'Pro Rata {X}')),
  @('AFCA options 3, 4; Sections C, D', (Bf 'Present'), (Af 'Removed'), (Pr 'Present')),
  @('Section A', (Bf 'Page 2, `*` marks'), (Af 'Page 1, no `*`, clean labels'), (Pr 'Page 2, all 8 filled')),
  @('Other sections', (Bf 'p3-4'), (Af 'p2: 3(38) Investment Manager and Display of Advisor Fees. p3: signatures'), (Pr 'p3-4')),
  @('Plan Name / Plan ID (p1)', (Bf 'Blank'), (Af 'Blank'), (Pr 'Filled'))
) '16%,28%,28%,28%'
for ($i = 1; $i -le 4; $i++) { $grpDiff += Fig "evidence/compare/pair-GRP-before-vs-after-p$i.png" "GRP page $i. Left: BEFORE (old, blank). Right: AFTER (new, blank)$(if($i -eq 4){' - the new form has only 3 pages, so the right side is a grey placeholder'})." 720 }

$grpChan = ChannelSection @(
  @('GRP-01', 'DocuSign advisor pre-sign', '`4-QA-RUN1-GRP-01_plan550163_docusign-advisor-presign.pdf`', '247,423 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), 'None (watermark)'),
  @('GRP-01', 'DocuSign sponsor pre-sign', '`4-QA-RUN1-GRP-01_plan550163_docusign-sponsor-presign.pdf`', '238,558 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), 'Advisor stamped'),
  @('GRP-01', 'Cliff (doc 36575099)', '`4-QA-RUN1-GRP-01_plan550163_cliff-signed.pdf`', '323,691 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), (Pf 'Both stamped')),
  @('GRP-02', 'DocuSign advisor pre-sign', '`5-QA-RETEST2-GRP-02_plan550174_docusign-advisor-presign.pdf`', '247,119 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), 'None (watermark)'),
  @('GRP-02', 'DocuSign sponsor pre-sign', '`5-QA-RETEST2-GRP-02_plan550174_docusign-sponsor-presign.pdf`', '238,757 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), 'Advisor stamped'),
  @('GRP-02', 'Completed email', '`5-QA-RETEST2-GRP-02_plan550174_email-signed.pdf`', '324,954 B', (Pf 'Rev 9/2026'), (Fa 'Blank'), (Pf 'Both stamped')),
  @('GRP-03', 'DocuSign advisor pre-sign', '`6-QA-RETEST3-GRP-03_plan551286_docusign-advisor-presign.pdf`', '255,393 B', (Pf 'Rev 9/2026'), (Fa 'Opt2 {O}; EIN=name'), 'None (watermark)')
) (Callout 'obs' 'GRP-03 stopped at advisor DocuSign (enough for blank-merge / Opt2 / EIN verdict). Sponsor / email / Cliff not taken this pass.')

$grpPics = Para 'Slate = BEFORE, blue = AFTER, teal = PRODUCTION (values masked in light blue), red = QA failure.'
$grpPics += Fig 'evidence/compare/strip-GRP-plan.png' 'Page 1: Plan Name and Plan ID. PROD fills both. QA (plan 550174) leaves both blank.' 700
$grpPics += Fig 'evidence/compare/strip-GRP-option2.png' 'Option 2 line. PROD ticks the box, fills the % and ticks Pro Rata. QA leaves everything blank; the new form has no sub-boxes.' 700
$grpPics += Fig 'evidence/compare/strip-GRP-sectionA.png' 'Section A, Payment Information. PROD fills all 8 fields. QA fills none. The new layout moved to page 1 and dropped the `*`.' 700
$grpPics += Fig 'evidence/compare/strip-GRP-signature.png' 'Name lines at the signature block. PROD fills Advisor Name and Employer Name. QA leaves both blank.' 700
for ($i = 1; $i -le 3; $i++) { $grpPics += Fig "evidence/compare/pair-GRP-prod-vs-qa-p$i.png" "GRP page $i. Left: PRODUCTION 12/3 (old template, masked). Right: QA retest 2 (plan 550174, new template)." 720 }

$grpVerify = Para '**Story scope for this form:** replace the Essentials Group Advisor Fee Options and Elections PDF (4 pages to 3). Remove AFCA options 3 and 4 and Sections C and D. Daily wording. Section A cleaned and moved to page 1. Check the PDF only.'
$grpVerify += Tbl @('#', 'What to see in the PDF', 'Where', 'Expected (AFTER)', 'PROD today', 'Run 1', 'Retest 2') @(
  @('V1', 'Revision, copyright, page count', 'Footer', 'UFE iTags (Rev. 9/2026), (c) 2026, 3 pages', (Pr 'Rev 1/2020, 4 pages'), (Pf 'PASS'), (Pf 'PASS')),
  @('V2', 'AFCA options 3, 4 and Sections C, D', 'p3-4 before', 'Gone', (Pr 'Present'), (Pf 'PASS'), (Pf 'PASS')),
  @('V3', 'Daily wording, "payment is issued"', 'p1 Option 2', '"average daily balance", "payment is issued"', (Pr 'Old wording'), (Pf 'PASS'), (Pf 'PASS')),
  @('V4', 'Section A on page 1, no `*`', 'p1', 'Moved, clean', (Pr 'p2 with `*`'), (Pf 'PASS'), (Pf 'PASS')),
  @('V5', '3(38) and Display of Advisor Fees on p2, signatures p3', 'p2, p3', 'As listed', (Pr 'p3-4'), (Pf 'PASS'), (Pf 'PASS')),
  @('V6', '**Plan Name and Plan ID**', 'p1 top', 'Filled', (Pr 'Filled'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V7', '**Option 2 checkbox**', 'p1 Section B', '{X} when asset-based fee is picked', (Pr '{X}'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V8', '**Option 2 rate**', 'p1 Section B', '0.5 %', (Pr 'Filled'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V9', 'Pro Rata / Per Capita sub-boxes', 'p1 Section B', 'Removed in the new template', (Pr 'Pro Rata {X}'), (Ob 'Confirm'), (Ob 'Confirm')),
  @('V10', '**Section A (8 fields)**', 'p1', 'Merged', (Pr 'All filled'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V11', '**Advisor Name, Employer Name**', 'p3', 'Filled', (Pr 'Filled'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V12', 'Signatures, dates, watermark', 'p3', 'Both stamped, watermark gone on completed copies', (Pr 'Same'), (Pf 'PASS'), (Pf 'PASS')),
  @('V13', 'Identical in DocuSign, email, Cliff', 'All', 'Same content', (Pr 'n/a'), (Pf 'PASS'), (Pf 'PASS')),
  @('V14', 'Option 1 checkbox and $ amount', 'p1', '{X} and $ 500 when flat dollar is picked', (Pr 'Not seen'), (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '4%,20%,10%,24%,16%,13%,13%'

$grpCases = Tbl @('Case', 'Scenario', 'Expected', 'GRP-01', 'GRP-02') @(
  @('GRP-TC-01', 'Reference PDFs present and compared', 'before, after, PROD on disk', (Pf 'PASS'), (Pf 'PASS')),
  @('GRP-TC-02', 'Group flow reaches DocuSign for advisor and sponsor', 'Both signatures possible', (Pf 'PASS'), (Pf 'PASS')),
  @('GRP-TC-03', 'New template: 3 pages, AFCA removed, daily wording, Section A on p1', 'Matches AFTER', (Pf 'PASS'), (Pf 'PASS')),
  @('GRP-TC-04', 'Plan Name, Plan ID merged (V6)', 'Filled', (Fa 'FAIL'), (Fa 'FAIL')),
  @('GRP-TC-05', 'Option 2 checkbox and rate (V7, V8)', '{X}, 0.5 %', (Fa 'FAIL'), (Fa 'FAIL')),
  @('GRP-TC-06', 'Section A merge (V10)', '8 fields', (Fa 'FAIL'), (Fa 'FAIL')),
  @('GRP-TC-07', 'Advisor Name, Employer Name (V11)', 'Filled', (Fa 'FAIL'), (Fa 'FAIL')),
  @('GRP-TC-08', 'Signatures and watermark (V12)', 'Both stamped', (Pf 'PASS'), (Pf 'PASS')),
  @('GRP-TC-09', 'Completed email and Cliff copy (V13)', 'Content identical', (Pf 'PASS'), (Pf 'PASS')),
  @('GRP-TC-10', 'Option 1 flat dollar path', '{X}, $ 500', (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '14%,38%,20%,14%,14%'

$grpSP = Tbl @('Pick', 'Essentials Group', 'Same as IK?') @(
  @('Plan type', 'Group Plan', (Ob 'Different: IK = Individual(k) Plan')),
  @('Partner', 'Ascensus', (Pf 'Same')),
  @('Valuation', 'Daily', (Pf 'Same')),
  @('Distribution / compensation', 'Advisor Sold / Fee Based', (Pf 'Same')),
  @('Fiduciary service provider', '**Not Raymond James** (the Ascensus choice)', (Ob 'Different: RJ = Raymond James')),
  @('Plan status', 'Startup', (Pf 'Same')),
  @('Referral source', 'Google / web search', (Pf 'Same'))
) '24%,36%,40%'
$grpSteps = StepsSection 'GRP' $grpSP $sponsorGRP
$grpDataRows = Tbl @('Field', 'Value (click to copy)') @(
  @('Business name', '[[copy:QA SWP 1204 Ascensus G22 Group]]'),
  @('Sponsor street, city, state, zip', '[[copy:2 Fake Drive]], Portland, Oregon, [[copy:97201]]'),
  @('Sponsor EIN', '[[copy:36-9991204]]'),
  @('Dealer EIN (must differ from sponsor)', '[[copy:74-9991204]]'),
  @('Dealer account number', '[[copy:88011204]]'),
  @('Sponsor account number', '[[copy:99912042]]'),
  @('NAICS', '[[copy:541810]]')
) '40%,60%'
$grpData = DataSection $grpDataRows $null
$grpPdfs = PdfTable 'GRP-Essentials-Group'
$grpGallery = Gallery @(
  @{ p = 'evidence/Group-Ascensus/grp-01-advisor-info.png'; c = 'Advisor information (run 1).' },
  @{ p = 'evidence/Group-Ascensus/grp-02-dealer-info.png'; c = 'Dealer information.' },
  @{ p = 'evidence/Group-Ascensus/grp-03-fund-lineup.png'; c = 'Fund lineup screen.' },
  @{ p = 'evidence/Group-Ascensus/grp-04-fee-collection.png'; c = 'Fee collection choice.' },
  @{ p = 'evidence/Group-Ascensus/grp-05-ria-payment-filled.png'; c = 'RIA payment contact, filled.' },
  @{ p = 'evidence/Group-Ascensus/grp-06-advisor-ack.png'; c = 'Advisor acknowledgement.' },
  @{ p = 'evidence/Group-Ascensus/grp-07-docusign-p1.png'; c = 'DocuSign advisor, page 1.' },
  @{ p = 'evidence/Group-Ascensus/grp-08-advisor-all-set.png'; c = 'Advisor finished.' },
  @{ p = 'evidence/Group-Ascensus/grp-10-sponsor-final-step.png'; c = 'Sponsor final step.' },
  @{ p = 'evidence/Group-Ascensus/grp-11-sponsor-docusign.png'; c = 'DocuSign sponsor document.' },
  @{ p = 'evidence/Group-Ascensus/grp-12-sponsor-docusign-signed.png'; c = 'DocuSign sponsor signed.' },
  @{ p = 'evidence/Group-Ascensus/grp-14-email-completed.png'; c = 'Completed-documents mail.' },
  @{ p = 'evidence/Group-Ascensus/grp-15-cliff-results.png'; c = 'Cliff QA results for plan 550163.' },
  @{ p = 'evidence/Group-Ascensus/grp-16-cliff-docview-p1.png'; c = 'Cliff document view, page 1.' },
  @{ p = 'evidence/Group-Ascensus/grp-16-cliff-docview-p3.png'; c = 'Cliff document view, page 3: signatures.' },
  @{ p = 'evidence/GRP-02/email-fee-form-p1.png'; c = 'Retest 2 (plan 550174), email PDF page 1: blank.' },
  @{ p = 'evidence/GRP-02/email-fee-form-p3.png'; c = 'Retest 2 (plan 550174), email PDF page 3: names blank.' },
  @{ p = 'evidence/GRP-03/01-advisor-fees-opt2-0.5pct.png'; c = 'GRP-03 advisor fee election: asset-based 0.50%.' },
  @{ p = 'evidence/GRP-03/11-crop-plan-header.png'; c = 'GRP-03: Plan Name + Plan ID 551286 merged (blank-merge FIXED).' },
  @{ p = 'evidence/GRP-03/09c-opt2-only.png'; c = 'GRP-03: Option 2 checkbox empty while 0.5% fills.' },
  @{ p = 'evidence/GRP-03/10-crop-sectionA.png'; c = 'GRP-03 Section A: most fields merge; Firm EIN shows firm name.' },
  @{ p = 'evidence/GRP-03/08-pdf-render-p1.png'; c = 'GRP-03 advisor pre-sign PDF page 1 render.' }
)

# =====================================================================
#  RAYMOND JAMES
# =====================================================================
$RJruns = @(
  @{ run = 'RJ-01'; plan = '550164'; onb = '146e8ab2-0092-4856-bc87-ec643542a86c'; biz = 'QA SWP 1203 G22 FeeForm RJ'; cliff = '36578083'; cliffTxt = 'Doc 36578083 (2 pages)'; env = '66FC2741-70C0-859D-8019-3ECDFAC7032C'; state = 'Complete, 7 docs'; res = (Fa 'FAIL') },
  @{ run = 'RJ-02'; plan = '550175'; onb = '77d4b943-331e-4fb5-8306-1566db8532f3'; biz = 'QA SWP 1203 G22 FeeForm RJ2'; cliff = ''; cliffTxt = 'Search plan 550175'; env = '91B72411-F9C6-855A-81EF-6278BEC603B5'; state = 'Complete, 7 docs'; res = (Fa 'FAIL') },
  @{ run = 'RJ-03'; plan = '551284'; onb = '9d575528-929c-4c7b-9041-846d3b785a55'; biz = 'QA SWP 1207 G22 FeeForm RJ3'; cliff = ''; cliffTxt = 'Complete, 12 docs'; env = 'A12F2C10-16D9-84E8-81AE-A1D810C70713'; state = 'Complete, 12 docs'; res = (Fa 'FAIL Opt2 box') }
)
$rjVerdict = (H3 'RJ-03 - plan 551284 (2026-12-07 retest after Aashay RJ-only fix) — corrected') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template vs AFTER', '2 pages, h.PAI Raymond James iTags Rev. 9/2026; AFCA/sub-boxes removed; daily wording; payment is issued', 'Matches AFTER footer and wording', (Pf 'PASS')),
  @('Plan Name / Plan ID vs PROD', 'Merged (PROD fills these)', 'QA SWP 1207 G22 FeeForm RJ3 401k / 551284', (Pf 'PASS')),
  @('Option 2 checkbox vs PROD', '{X} when asset-based fee picked (PROD has {X})', 'UNCHECKED on DocuSign, download PDF, and rendered pages', (Fa 'FAIL')),
  @('Option 2 % rate', '0.5 %', '0.5 % filled', (Pf 'PASS')),
  @('Section A (firm/EIN/advisor/address/phone)', 'Merged like PROD', 'QA River Dealer, 728891203, A. Reiley Crosby, 1 Test Drive, Harrisburg PA 17110, 7143074266', (Pf 'PASS')),
  @('CRD No. / Account Number', 'Merged when provided (PROD filled)', 'Blank on PDF (OBS; account 88001203 typed)', (Ob 'OBS')),
  @('3(38) Investment Manager', 'Static {X} on AFTER / PROD', 'Present on Rev. 9/2026 template', (Pf 'PASS')),
  @('Page 2 Advisor Name', 'Filled', 'A. Reiley Crosby on pre-sign PDF', (Pf 'PASS')),
  @('Advisor + Sponsor DocuSign', 'Both sign', 'Both signing_complete; plan Complete, 12 docs', (Pf 'PASS')),
  @('Completed email / Cliff signed PDF', 'Signed archive (watermark gone)', 'Completed email not received; attached download SHA matches advisor pre-sign (In Process)', (Ob 'Pending signed archive'))
) '24%,26%,38%,12%') + (Callout 'fail' '<b>Corrected:</b> RJ blank text merge mostly fixed, but <b>Option 2 checkbox is still UNCHECKED</b> while 0.5% fills — same pattern as IK Defect 1. PROD baseline has Option 2 checked. Evidence: <code>evidence/RJ-03/07-user-opt2-checkbox-FAIL.png</code>, <code>09c-opt2-only.png</code>, PDF SHA256 E5EDA10C… (242,895 B).') + (H3 'RJ-01 - plan 550164 (run 1, pre-fix)') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template', '2 pages, h.PAI Raymond James iTags Rev. 9/2026, (c) 2026', '2 pages, matches AFTER', (Pf 'PASS')),
  @('AFCA text and Per Capita / Pro Rata', 'Removed', 'Removed', (Pf 'PASS')),
  @('3(38) Investment Manager box', '{X} pre-checked', '{X}', (Pf 'PASS')),
  @('Plan Name, Plan ID, Option 2, Section A, names', 'Merged', 'Blank', (Fa 'FAIL')),
  @('Signatures', 'Both stamped', 'Both stamped', (Pf 'PASS')),
  @('Delivery', 'DocuSign, email, Cliff', 'Email 393,484 B; Cliff doc 36578083 (393,485 B)', (Pf 'PASS'))
) '24%,26%,38%,12%') + (H3 'RJ-02 - plan 550175 (retest 2, pre-fix)') + (Tbl @('Check', 'Expected', 'Actual', 'Status') @(
  @('Template', '2 pages, Rev. 9/2026', 'Matches AFTER', (Pf 'PASS')),
  @('3(38) box', '{X} static', '{X}', (Pf 'PASS')),
  @('Plan Name and Plan ID', 'Merged', 'Blank', (Fa 'FAIL')),
  @('Option 2 checkbox and %', '{X}, 0.5 %', 'Blank', (Fa 'FAIL')),
  @('Section A (8 fields)', 'Merged', 'All blank', (Fa 'FAIL')),
  @('Advisor Name, Employer Name (page 2)', 'Filled', 'Blank', (Fa 'FAIL')),
  @('Signatures', 'Both stamped', 'Both stamped', (Pf 'PASS')),
  @('Delivery', 'Email with the PDF', 'Plan Complete, 7 docs. Email PDF 393,639 B', (Pf 'PASS'))
) '24%,26%,38%,12%')

$rjDiff = Tbl @('Area', 'BEFORE (Rev. 7/2023, 2 pages)', 'AFTER / QA (Rev. 9/2026, 2 pages)', 'PRODUCTION 12/3 (old, merged)') @(
  @('Footer', (Bf 'UFE ... Raymond James, Rev. 7/2023'), (Af 'UFE ... h.PAI Raymond James iTags (Rev. 9/2026), (c) 2026'), (Pr 'Same as BEFORE')),
  @('Option 2 wording', (Bf '"(not including the Plan''s AFCA)", last business day of the quarter'), (Af '"(pro rata based upon account balance)", average daily balance'), (Pr 'Same as BEFORE, filled')),
  @('Payment wording', (Bf '"a check is issued ..."'), (Af '"payment is issued ..."'), (Pr 'Same as BEFORE')),
  @('Per Capita / Pro Rata', (Bf 'Two sub-boxes'), (Af 'Removed'), (Pr 'Pro Rata {X}')),
  @('Section A', (Bf '`*` marks, check-box line'), (Af 'Clean, no `*`'), (Pr 'All 8 filled')),
  @('3(38) Investment Manager', (Bf '{X} pre-checked'), (Af '{X} pre-checked'), (Pr '{X}')),
  @('Page 2 name line', (Bf 'Employer line'), (Af '"Employer Name" line'), (Pr 'Filled')),
  @('Plan Name / Plan ID (p1)', (Bf 'Blank'), (Af 'Blank'), (Pr 'Filled'))
) '16%,28%,28%,28%'
for ($i = 1; $i -le 2; $i++) { $rjDiff += Fig "evidence/compare/pair-RJ-before-vs-after-p$i.png" "RJ page $i. Left: BEFORE (old, blank). Right: AFTER (new, blank)." 720 }

$rjChan = ChannelSection @(
  @('RJ-03', 'DocuSign / download PDF', '`6-QA-RETEST3-RJ-03_plan551284_docusign-advisor-presign.pdf` (+ cliff-or-download twin)', '242,895 B', (Pf 'Rev 9/2026'), (Fa 'Plan/ID + 0.5% + Sec A; Opt2 box empty'), 'In Process watermark'),
  @('RJ-01', 'DocuSign advisor pre-sign', '`4-QA-RUN1-RJ-01_plan550164_docusign-advisor-presign.pdf`', '318,436 B', (Pf 'Rev 9/2026'), (Fa 'Blank, 3(38) {X}'), 'None (watermark)'),
  @('RJ-01', 'DocuSign sponsor pre-sign', '`4-QA-RUN1-RJ-01_plan550164_docusign-sponsor-presign.pdf`', '307,875 B', (Pf 'Rev 9/2026'), (Fa 'Same'), 'Advisor stamped'),
  @('RJ-01', 'Completed email', '`4-QA-RUN1-RJ-01_plan550164_email-signed.pdf`', '393,484 B', (Pf 'Rev 9/2026'), (Fa 'Same'), (Pf 'Both stamped')),
  @('RJ-01', 'Cliff (doc 36578083)', '`4-QA-RUN1-RJ-01_plan550164_cliff-signed.pdf`', '393,485 B', (Pf 'Rev 9/2026'), (Fa 'Same'), (Pf 'Both stamped')),
  @('RJ-02', 'DocuSign advisor pre-sign', '`5-QA-RETEST2-RJ-02_plan550175_docusign-advisor-presign.pdf`', '318,436 B', (Pf 'Rev 9/2026'), (Fa 'Blank, 3(38) {X}'), 'None (watermark)'),
  @('RJ-02', 'DocuSign sponsor pre-sign', '`5-QA-RETEST2-RJ-02_plan550175_docusign-sponsor-presign.pdf`', '308,376 B', (Pf 'Rev 9/2026'), (Fa 'Same'), 'Advisor stamped'),
  @('RJ-02', 'Completed email', '`5-QA-RETEST2-RJ-02_plan550175_email-signed.pdf`', '393,639 B', (Pf 'Rev 9/2026'), (Fa 'Same'), (Pf 'Both stamped'))
) (Callout 'fail' 'RJ-03 PDF is smaller (242,895 B) because text fields merge, but Option 2 checkbox stays empty. Download file SHA matches advisor pre-sign.')

$rjPics = Para 'Slate = BEFORE, blue = AFTER, teal = PRODUCTION (values masked), red = failure. RJ-03: text merge improved; Option 2 checkbox still FAIL.'
$rjPics += Fig 'evidence/RJ-03/07-user-opt2-checkbox-FAIL.png' 'RJ-03 FAIL: Option 2 checkbox empty while 0.5% is filled (Swapnil annotation).' 720
$rjPics += Fig 'evidence/RJ-03/09c-opt2-only.png' 'RJ-03 PDF crop: Option 2 box unchecked + 0.5% filled.' 720
$rjPics += Fig 'evidence/RJ-03/08-pdf-render-p1.png' 'RJ-03 rendered page 1 from download/DocuSign PDF (In Process).' 720
$rjPics += Fig 'evidence/RJ-03/01-docusign-advisor-page1-merge-PASS.png' 'RJ-03 DocuSign advisor page 1: Plan/ID and Section A merge; Opt2 box empty.' 720
$rjPics += Fig 'evidence/RJ-03/05-docusign-sponsor-feeform-page1-PASS.png' 'RJ-03 DocuSign sponsor page 1: same — Opt2 box empty, 0.5% filled.' 720
$rjPics += Fig 'evidence/RJ-03/03-docusign-sectionA-338.png' 'RJ-03 Section A + 3(38). OBS: CRD and Account blank.' 720
$rjPics += Fig 'evidence/RJ-03/02-docusign-footer-RJ-template.png' 'RJ-03 footer: h.PAI Raymond James iTags (Rev. 9/2026).' 720
$rjPics += Fig 'evidence/RJ-03/06-sponsor-allset-signing_complete.png' 'RJ-03 sponsor All Set after signing_complete.' 720
$rjPics += Fig 'evidence/compare/strip-RJ-option2.png' 'PROD Option 2 CHECKED vs pre-fix RJ-02 blank (baseline strip).' 700
$rjPics += Fig 'evidence/compare/strip-RJ-plan.png' 'Pre-fix strips: Plan Name/ID blank on QA 550175 vs PROD filled.' 700
$rjPics += Fig 'evidence/compare/strip-RJ-sectionA.png' 'Pre-fix: Section A blank on QA vs PROD filled.' 700
for ($i = 1; $i -le 2; $i++) { $rjPics += Fig "evidence/compare/pair-RJ-prod-vs-qa-p$i.png" "Pre-fix RJ page $i. Left: PRODUCTION 12/3 (masked). Right: QA retest 2 (plan 550175)." 720 }

$rjVerify = Para '**Story scope for this form:** replace the Raymond James Group Advisor Fee Options and Elections PDF (2 pages). Remove AFCA text and the Per Capita / Pro Rata choices. Daily wording. Section A cleaned. 3(38) box pre-checked. Check the PDF only.'
$rjVerify += Tbl @('#', 'What to see in the PDF', 'Where', 'Expected (AFTER)', 'PROD today', 'Run 1 / 2', 'RJ-03') @(
  @('V1', 'Revision, copyright, page count', 'Footer', 'h.PAI Raymond James iTags (Rev. 9/2026), (c) 2026, 2 pages', (Pr 'Rev 7/2023'), (Pf 'PASS'), (Pf 'PASS')),
  @('V2', 'AFCA text and Per Capita / Pro Rata choices', 'p1 Option 2', 'Removed', (Pr 'Present'), (Pf 'PASS'), (Pf 'PASS')),
  @('V3', 'Daily wording, "payment is issued"', 'p1 Option 2', '"average daily balance", "payment is issued"', (Pr 'Old wording'), (Pf 'PASS'), (Pf 'PASS')),
  @('V4', 'Section A clean, no `*`', 'p1', 'As AFTER', (Pr '`*` marks'), (Pf 'PASS'), (Pf 'PASS')),
  @('V5', '3(38) Investment Manager box', 'p1 Section B', '{X} pre-checked', (Pr '{X}'), (Pf 'PASS'), (Pf 'PASS')),
  @('V6', '**Plan Name and Plan ID**', 'p1 top', 'Filled', (Pr 'Filled'), (Fa 'FAIL'), (Pf 'PASS')),
  @('V7', '**Option 2 checkbox**', 'p1 Section B', '{X} when asset-based fee is picked', (Pr '{X}'), (Fa 'FAIL'), (Fa 'FAIL')),
  @('V8', '**Option 2 rate**', 'p1 Section B', '0.5 %', (Pr 'Filled'), (Fa 'FAIL'), (Pf 'PASS')),
  @('V9', 'Pro Rata / Per Capita sub-boxes', 'p1', 'Removed in the new template', (Pr 'Pro Rata {X}'), (Ob 'Confirm'), (Pf 'PASS')),
  @('V10', '**Section A (firm/EIN/address/phone)**', 'p1', 'Merged', (Pr 'All filled'), (Fa 'FAIL'), (Pf 'PASS')),
  @('V10b', 'CRD No. / Account Number', 'p1 Section A', 'Merged when provided', (Pr 'Filled'), (Fa 'FAIL'), (Ob 'OBS blank')),
  @('V11', '**Advisor Name, Employer Name**', 'p2', 'Filled', (Pr 'Filled'), (Fa 'FAIL'), (Ob 'Advisor name yes; Employer on completed PDF TBD')),
  @('V12', 'Signatures, dates, watermark', 'p2', 'Both stamped, watermark gone on completed copies', (Pr 'Same'), (Pf 'PASS'), (Ob 'Signed; archive PDF pending')),
  @('V13', 'Identical in DocuSign, email, Cliff', 'All', 'Same content', (Pr 'n/a'), (Pf 'PASS'), (Ob 'Email not received')),
  @('V14', 'Option 1 checkbox and $ amount', 'p1', '{X} and $ 500 when flat dollar is picked', (Pr 'Not seen'), (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '4%,18%,10%,22%,14%,14%,18%'

$rjCases = Tbl @('Case', 'Scenario', 'Expected', 'RJ-01/02', 'RJ-03') @(
  @('RJ-TC-01', 'Reference PDFs present and compared', 'before, after, PROD on disk', (Pf 'PASS'), (Pf 'PASS')),
  @('RJ-TC-02', 'Raymond James picked as fiduciary provider; flow reaches DocuSign', 'Advisor DocuSign opens', (Pf 'PASS'), (Pf 'PASS')),
  @('RJ-TC-03', 'New template: 2 pages, AFCA and sub-boxes removed, daily wording', 'Matches AFTER', (Pf 'PASS'), (Pf 'PASS')),
  @('RJ-TC-04', '3(38) box / RJ text (V5)', '{X} / Raymond James', (Pf 'PASS'), (Pf 'PASS')),
  @('RJ-TC-05', 'Plan Name, Plan ID merged (V6)', 'Filled', (Fa 'FAIL'), (Pf 'PASS')),
  @('RJ-TC-06', 'Option 2 checkbox (V7)', '{X}', (Fa 'FAIL'), (Fa 'FAIL')),
  @('RJ-TC-06b', 'Option 2 rate (V8)', '0.5 %', (Fa 'FAIL'), (Pf 'PASS')),
  @('RJ-TC-07', 'Section A merge (V10)', 'Firm fields', (Fa 'FAIL'), (Pf 'PASS')),
  @('RJ-TC-08', 'Advisor Name, Employer Name (V11)', 'Filled', (Fa 'FAIL'), (Ob 'Advisor name PASS')),
  @('RJ-TC-09', 'Signatures and watermark (V12)', 'Stamped', (Pf 'PASS'), (Ob 'Signed; archive TBD')),
  @('RJ-TC-10', 'Completed email and Cliff copy (V13)', 'Content identical', (Pf 'PASS'), (Ob 'Email not received')),
  @('RJ-TC-11', 'Option 1 flat dollar path', '{X}, $ 500', (Nr 'NOT RUN'), (Nr 'NOT RUN'))
) '14%,36%,18%,16%,16%'

$rjSP = Tbl @('Pick', 'Raymond James', 'Same as IK?') @(
  @('Plan type', 'Group Plan', (Ob 'Different: IK = Individual(k) Plan')),
  @('Partner', 'Ascensus', (Pf 'Same')),
  @('Valuation', 'Daily', (Pf 'Same')),
  @('Distribution / compensation', 'Advisor Sold / Fee Based', (Pf 'Same')),
  @('Fiduciary service provider', '**Raymond James** (hidden on IK and Level Commission)', (Ob 'Different: Group = not Raymond James')),
  @('Plan status', 'Startup', (Pf 'Same')),
  @('Referral source', 'Google / web search', (Pf 'Same'))
) '24%,36%,40%'
$rjSteps = StepsSection 'RJ' $rjSP $sponsorGRP
$rjDataRows = Tbl @('Field', 'Value (click to copy)') @(
  @('Business name', '[[copy:QA SWP 1204 RJ G22 Group]]'),
  @('Sponsor street, city, state, zip', '[[copy:3 Fake Drive]], Charlotte, North Carolina, [[copy:28202]]'),
  @('Sponsor EIN', '[[copy:45-9991204]]'),
  @('Dealer EIN (must differ from sponsor)', '[[copy:76-9991204]]'),
  @('Dealer account number', '[[copy:88021204]]'),
  @('Sponsor account number', '[[copy:99912043]]'),
  @('NAICS', '[[copy:512110]]')
) '40%,60%'
$rjData = DataSection $rjDataRows $null
$rjPdfs = PdfTable 'RJ-Raymond-James'
$rjGallery = Gallery @(
  @{ p = 'evidence/Group-RJ/rj-00-sales-portal.png'; c = 'Sales Portal picks with Raymond James as fiduciary provider.' },
  @{ p = 'evidence/Group-RJ/rj-all-set.png'; c = 'Flow finished.' },
  @{ p = 'evidence/Group-RJ/docusign-fee-form-advisor-p1.png'; c = 'DocuSign advisor pre-sign, page 1 (plan 550164).' },
  @{ p = 'evidence/Group-RJ/docusign-fee-form-advisor-p2.png'; c = 'DocuSign advisor pre-sign, page 2.' },
  @{ p = 'evidence/Group-RJ/docusign-fee-form-sponsor-p1.png'; c = 'DocuSign sponsor pre-sign, page 1.' },
  @{ p = 'evidence/Group-RJ/cliff-fee-form-p1.png'; c = 'Cliff export, page 1.' },
  @{ p = 'evidence/Group-RJ/cliff-fee-form-p2.png'; c = 'Cliff export, page 2.' },
  @{ p = 'evidence/RJ-02/email-fee-form-p1.png'; c = 'Retest 2 (plan 550175), email PDF page 1: blank except 3(38).' },
  @{ p = 'evidence/RJ-02/email-fee-form-p2.png'; c = 'Retest 2 (plan 550175), email PDF page 2: names blank.' },
  @{ p = 'evidence/RJ-03/01-docusign-advisor-page1-merge-PASS.png'; c = 'RJ-03 (plan 551284): advisor DocuSign page 1 merge PASS.' },
  @{ p = 'evidence/RJ-03/03-docusign-sectionA-338.png'; c = 'RJ-03 Section A + 3(38); CRD/Account OBS blank.' },
  @{ p = 'evidence/RJ-03/02-docusign-footer-RJ-template.png'; c = 'RJ-03 footer Rev. 9/2026 Raymond James.' }
)

# =====================================================================
#  LINKS + ASSEMBLY
# =====================================================================
# rows above carry raw anchors: rebuild that table with raw cells
$links = Tbl @('What', 'Link') @(
  @('Story 882650', @{ raw = $true; t = "<a href=`"$($TFS)882650`">$($TFS)882650</a>" }),
  @('QA task 900867', @{ raw = $true; t = "<a href=`"$($TFS)900867`">$($TFS)900867</a>" }),
  @('Dev task 900865 (Aashay)', @{ raw = $true; t = "<a href=`"$($TFS)900865`">$($TFS)900865</a>" }),
  @('QA deployment 900866 / PRO deployment 900869', @{ raw = $true; t = "<a href=`"$($TFS)900866`">900866</a>, <a href=`"$($TFS)900869`">900869</a>" }),
  @('QA Sales Portal', @{ raw = $true; t = '<a href="https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74">retsupport-qax.unqork.io</a>' }),
  @('DocuSign demo', @{ raw = $true; t = '<a href="https://apps-d.docusign.com/">apps-d.docusign.com</a>' }),
  @('Cliff QA (EDMS_QA)', @{ raw = $true; t = '<a href="http://cliff.qa.internal.ascensus.com/edms/Main.aspx?DataSource=EDMS_QA">cliff.qa.internal.ascensus.com</a>' }),
  @('Outlook web', @{ raw = $true; t = '<a href="https://outlook.office.com/mail/">outlook.office.com</a>' }),
  @('Story folder files', '`README.md`, `observations.md`, `run-log.md`, `test-cases.md`, `test-plan.md`, `COPY-PASTE-PROD-AND-QA-RUN-SHEET.md` (PRO rules live there)'),
  @('Compare images', '`evidence/compare/` (strips and page pairs; PROD values masked)'),
  @('PDF library', '`pdf-library/IK-Individual-k`, `pdf-library/GRP-Essentials-Group`, `pdf-library/RJ-Raymond-James`')
) '30%,70%'
# the raw cell in the header table for the TFS link
$hdr = $hdr

function MakeTab($id, $title, $runs, $intro, $verdict, $diff, $chan, $pics, $verify, $cases, $steps, $data, $pdfs, $gallery) {
  @{ Id = $id; Title = $title; Sections = @(
    @{ Id = 's1'; Title = '1 Traceability'; Html = (RunIdsSection $runs $intro) },
    @{ Id = 's2'; Title = '2 Execution verdict'; Html = $verdict },
    @{ Id = 's3'; Title = '3 Template difference'; Html = $diff },
    @{ Id = 's4'; Title = '4 Output channels'; Html = $chan },
    @{ Id = 's5'; Title = '5 Compare images'; Html = $pics },
    @{ Id = 's6'; Title = '6 Scope and what to verify'; Html = $verify },
    @{ Id = 's7'; Title = '7 Test cases'; Html = $cases },
    @{ Id = 's8'; Title = '8 Manual steps'; Html = $steps },
    @{ Id = 's9'; Title = '9 Copy-paste data'; Html = $data },
    @{ Id = 's10'; Title = '10 PDF files'; Html = $pdfs },
    @{ Id = 's11'; Title = '11 QA gallery'; Html = $gallery },
    @{ Id = 's12'; Title = '12 Links'; Html = $links }
  ) }
}

$ikIntro = Para 'Run 1 used one value per screen. Retest 2 typed every value. **IK-03 (12/7)** still FAIL. **IK-04 (12/8)** after Ajay fix: Option 2 checkbox **CHECKED** with 0.5% on plan 553421 advisor DocuSign.'
$grpIntro = Para 'Run 1 / retest 2 (12/3) showed a full blank form. **GRP-03 (12/7 evening)** retested Essentials Group: **blank merge is fixed**, but **Option 2 checkbox stays UNCHECKED** while 0.5% fills, and **Firm EIN maps the dealer name** instead of EIN.'
$rjIntro = Para 'Run 1 / retest 2 (12/3) failed merge (blank except 3(38)). **RJ-03 (12/7)** after Aashay G2.2 RJ-only fix: text fields now merge, but **Option 2 checkbox stays UNCHECKED** while 0.5% fills (corrected after Swapnil review). Plan Complete, 12 docs.'

$tfsComment = Get-Content (Join-Path $PSScriptRoot '900867-tfs-comment.html') -Raw
$footer = "<details class=`"card`"><summary>Paste-ready TFS comment (draft only, not posted)</summary>$tfsComment</details>"
$footer += Para 'Report rebuilt 2026-12-08 (IK-04 Opt2 checkbox PASS + prior GRP-03 / RJ-03). Generator: `build-report.ps1` with `templates/QaReport.ps1`. Standard: `templates/REPORT-STANDARD.md`.'

$model = @{
  Title = 'Story 882650 - Revised Advisor Fee Options forms'
  Subtitle = 'QA task 900867 | Sprint 112 | Group 2.2 Advisor Sold | Individual(k), Essentials Group, Raymond James | QA only | IK-04 retest 2026-12-08'
  Badges = @(@{ t = 'IK-04 Opt2 checkbox PASS'; c = 'pass' }, @{ t = 'GRP-03 blank merge FIXED'; c = 'pass' }, @{ t = 'GRP-03 Opt2 checkbox FAIL'; c = 'fail' }, @{ t = 'GRP-03 Firm EIN FAIL'; c = 'fail' }, @{ t = 'RJ-03 Opt2 checkbox FAIL'; c = 'fail' }, @{ t = 'Template PASS x3'; c = 'pass' })
  Header = $hdr
  Tabs = @(
    (MakeTab 'IK' 'Individual(k)' $IKruns $ikIntro $ikVerdict $ikDiff $ikChan $ikPics $ikVerify $ikCases $ikSteps $ikData $ikPdfs $ikGallery),
    (MakeTab 'GRP' 'Essentials Group' $GRPruns $grpIntro $grpVerdict $grpDiff $grpChan $grpPics $grpVerify $grpCases $grpSteps $grpData $grpPdfs $grpGallery),
    (MakeTab 'RJ' 'Raymond James' $RJruns $rjIntro $rjVerdict $rjDiff $rjChan $rjPics $rjVerify $rjCases $rjSteps $rjData $rjPdfs $rjGallery)
  )
  Footer = $footer
}
$args2 = @{ Model = $model; Dir = $story; Name = '882650-Advisor-Fee-Options-QA-Report' }
if (-not $NoDocx) { $args2.Docx = $true }
Write-QaReport @args2

# draft TFS comment (ADO HTML), never posted
[IO.File]::WriteAllText("$story\900867-tfs-comment.html", $tfsComment, (New-Object System.Text.UTF8Encoding($true)))

