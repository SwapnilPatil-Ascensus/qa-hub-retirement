# Story 905777 QDIA age band research. Local only. No TFS write.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
$story = $PSScriptRoot
Set-Location $story
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$ev = 'evidence/reference-screens'

function V($t, $s) { @{ t = $t; s = $s } }
function Pf($t) { V $t 'pass' }
function Ob($t) { V $t 'obs' }
function Nr($t) { V $t 'nr' }
function In($t) { V $t 'info' }
function L($text, $url) { @{ t = (Link $text $url); raw = $true } }
function Tid([int]$id) { L "$id" "$tfs/$id" }

$hdr = (H3 'What this is') +
  (Para 'Sprint <b>113</b> research for <b>QDIA age band / glidepath</b> update. TFS read-only. <b>No QA application walk</b> on 2026-12-18 (promote pending). Built for Aashay analysis + Swapnil future QA on task 909067.') +
  (Tbl @('Field', 'Value') @(
    @('Story', (Tid 905777)),
    @('Analysis task', (Tid 909063)),
    @('QA task (later)', (Tid 909067)),
    @('Parent', (L '809070 Group 2.2' "$tfs/809070")),
    @('Markdown', (L 'RESEARCH.md' 'RESEARCH.md')),
    @('Author', 'Swapnil Patil · 2026-12-18')
  ) '22%,78%') +
  (Callout 'ok' '**Research verdict:** Scope is clear for <b>on-screen QDIA table</b> (i(k) + Group) and <b>QDIA Notice PDF</b> (Group only). Ten PDF templates in 909063. Sponsor + advisor screens per AC. Gaps: RJ/One Digital/ShareBuilder PDFs vs narrow Group AC list; sponsor path confirmation; American Funds PDF naming.') +
  (Callout 'warn' 'App not in QA for this story yet. Reference screenshots show <b>1/1/2026</b> baseline from onboarding KB. After promote, compare to <b>1/1/2027</b> bands in AC.')

$bands = (Tbl @('Band', 'Birth years (NEW)') @(
  @('Income', '1900 – 2022'),
  @('Conservative', '2023 – 2031'),
  @('Moderate', '2032 – 2041'),
  @('Growth', '2042 – 2051'),
  @('Aggressive', '2052 –')
) '30%,70%') + (Para 'Sub-header: <b>as of 1/1/2027</b> on screen and on Group QDIA Notice PDF.')

$screens = @{
  Id = 'screens'
  Title = 'Affected screens'
  Sections = @(
    @{ Id = 'scr-map'; Title = 'Screen map'; Html = (
      (Tbl @('ID', 'Screen', 'Advisor', 'Sponsor', 'i(k)', 'Group', 'Notes') @(
        @('SCR-01', 'Sales Portal create', '●', '—', '●', '●', 'Pick Essentials / AF / Level / Fee'),
        @('SCR-02', 'Fund List tabs', '●', (Ob '?'), '●', '●', 'Hybrid / Passive / 25 / 50 / AF'),
        @('SCR-03', 'Lineup confirmation + QDIA table', '●', (Ob '?'), '●', '●', '**Primary change**'),
        @('SCR-04', 'Advisor Review', '●', '—', '●', '●', 'If table repeated'),
        @('SCR-05', 'Sponsor Review', '—', '●', '●', '●', 'Confirm sponsor parity'),
        @('SCR-06', 'Preparing documents', '●', '●', '●', '●', 'Loader — not band UI'),
        @('SCR-07', 'DocuSign', '●', '●', (Nr 'No notice'), '●', 'Group: QDIA Notice PDF'),
        @('SCR-08', 'Completed Docs email', '—', '●', (Nr 'No notice'), '●', 'Group attachment')
      ) '10%,28%,8%,8%,6%,6%,34%') +
      (Fig "$ev/07-fund-lineup-qdia.png" 'Baseline QA KB — Hybrid confirmation + QDIA table (as of 1/1/2026). Compare after promote.' 720) +
      (Fig "$ev/06-fund-lineup.png" 'Fund List step before QDIA confirmation (Group 2.2 IK Daily Fee atlas).' 720)
    ) }
    @{ Id = 'scr-flow'; Title = 'Workflow'; Html = (
      (Bullets @(
        '**Advisor spine:** Sales Portal → welcome mail → advisor info → **Fund List** → **QDIA table** → fees → advisor review → client landing → sponsor mail → DocuSign.',
        '**Sponsor spine:** May see QDIA again on fund/review modules — must verify per AC (“advisor and sponsor workflow”).',
        '**Data:** Save on SCR-03 must persist bands + `portfoliosmodelid_code` (909063).'
      ))
    ) }
  )
}

$pdfs = @{
  Id = 'pdfs'
  Title = 'PDF templates'
  Sections = @(
    @{ Id = 'pdf-list'; Title = '909063 template list'; Html = (
      (Tbl @('#', 'PDF file', 'Maps to (expected)', 'Group notice', 'i(k) notice') @(
        @('1', '[[copy:CoPilot25bpsQDIA.pdf]]', 'Essentials Level 25 bps', (Pf 'Yes'), (Nr 'N/A')),
        @('2', '[[copy:CoPilot50bpsQDIA.pdf]]', 'Essentials Level 50 bps', (Pf 'Yes'), (Nr 'N/A')),
        @('3', '[[copy:CoPilotHybridFeeQDIA.pdf]]', 'Fee Based Hybrid', (Pf 'Yes'), (Nr 'N/A')),
        @('4', '[[copy:CoPilotPassiveFeeQDIA.pdf]]', 'Fee Based Passive', (Pf 'Yes'), (Nr 'N/A')),
        @('5', '[[copy:CoPilotRaymondJamesQDIA.pdf]]', 'Raymond James', (Ob 'Confirm product'), (Ob 'Confirm')),
        @('6', '[[copy:CopilotOneDigitalQDIA.pdf]]', 'One Digital', (Ob 'Confirm'), (Ob 'Confirm')),
        @('7', '[[copy:SharebuilderBalancedQDIA.pdf]]', 'ShareBuilder sleeve', (Ob 'Confirm G2'), (Nr 'Unlikely')),
        @('8', '[[copy:SharebuilderConservativeQDIA.pdf]]', 'ShareBuilder', (Ob 'Confirm'), (Nr '—')),
        @('9', '[[copy:SharebuilderGrowthQDIA.pdf]]', 'ShareBuilder', (Ob 'Confirm'), (Nr '—')),
        @('10', '[[copy:SharebuilderModerateQDIA.pdf]]', 'ShareBuilder', (Ob 'Confirm'), (Nr '—'))
      ) '4%,22%,26%,14%,14%') +
      (Callout 'info' '905777 AC: <b>QDIA Notice does not apply to i(k) plans.</b> i(k) QA = UI + blob only.')
    ) }
    @{ Id = 'pdf-where'; Title = 'Where PDFs appear (Group)'; Html = (
      (Numbered @(
        'PAS generates notice from template list above.',
        'DocuSign combined / separate notice document.',
        'Completed Docs email attachment.',
        'Cliff EDMS under PLAN EST KIT / PEK indexing (regression: adoption + fee forms unchanged).'
      ))
    ) }
  )
}

$products = @{
  Id = 'products'
  Title = 'Product matrix'
  Sections = @(
    @{ Id = 'pbi'; Title = 'PBI acceptance scope'; Html = (
      (H3 'Individual(k) — UI only') +
      (Tbl @('Product', 'Variants') @(
        @('Ascensus Essentials Fee Based', 'Hybrid · Passive'),
        @('Ascensus Essentials Level Commission', '25 bps · 50 bps'),
        @('American Funds', '0 bps · 25 bps')
      ) '40%,60%') +
      (H3 'Group — UI + QDIA Notice PDF') +
      (Tbl @('Product', 'Variants') @(
        @('Ascensus Essentials Fee Based', 'Hybrid · Passive'),
        @('Ascensus Essentials Level Commission', '25 bps · 50 bps')
      ) '40%,60%')
    ) }
    @{ Id = 'create'; Title = 'Suggested create criteria (QA 909067)'; Html = (
      (Para 'Group 2.2 Sales Portal QA. Unique business/EIN per run. Fund lineup must reach SCR-03.') +
      (Tbl @('Case', 'Plan type', 'Channel', 'Comp', 'Fund lineup') @(
        @('C1', 'Individual(k)', 'Advisor Sold', 'Fee Based', 'Hybrid'),
        @('C2', 'Individual(k)', 'Advisor Sold', 'Fee Based', 'Passive'),
        @('C3', 'Individual(k)', 'Advisor Sold', 'Level', '25 bps'),
        @('C4', 'Individual(k)', 'Advisor Sold', 'American Funds', '0 bps'),
        @('C5', 'Group', 'Advisor Sold', 'Fee Based', 'Hybrid'),
        @('C6', 'Group', 'Advisor Sold', 'Level', '50 bps')
      ) '12%,18%,18%,18%,34%')
    ) }
  )
}

$gaps = @{
  Id = 'gaps'
  Title = 'Gaps & questions'
  Sections = @(
    @{ Id = 'gap-tbl'; Title = 'For Aashay / Ian'; Html = (
      (Tbl @('ID', 'Topic', 'Risk', 'Ask') @(
        @('G1', 'American Funds PDF names missing', 'Low', 'Expected — i(k) no notice PDF?'),
        @('G2', 'Income row vs ShareBuilder PDF set', 'Med', 'Which template carries Income band?'),
        @('G3', 'RJ / One Digital PDFs vs AC product list', 'Med', 'Extra QA products for 909063 templates?'),
        @('G4', 'ShareBuilder four PDFs', 'Med', 'Still used in G2 ShareBuilder vs Essentials only?'),
        @('G5', 'Sponsor SCR-03 parity', 'High', 'Exact sponsor module path after promote'),
        @('G6', 'IST Plan Default / CC 189', 'Low', 'Separate from DOE band table (890148)'),
        @('G7', 'Old band values', 'Med', 'Capture PROD PDF before/after for library')
      ) '8%,22%,10%,60%')
    ) }
    @{ Id = 'missed'; Title = 'Possibly missed surfaces'; Html = (
      (Bullets @(
        '**Completed Docs** PDF only checked if email walk done (Group).',
        '**Re-open / resume** plan at Fund List — bands must stay 1/1/2027.',
        '**Hybrid 3(38)** vs **Hybrid** naming on confirmation header — cosmetic regression.',
        '**Transfer** installation (if offered on Essentials) — same QDIA rules as Startup?',
        '**Group 1 / BAML** — not in AC; note N/A unless PAS shares one template globally.'
      ))
    ) }
  )
}

$tc = @{
  Id = 'cases'
  Title = 'Test cases (draft)'
  Sections = @(
    @{ Id = 'tc-p1'; Title = 'P1 — sign-off'; Html = (
      (Tbl @('ID', 'Scenario', 'Expected') @(
        @('TC-905777-001', 'IK Fee Based Hybrid advisor QDIA', '1/1/2027 + bands'),
        @('TC-905777-007', 'Group Hybrid advisor + sponsor QDIA', 'Same table both workflows'),
        @('TC-905777-020', 'Submission blob', 'Bands + portfoliosmodelid_code'),
        @('TC-905777-030', 'Group Hybrid QDIA Notice PDF', 'PDF matches screen'),
        @('TC-905777-040', 'IK Hybrid DocuSign', 'No notice required')
      ) '18%,42%,40%') +
      (Para (Link 'Full list' 'test-cases.md'))
    ) }
  )
}

$trace = @{
  Id = 'tfs'
  Title = 'TFS traceability'
  Sections = @(
    @{ Id = 'children'; Title = 'Child tasks (905777)'; Html = (
      (Tbl @('ID', 'Title', 'Owner', 'State') @(
        @((Tid 909063), 'Analyze changes', 'Aashay', 'In Progress'),
        @((Tid 909064), 'Implement Dev', 'Aashay', 'To Do'),
        @((Tid 909065), 'Dev Testing', 'Aashay', 'To Do'),
        @((Tid 909066), 'Promote to QA', 'Aashay', 'To Do'),
        @((Tid 909067), 'QA Testing', 'Swapnil Patil', 'To Do'),
        @((Tid 909069), 'Add Pro Promotion task', 'Aashay', 'To Do')
      ) '12%,38%,22%,28%')
    ) }
  )
}

$model = @{
  Title = '905777 — QDIA Age Band Update (research)'
  Subtitle = 'Group 2.2 · Sprint 113 · Research 2026-12-18 · TFS read-only · No app walk'
  DocxHeader = '905777 QDIA Age Band Research'
  DocxHeaderRight = 'Research — Not QA tested'
  Badges = @(
    @{ t = 'Research'; c = 'info' }
    @{ t = 'Screens mapped'; c = 'pass' }
    @{ t = '10 PDF templates'; c = 'pass' }
    @{ t = 'Await QA promote'; c = 'warn' }
  )
  Header = $hdr + (H3 'New age bands') + $bands
  Tabs = @($screens, $pdfs, $products, $gaps, $tc, $trace)
  Footer = '<p style="font-size:9pt">Local research. Not posted to TFS. Share HTML/Word or RESEARCH.md with Aashay. Re-run build-report.ps1 after QA evidence exists.</p>'
}

$a = @{ Model = $model; Dir = $story; Name = '905777-QDIA-Age-Band-Research-Report' }
if (-not $NoDocx) { $a.Docx = $true }
Write-QaReport @a

$homeGen = 'C:\Development\workspace\qa-hub\templates\Build-StoriesHome.ps1'
if (Test-Path $homeGen) { & powershell -NoProfile -ExecutionPolicy Bypass -File $homeGen | Out-Null }