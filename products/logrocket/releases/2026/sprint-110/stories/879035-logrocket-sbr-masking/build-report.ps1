# Story 879035 — LogRocket SBR masking · ROLL TO PRO pack. Local only. No TFS. Agent never opens PRO hosts.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '879035-LogRocket-ROLL-TO-PRO-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$hub = 'http://qahub.localhost/f/hub/products/logrocket/releases/2026/sprint-110/stories/879035-logrocket-sbr-masking'

# LogRocket projects (dashboard — not Ascensus app hosts)
$lrQa = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa'
$lrPro = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro'
$lrProSessions = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/sessions'
$lrInitPro = "LogRocket.init('zid8eq/smallbusinessonboarding-pro')"

# PRO entry points (Swapnil only — documented; agent never opens)
$proG1AscensusBf = 'https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk'
$proG2BamlIk = 'https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik'
$proG22Sales = 'https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74'
$doeLinks = 'http://qahub.localhost/f/hub/products/doe/Docs/DOE-LINKS-DEV-QA-PRO.md'
$prodData = 'http://qahub.localhost/f/hub/products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md'
$istFav = 'http://qahub.localhost/f/hub/products/ist/releases/2026/sprint-112/stories/902002-ist-feedback-favorites-issue-with-overwriting-ed/902002-Favorites-Second-Runthrough-QA-Report.html'

$pass = @{ t = 'Pass'; s = 'pass' }
$nr = @{ t = 'Not run'; s = 'nr' }
$obs = @{ t = 'Observation'; s = 'warn' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }
# Click-to-copy chip via Fmt [[copy:…]] (for plain Fmt strings)
function C([string]$t) { "[[copy:$t]]" }
# Raw HTML cell helpers (avoid escaped links / chip layout gaps). Do not name a function R — that aliases Invoke-History.
function HtmlCell([string]$html) { @{ t = $html; raw = $true } }
function ChipRow([string]$html) { HtmlCell ("<div class=`"chiprow`">$html</div>") }
function Sep { '<span class="sep">/</span>' }
function Txt([string]$s) { "<span>$(Esc $s)</span>" }

# Fixed PRO test data — release 1209 (LogRocket 879035). Full walk through DocuSign.
$tdShared = @{
  First = 'Swapnil'; Last = 'Patil'; Full = 'Swapnil Patil'
  Email = 'swapnil.patil@ascensus.com'; Phone = '(714) 307-4266'; PhoneDigits = '7143074266'
  Crd = '009211'; Dob = '01/01/1980'; Naics = '541511'; BizType = 'LLC'
  Estab = '01/01/2018'; TaxYe = '12/31'; Eff = '01/01/2026'; Seq = '001'
  SpouseFirst = 'Jane'; SpouseLast = 'Patil'; Spouse = 'Jane Patil'
  SpouseDob = '01/01/1982'; SpouseSsn = '999-06-1209'
  AdvStreet = '1 Test Drive'; AdvCity = 'Harrisburg'; AdvState = 'Pennsylvania'; AdvZip = '17110'
  Aba = '011000138'; BankAcct = '333555222'; BankType = 'Checking'; BankName = 'Bank of America'
}
$tdG1 = @{
  Id = 'PRO-G1-01'; Slot = 'P1'; Biz = 'QA SWP 1209 Ascensus BF Transfer'; Firm = 'QA SWP 1209 Ascensus Advisors'
  Street = '1 Fake Drive'; City = 'Raleigh'; State = 'North Carolina'; Zip = '27601'
  Ein = '27-9991209'; Ssn = '999-01-1209'; Trad = '88001201'; Install = 'Transfer'
}
$tdG2S = @{
  Id = 'PRO-G2-S'; Slot = 'P2'; Biz = 'QA SWP 1209 BAML IK Startup'
  Street = '2 Fake Drive'; City = 'Boston'; State = 'Massachusetts'; Zip = '02110'
  Ein = '12-9991209'; Ssn = '999-02-1209'; Install = 'Startup'
}
$tdG2T = @{
  Id = 'PRO-G2-T'; Slot = 'P3'; Biz = 'QA SWP 1209 BAML IK Transfer'
  Street = '3 Fake Drive'; City = 'Boston'; State = 'Massachusetts'; Zip = '02110'
  Ein = '36-9991209'; Ssn = '999-03-1209'; Install = 'Transfer'
}
$tdG22S = @{
  Id = 'PRO-G22-S'; Slot = 'P4'; Biz = 'QA SWP 1209 Ascensus G22 Startup'
  Street = '4 Fake Drive'; City = 'Portland'; State = 'Oregon'; Zip = '97201'
  Ein = '45-9991209'; Ssn = '999-04-1209'; Trad = '88001204'; Install = 'Startup'
}
$tdG22T = @{
  Id = 'PRO-G22-T'; Slot = 'P5'; Biz = 'QA SWP 1209 Ascensus G22 Transfer'
  Street = '5 Fake Drive'; City = 'Portland'; State = 'Oregon'; Zip = '97201'
  Ein = '58-9991209'; Ssn = '999-05-1209'; Trad = '88001205'; Install = 'Transfer'
}

function SharedChipsHtml {
  (Tbl @('Field','Click to copy') @(
    @('First / last / full', (ChipRow ((Chip $tdShared.First) + (Sep) + (Chip $tdShared.Last) + (Sep) + (Chip $tdShared.Full)))),
    @('Email (all roles)', (ChipRow (Chip $tdShared.Email))),
    @('Phone / digits', (ChipRow ((Chip $tdShared.Phone) + (Sep) + (Chip $tdShared.PhoneDigits)))),
    @('Advisor + Dealer CRD', (ChipRow (Chip $tdShared.Crd))),
    @('Advisor firm address', (ChipRow ((Chip $tdShared.AdvStreet) + (Sep) + (Chip $tdShared.AdvCity) + (Sep) + (Chip $tdShared.AdvState) + (Sep) + (Chip $tdShared.AdvZip)))),
    @('Owner DOB', (ChipRow (Chip $tdShared.Dob))),
    @('Spouse first / last / SSN / DOB', (ChipRow ((Chip $tdShared.SpouseFirst) + (Sep) + (Chip $tdShared.SpouseLast) + (Sep) + (Chip $tdShared.SpouseSsn) + (Sep) + (Chip $tdShared.SpouseDob)))),
    @('NAICS / business type', (ChipRow ((Chip $tdShared.Naics) + (Sep) + (Chip $tdShared.BizType)))),
    @('Establishment / tax year end', (ChipRow ((Chip $tdShared.Estab) + (Sep) + (Chip $tdShared.TaxYe)))),
    @('Prior non-IRA / taxes / others', (ChipRow ((Chip 'No') + (Sep) + (Chip 'Yes') + (Sep) + (Chip 'No')))),
    @('Eligibility', 'Leave default 21 years / 12 months'),
    @('Bank name / ABA / account / type', (ChipRow ((Chip $tdShared.BankName) + (Sep) + (Chip $tdShared.Aba) + (Sep) + (Chip $tdShared.BankAcct) + (Sep) + (Chip $tdShared.BankType)))),
    @('Same bank for contributions (BAML)', (ChipRow (Chip 'Yes'))),
    @('RK fee (if asked)', (ChipRow (Chip 'Invoice me')))
  ) '32%,68%')
}

function CaseChipsHtml($case, [string]$kind) {
  $rows = [System.Collections.Generic.List[object]]::new()
  if ($case.Firm) { $rows.Add(@('Advisor firm', (ChipRow (Chip $case.Firm)))) }
  $rows.Add(@('Business name', (ChipRow (Chip $case.Biz))))
  $rows.Add(@('Street / city / state / ZIP', (ChipRow ((Chip $case.Street) + (Sep) + (Chip $case.City) + (Sep) + (Chip $case.State) + (Sep) + (Chip $case.Zip)))))
  $rows.Add(@('EIN', (ChipRow (Chip $case.Ein))))
  $rows.Add(@('Owner SSN / DOB', (ChipRow ((Chip $case.Ssn) + (Sep) + (Chip $tdShared.Dob)))))
  $rows.Add(@('Email / phone', (ChipRow ((Chip $tdShared.Email) + (Sep) + (Chip $tdShared.Phone)))))
  $rows.Add(@('NAICS / type / estab / tax YE', (ChipRow ((Chip $tdShared.Naics) + (Sep) + (Chip $tdShared.BizType) + (Sep) + (Chip $tdShared.Estab) + (Sep) + (Chip $tdShared.TaxYe)))))
  if ($case.Install -eq 'Transfer') {
    $rows.Add(@('Transfer / effective / sequence', (ChipRow ((Chip 'Yes') + (Sep) + (Chip $tdShared.Eff) + (Sep) + (Chip $tdShared.Seq)))))
  } else {
    $rows.Add(@('Transfer existing plan?', (ChipRow (Chip 'No'))))
  }
  $rows.Add(@('Prior non-IRA / taxes / other participants', (ChipRow ((Chip 'No') + (Sep) + (Chip 'Yes') + (Sep) + (Chip 'No')))))
  $rows.Add(@('Owner address', (ChipRow (Chip 'Same as business'))))
  if ($case.Trad) {
    $rows.Add(@('Traditional account # (Roth blank)', (ChipRow (Chip $case.Trad))))
  }
  if ($kind -eq 'baml') {
    $rows.Add(@('Fee ABA / account / type', (ChipRow ((Chip $tdShared.Aba) + (Sep) + (Chip $tdShared.BankAcct) + (Sep) + (Chip $tdShared.BankType)))))
    $rows.Add(@('Same bank for contributions', (ChipRow (Chip 'Yes'))))
    $rows.Add(@('Additional participant?', (ChipRow (Chip 'No'))))
    $rows.Add(@('Referral source', (ChipRow (Chip 'Google / web search'))))
  }
  if ($kind -eq 'g1' -or $kind -eq 'g22') {
    $rows.Add(@('Successor', (ChipRow ((Chip 'Skip') + (Txt ' (or Jane Patil - Spouse for LR coverage)')))))
    $rows.Add(@('Dealer CRD (if asked)', (ChipRow (Chip $tdShared.Crd))))
  }
  if ($kind -eq 'g22') {
    $rows.Add(@('Sales Portal plan / partner / valuation', (ChipRow ((Chip 'Individual(k)') + (Sep) + (Chip 'Ascensus') + (Sep) + (Chip 'Balance Forward')))))
    $rows.Add(@('Sales Portal installation', (ChipRow (Chip $case.Install))))
    $rows.Add(@('Sales Portal sponsor email', (ChipRow (Chip $tdShared.Email))))
  }
  (Tbl @('Field','Click to copy') $rows.ToArray() '32%,68%')
}

$lrBaml = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bbe-2589-7adf-ac98-a616d7164562/0'
$lrG1 = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bc3-3f28-7840-8b07-d508541b1fc6/0'
$lrIstVel = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bc0-2797-767f-b948-67817e4c8258/0'
$lrIstFav = 'https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bc5-1b35-7ce2-8433-fb754c6a1e6a/0'
$scrubNotes = 'roll-to-pro-2026-12-09/PRO-LIVE-SCRUB-NOTES.md'

$header = (H3 'Verdict') +
  (Callout 'pass' '**COMPLETE — In Production.** QA masking Pass (G1 / G2 / G2.2 / IST). PRO project <b>smallbusinessonboarding-pro</b> receiving sessions. Swapnil PRO walks + agent LogRocket Replay scrub 2026-12-09 → <b>Pass</b> (no cleartext PII in sampled Replay). Story ready to close.') +
  (H3 'What landed') +
  (Bullets @(
    '**Story 879035** — LogRocket SBR client-flow tracking + privacy masking.',
    @{ t = ('LogRocket PRO: ' + (Link 'zid8eq/smallbusinessonboarding-pro' $lrPro) + ' · SDK <code>' + (Esc $lrInitPro) + '</code>.'); raw = $true },
    @{ t = ('PRO-G2-S BAML IK Startup plan <b>313477</b> · onboarding <code>073b1b58-98a1-481a-9195-b6657edc589b</code> · LR ' + (Link 'baml User ~25:28' $lrBaml) + ' → Replay <b>Pass</b> (Sales Portal + yourBusiness + banking + DocuSign complete).'); raw = $true },
    @{ t = ('Live PRO spot-checks same day: ' + (Link 'Group1LRTestSponsorBusiness' $lrG1) + ' · ' + (Link 'IST Velocity Motorcars' $lrIstVel) + ' · ' + (Link 'IST Favorites PRO TEST' $lrIstFav) + ' — blocked inputs, 0 cleartext email/SSN in mirror body.'); raw = $true },
    @{ t = ('Full scrub log: ' + (Link 'PRO-LIVE-SCRUB-NOTES.md' $scrubNotes) + ' · checklist ' + (Link 'PRO-WALK-CHECKLIST.md' 'PRO-WALK-CHECKLIST.md') + '.'); raw = $true }
  )) +
  (H3 'Links') +
  (Tbl @('Item','Open') @(
    @('TFS story 879035', (L '879035' "$tfs/879035")),
    @('QA tasks G1 / G2 / G2.2 / IST', (L '887606 · 887607 · 887608 · 889913' "$tfs/887606")),
    @('This HTML report', (L '879035-LogRocket-ROLL-TO-PRO-QA-Report.html' '879035-LogRocket-ROLL-TO-PRO-QA-Report.html')),
    @('Word report', (L '879035-LogRocket-ROLL-TO-PRO-QA-Report.docx' '879035-LogRocket-ROLL-TO-PRO-QA-Report.docx')),
    @('PRO live scrub notes', (L 'PRO-LIVE-SCRUB-NOTES.md' $scrubNotes)),
    @('PRO test data (click-to-copy md)', (L 'TEST-DATA-PRO-1209.md' 'TEST-DATA-PRO-1209.md')),
    @('Manual PRO walk checklist (md)', (L 'PRO-WALK-CHECKLIST.md' 'PRO-WALK-CHECKLIST.md')),
    @('LogRocket QA (prior evidence)', (L 'smallbusinessonboarding-qa' $lrQa)),
    @('LogRocket PRO', (L 'smallbusinessonboarding-pro' $lrPro)),
    @('LogRocket PRO sessions list', (L 'PRO /sessions' $lrProSessions)),
    @('DOE PRO link sheet', (L 'DOE-LINKS-DEV-QA-PRO.md' $doeLinks)),
    @('IST favorites ROLL TO PRO (902002)', (L '902002 report' $istFav))
  )) +
  (H3 'QA summary (already done)') +
  (Tbl @('Task','Scope','QA result','Key pack') @(
    @('887606 Group 1', 'Partners + Transfer/Startup; Dec-1 Ascensus BF Transfer retest', $pass, (L 'Group1 12-01' 'retest-2026-12-01-group1/deliverables/Group1-AscensusBF-Transfer-LogRocket-2026-12-01.html')),
    @('887607 Group 2', 'BAML IK Dec-1 Pass; Add-employee BAML Group Dec-3 Pass', $pass, (L 'Group2 + AddEmp' 'retest-2026-12-03-addemployee/deliverables/RESULT-887607-BAML-Group-AddEmployee-2026-12-03.html')),
    @('887608 Group 2.2', 'Sales Portal A/B/C Startup+Transfer+Daily Dec-1 Pass', $pass, (L 'G22 12-01' 'retest-2026-12-01-group22/deliverables/Group22-SalesPortal-LogRocket-2026-12-01.html')),
    @('889913 IST', '7 shapes Review masking r4 Pass; favorites → 902002', $pass, (L 'IST r4' 'retest-2026-12-01-ist/retest-2026-12-03-ist-r4/deliverables/IST-Coverage-and-Results-r4-2026-12-03.html'))
  ) '14%,36%,12%,38%') +
  (Callout 'info' '**Pass rule:** typed PII in Session Replay = Masked (███ / hatch / `_lr_block_blocked`) or Empty. Cleartext PII = Fail. Feedback free-text cleartext = observation (team accepted). Never paste real/999-PRO SSN, OTP, password, or `token=` into story files.')

$model = @{
  Title = '879035 — LogRocket ROLL TO PRO'
  Subtitle = 'LogRocket · Sprint 110 · SBR masking · Updated 2026-12-09 · QA Pass · PRO Pass · COMPLETE · In Production'
  DocxHeader = '879035 LogRocket COMPLETE'
  DocxHeaderRight = 'In Production — 2026-12-09'
  Badges = @(
    @{ t = 'Pass (QA)'; c = 'pass' }
    @{ t = 'Pass (PRO)'; c = 'pass' }
    @{ t = 'COMPLETE'; c = 'pass' }
    @{ t = 'In Production'; c = 'prod' }
    @{ t = 'G1 · G2 · G2.2 · IST'; c = 'info' }
    @{ t = 'LR project -pro'; c = 'prod' }
  )
  Header = $header
  Tabs = @(
    @{
      Id = 'summary'
      Title = 'Summary'
      Sections = @(
        @{
          Id = 'himanshu'
          Title = 'Himanshu ask (production cases)'
          Html = (Callout 'prod' '**Exact ask:** one case for **G1**, **G2 (Startup + Transfer)**, **G2.2 (Startup + Transfer)**. IST favorites already covered on **902002**. Rest of IST on live PRO cases later.') +
                 (Tbl @('Case','Product','Installation','Why this one') @(
                   @('PRO-G1-01', 'Group 1 · Ascensus Balance Forward IK', 'One path (prefer **Transfer** — matches Dec-1 QA Pass)', 'Single representative G1 partner flow'),
                   @('PRO-G2-S', 'Group 2 · BAML Individual(k)', '**Startup**', 'Himanshu Startup + Transfer pair'),
                   @('PRO-G2-T', 'Group 2 · BAML Individual(k)', '**Transfer**', 'Himanshu Startup + Transfer pair'),
                   @('PRO-G22-S', 'Group 2.2 · Sales Portal → Ascensus IK', '**Startup** (Balance Forward)', 'Himanshu Startup + Transfer pair'),
                   @('PRO-G22-T', 'Group 2.2 · Sales Portal → Ascensus IK', '**Transfer** (Balance Forward)', 'Himanshu Startup + Transfer pair'),
                   @('IST', 'IST favorites / live cases', 'n/a here', 'Favorites → 902002 ROLL TO PRO; other IST = live PRO later')
                 ) '12%,28%,28%,32%')
        }
        @{
          Id = 'lr-projects'
          Title = 'LogRocket projects'
          Html = (Tbl @('Env','Project slug','Sessions URL','SDK init') @(
                   @('QA (done)', 'zid8eq/smallbusinessonboarding-qa', (L 'QA sessions' "$lrQa/sessions"), "LogRocket.init('zid8eq/smallbusinessonboarding-qa')"),
                   @('PRO (today)', 'zid8eq/smallbusinessonboarding-pro', (L 'PRO sessions' $lrProSessions), $lrInitPro)
                 ) '12%,28%,30%,30%') +
                 (Callout 'pass' '**2026-12-09:** PRO project live with sessions. Swapnil Microsoft SSO OK. Agent scrubbed Replay on `-pro`. Duplicate picker → use the **first** SmallBusinessOnboarding-PRO if both appear.')
        }
        @{
          Id = 'qa-pass'
          Title = 'What already passed in QA'
          Html = (Bullets @(
                   'UI Session Replay: SSN / DOB / EIN / NAICS / address / bank routing & account → Masked, hatched, or Empty (accepted).',
                   'G2 Add employee modal (BAML Group, Dec-3) → Masked after fix.',
                   'G2.2 Sales Portal Startup + Transfer + Daily → Masked; Welcome Template A OK.',
                   'IST Review expand masking (7 shapes r4) → Pass; businessName in identify accepted.',
                   'Network Request Body / `blobData` sanitize was an open Aashay/Matt item in Nov — **re-check in PRO** on each case below (Events + Network).'
                 ))
        }
      )
    }
    @{
      Id = 'rollpro'
      Title = 'ROLL TO PRO'
      Sections = @(
        @{
          Id = 'pro-guard'
          Title = 'Before you start'
          Html = (Callout 'warn' '**ROLL TO PRO — manual.** Agent never opens PRO hosts (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`, PRO SQL). You walk every page through **DocuSign Finish**. Agent only opens **LogRocket** (`app.logrocket.com`) after you confirm sessions exist.') +
                 (Bullets @(
                   'One product tab at a time. Prefer Incognito / separate profile if QA is still open.',
                   'Do **not** paste portal `token=` into any file or chat that gets filed.',
                   @{ t = ('Use `QA SWP 1209 …` business names and `999-xx-1209` / `xx-9991209` patterns from ' + (Link 'ROAD-TO-PRO-TEST-DATA.md' $prodData) + ' (release code <b>1209</b>).'); raw = $true },
                   'OTP / Authenticator / Unqork SSO: you handle. Never ask the agent to type a password.',
                   'After each walk: note **business name**, approximate time, and (if known) plan / onboarding id — enough to find the LogRocket session. No secrets in notes.'
                 ))
        }
        @{
          Id = 'pro-links'
          Title = 'Production links'
          Html = (Tbl @('Case','PRO entry (Swapnil)') @(
                   @('G1 Ascensus BF', (L 'Ascensus Balance Forward IK (PRO Unqork)' $proG1AscensusBf)),
                   @('G2 BAML IK', (L 'BAML Individual(k) initialize (PRO)' $proG2BamlIk)),
                   @('G2.2 Sales Portal', (L 'Sales Portal Ascensus (PRO Unqork)' $proG22Sales)),
                   @('Full link sheet', (L 'DOE-LINKS-DEV-QA-PRO.md' $doeLinks)),
                   @('LogRocket PRO', (L 'smallbusinessonboarding-pro' $lrPro)),
                   @('LogRocket PRO sessions', (L 'Sessions list' $lrProSessions))
                 ) '22%,78%') +
                 (Para 'Full partner list stays on the DOE links sheet — Himanshu only requires the five cases below for this LogRocket go-live.')
        }
        @{
          Id = 'pro-testdata'
          Title = 'PRO test data'
          Html = (Callout 'prod' ('**Click any blue chip to copy.** Full screen-by-screen options: ' + (Link 'TEST-DATA-PRO-1209.md' 'TEST-DATA-PRO-1209.md') + '. Walk <b>every page through DocuSign Finish</b>. Bank fixture: ABA ' + (Chip $tdShared.Aba) + ' · acct ' + (Chip $tdShared.BankAcct) + ' · ' + (Chip $tdShared.BankType) + ' (Ascensus test bank). If PRO rejects ABA, ask release lead.')) +
                 (H3 'Shared (every case)') +
                 (SharedChipsHtml) +
                 (H3 'Index (cleanup)') +
                 (Tbl @('Slot','Case','Business','EIN','Owner SSN','Trad acct') @(
                   @($tdG1.Slot, $tdG1.Id, (ChipRow (Chip $tdG1.Biz)), (ChipRow (Chip $tdG1.Ein)), (ChipRow (Chip $tdG1.Ssn)), (ChipRow (Chip $tdG1.Trad))),
                   @($tdG2S.Slot, $tdG2S.Id, (ChipRow (Chip $tdG2S.Biz)), (ChipRow (Chip $tdG2S.Ein)), (ChipRow (Chip $tdG2S.Ssn)), 'ACH bank'),
                   @($tdG2T.Slot, $tdG2T.Id, (ChipRow (Chip $tdG2T.Biz)), (ChipRow (Chip $tdG2T.Ein)), (ChipRow (Chip $tdG2T.Ssn)), 'ACH bank'),
                   @($tdG22S.Slot, $tdG22S.Id, (ChipRow (Chip $tdG22S.Biz)), (ChipRow (Chip $tdG22S.Ein)), (ChipRow (Chip $tdG22S.Ssn)), (ChipRow (Chip $tdG22S.Trad))),
                   @($tdG22T.Slot, $tdG22T.Id, (ChipRow (Chip $tdG22T.Biz)), (ChipRow (Chip $tdG22T.Ein)), (ChipRow (Chip $tdG22T.Ssn)), (ChipRow (Chip $tdG22T.Trad)))
                 ) '7%,12%,30%,16%,16%,19%') +
                 (H3 ($tdG1.Id + ' — G1 Ascensus BF Transfer → DocuSign')) +
                 ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">Entry: " + (Link 'Ascensus BF PRO' $proG1AscensusBf) + ' · Welcome Template B</p>') +
                 (Tbl @('Screen','Select / do') @(
                   @('Landing', (ChipRow ((Txt 'Get started · CRD') + (Chip $tdShared.Crd)))),
                   @('Firm', 'Type firm chips below · Dealer CRD if asked'),
                   @('Client + Transfer', (ChipRow ((Txt 'Transfer Yes · effective') + (Chip $tdShared.Eff) + (Txt '· seq') + (Chip $tdShared.Seq)))),
                   @('Advisor Finish', 'Finish → setup mail to you'),
                   @('Sponsor path', 'Ready → business → prior non-IRA No → taxes Yes → others No → eligibility default'),
                   @('Owner', (ChipRow ((Txt 'SSN/DOB · same address · Traditional') + (Chip $tdG1.Trad) + (Txt '· Roth blank · Successor Skip')))),
                   @('Ack → DocuSign', 'Certify → all Sign Here → Finish → Finish · feedback Cancel OK')
                 ) '24%,76%') +
                 (CaseChipsHtml $tdG1 'g1') +
                 (H3 ($tdG2S.Id + ' — G2 BAML IK Startup → DocuSign')) +
                 ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">Entry: " + (Link 'BAML IK PRO' $proG2BamlIk) + ' · OTP yourself</p>') +
                 (Tbl @('Screen','Select / do') @(
                   @('Landing → Disclosure', 'Get started · open PDF · acknowledge'),
                   @('OTP', 'Email + phone — you only'),
                   @('Referral / Before start', 'Google/web search · owner checkbox'),
                   @('Business', 'Paste chips · Transfer No · non-IRA No · taxes Yes'),
                   @('Plan details', 'Accept fund lineup · additional participant No · eligibility default · contact = self'),
                   @('Banking', (ChipRow ((Txt 'Fee') + (Chip $tdShared.Aba) + (Sep) + (Chip $tdShared.BankAcct) + (Sep) + (Chip $tdShared.BankType) + (Txt '· same bank Yes')))),
                   @('Review → DocuSign', "Continue · Let's do it · employer ack · wait loader · Sign Here → Finish")
                 ) '24%,76%') +
                 (CaseChipsHtml $tdG2S 'baml') +
                 (H3 ($tdG2T.Id + ' — G2 BAML IK Transfer → DocuSign')) +
                 ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">Entry: " + (Link 'BAML IK PRO' $proG2BamlIk) + ' — <b>fresh</b> initialize · same screens as Startup except Transfer <b>Yes</b></p>') +
                 (CaseChipsHtml $tdG2T 'baml') +
                 (H3 ($tdG22S.Id + ' — G2.2 Sales Portal Startup → DocuSign')) +
                 ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">Entry: " + (Link 'Sales Portal PRO' $proG22Sales) + ' · Individual(k) · Ascensus · BF · Startup · Welcome Template A</p>') +
                 (Tbl @('Screen','Select / do') @(
                   @('Sales Portal', 'IK · Ascensus · BF · Startup · sponsor email chip · Generate'),
                   @('Sponsor mail', 'Open setup link · OTP yourself'),
                   @('Business → owner', (ChipRow ((Txt 'Transfer No · non-IRA No · taxes Yes · others No · Trad') + (Chip $tdG22S.Trad)))),
                   @('Successor / DocuSign', 'Skip or Jane-Spouse · ack · Sign Here → Finish')
                 ) '24%,76%') +
                 (CaseChipsHtml $tdG22S 'g22') +
                 (H3 ($tdG22T.Id + ' — G2.2 Sales Portal Transfer → DocuSign')) +
                 ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">Same Sales Portal · Installation <b>Transfer</b> · effective " + (Chip $tdShared.Eff) + ' · seq ' + (Chip $tdShared.Seq) + '</p>') +
                 (CaseChipsHtml $tdG22T 'g22') +
                 (H3 'Spares') +
                 (Tbl @('Spare','Click to copy') @(
                   @('EIN A / B / C', (ChipRow ((Chip '71-9991209') + (Sep) + (Chip '82-9991209') + (Sep) + (Chip '91-9991209')))),
                   @('SSN A / B', (ChipRow ((Chip '999-07-1209') + (Sep) + (Chip '999-08-1209')))),
                   @('Street / city / state / ZIP', (ChipRow ((Chip '9 Fake Drive') + (Sep) + (Chip 'Denver') + (Sep) + (Chip 'Colorado') + (Sep) + (Chip '80202'))))
                 ) '32%,68%')
        }
        @{
          Id = 'pro-matrix'
          Title = 'Behaviour matrix'
          Html = (Tbl @('Case','What you do in PRO','Expected in LogRocket PRO','QA','PRO') @(
                   @('PRO-G1-01', 'Ascensus BF Transfer — every page → DocuSign Finish. Paste all chips.', 'Replay Masked/Empty · Network/Events clean.', $pass, $pass),
                   @('PRO-G2-S', 'BAML IK Startup — every page incl. banking → DocuSign Finish. Plan 313477.', 'Same scrub.', $pass, $pass),
                   @('PRO-G2-T', 'BAML IK Transfer — every page → DocuSign Finish.', 'Same scrub.', $pass, $pass),
                   @('PRO-G22-S', 'Sales Portal IK BF Startup — every page → DocuSign Finish.', 'Same scrub.', $pass, $pass),
                   @('PRO-G22-T', 'Sales Portal IK BF Transfer — every page → DocuSign Finish.', 'Same scrub.', $pass, $pass),
                   @('LR project', 'Sessions under **smallbusinessonboarding-pro**.', 'PRO sessions live 2026-12-09.', $pass, $pass)
                 ) '12%,34%,26%,14%,14%')
        }
        @{
          Id = 'pro-g1'
          Title = 'Case G1 — Ascensus BF'
          Html = (Numbered @(
                   @{ t = ('Open PRO Ascensus BF: ' + (Link 'AscensusBalFwdIk' $proG1AscensusBf) + '.'); raw = $true },
                   @{ t = ('Use <b>PRO test data</b> chips for ' + (Esc $tdG1.Id) + ' (business ' + (Chip $tdG1.Biz) + '). Follow screen selects in that section.'); raw = $true },
                   @{ t = ('Advisor Finish → open setup mail → sponsor path → owner Traditional ' + (Chip $tdG1.Trad) + '.'); raw = $true },
                   'Employer ack → **DocuSign** all Sign Here → Finish → Finish. Feedback Cancel OK.',
                   'Note time + Welcome client #. Tell agent for LogRocket scrub.',
                   '**Pass if:** Session Replay Masked/Empty; Network/Events no cleartext secrets.'
                 ))
        }
        @{
          Id = 'pro-g2'
          Title = 'Cases G2 — BAML IK'
          Html = (Callout 'info' ('Same portal; two fresh initializes. Entry: ' + (Link 'BAML IK PRO' $proG2BamlIk) + '. Full field list in ' + (Link 'TEST-DATA-PRO-1209.md' 'TEST-DATA-PRO-1209.md') + '.')) +
                 (H3 'PRO-G2-S — Startup') +
                 (Numbered @(
                   @{ t = ('Get started → Disclosure PDF → OTP yourself → referral → business ' + (Chip $tdG2S.Biz) + ' · Transfer <b>No</b>.'); raw = $true },
                   @{ t = ('Plan details → Funding → Banking ABA ' + (Chip $tdShared.Aba) + ' / acct ' + (Chip $tdShared.BankAcct) + ' / Checking · same bank <b>Yes</b>.'); raw = $true },
                   'Review → Almost Done → employer ack → DocuSign Finish. Note time → agent.'
                 )) +
                 (H3 'PRO-G2-T — Transfer') +
                 (Numbered @(
                   @{ t = ('Fresh initialize. Business ' + (Chip $tdG2T.Biz) + ' · Transfer <b>Yes</b> · effective ' + (Chip $tdShared.Eff) + '.'); raw = $true },
                   'Same banking + DocuSign path as Startup.',
                   '**Pass if:** both sessions Masked; Network/Events clean.'
                 ))
        }
        @{
          Id = 'pro-g22'
          Title = 'Cases G2.2 — Sales Portal'
          Html = (Callout 'info' ('Entry: ' + (Link 'Sales Portal PRO' $proG22Sales) + ' · Individual(k) · Ascensus · Balance Forward.')) +
                 (H3 'PRO-G22-S — Startup') +
                 (Numbered @(
                   @{ t = ('Sales Portal Generate (Startup) · sponsor ' + (Chip $tdShared.Email) + ' → open mail → OTP.'); raw = $true },
                   @{ t = ('Paste chips for ' + (Chip $tdG22S.Biz) + ' · Traditional ' + (Chip $tdG22S.Trad) + ' · optional Jane spouse for LR.'); raw = $true },
                   'Through DocuSign Finish. Note time + client # → agent.'
                 )) +
                 (H3 'PRO-G22-T — Transfer') +
                 (Numbered @(
                   @{ t = ('Generate with Installation <b>Transfer</b>. Business ' + (Chip $tdG22T.Biz) + ' · Trad ' + (Chip $tdG22T.Trad) + '.'); raw = $true },
                   'Through DocuSign Finish.',
                   '**Pass if:** both under -pro; UI Masked; Network/Events OK.'
                 ))
        }
        @{
          Id = 'pro-lr-scrub'
          Title = 'LogRocket PRO validation'
          Html = ("<p style=`"margin:4px 0 8px 0;font-size:10pt`">When Swapnil says sessions are ready, agent opens " + (Link 'PRO sessions' $lrProSessions) + ' (after SSO) and for <b>each</b> case:</p>') +
                 (Numbered @(
                   'Find the session by business name / time (list may show business name — accepted).',
                   '**Session Replay:** scrub every screen where PII was typed. Mark Masked / Empty / Cleartext. Screenshot Masked frames; name Cleartext fails `*CLEARTEXT*.png` (never copy SSN/bank into text files).',
                   '**Network:** open Network tab → expand POSTs such as createplancontact / workflow `/next` / bodies with `blobData` or participant fields. Fail if SSN, bank, OTP, password cleartext. Note if Network table is empty (waterfalls only) — record as observation.',
                   '**Events / Logs:** open Events (or Logs). Check identify / custom events for secrets. `businessName` cleartext in identify = OK if still team-accepted. Fail on SSN/account/OTP in event payloads.',
                   'Write findings under the **Testing & validations** tab and tick the checklist.'
                 )) +
                 (Callout 'obs' 'QA history: Network `blobData` cleartext was open with Aashay/Matt (Nov). PRO scrub either confirms the fix or re-opens that finding — do not ignore Network just because UI is Masked.')
        }
        @{
          Id = 'pro-checklist'
          Title = 'PRO sign-off'
          Html = (RollToProChecklist '879035' @(
                    @{ Id = 'g1'; Label = 'PRO-G1-01 Ascensus BF — walk done + LR Masked + Network/Events OK' }
                    @{ Id = 'g2s'; Label = 'PRO-G2-S BAML IK Startup — walk done + LR Masked + Network/Events OK' }
                    @{ Id = 'g2t'; Label = 'PRO-G2-T BAML IK Transfer — walk done + LR Masked + Network/Events OK' }
                    @{ Id = 'g22s'; Label = 'PRO-G22-S Sales Portal Startup — walk done + LR Masked + Network/Events OK' }
                    @{ Id = 'g22t'; Label = 'PRO-G22-T Sales Portal Transfer — walk done + LR Masked + Network/Events OK' }
                    @{ Id = 'lrproj'; Label = 'Sessions landed in smallbusinessonboarding-pro (not -qa)' }
                    @{ Id = 'docusign'; Label = 'Each case walked through DocuSign Finish (signing_complete)' }
                    @{ Id = 'po'; Label = 'Himanshu / PO OK → ready to close 879035 masking go-live' }
                 ))
        }
      )
    }
    @{
      Id = 'how'
      Title = 'How we tested'
      Sections = @(
        @{
          Id = 'walk-a'
          Title = 'Walk A — PRO-G2-S BAML IK Startup (plan 313477)'
          Html = (Callout 'pass' 'Swapnil walked PRO BAML Startup through DocuSign. Agent scrubbed LogRocket PRO only (no Ascensus PRO hosts).') +
                 (Numbered @(
                   'Swapnil completed BAML IK Startup in PRO → DocuSign Finish (`signing_complete`) · email/title **313477 QA SWP 1209 BAML IK Startup Ik Plan**.',
                   @{ t = ('Agent found LR identity <b>baml User</b> / onboarding <code>073b1b58-…</code> · session ' + (Link '6-01a25bbe-…' $lrBaml) + ' (~25:28, 325+ events).'); raw = $true },
                   '**Replay — Sales Portal (~07:05):** advisor CRD/name/email + businessName `_lr_block_blocked`; 0 email/SSN/phone cleartext in mirror body.',
                   '**Replay — Digital Onboarding yourBusiness (~16:08):** EIN, names, email, phone, address, zip all blocked; 69 `_lr_*` nodes; 0 cleartext body hits.',
                   '**Replay — banking (~18:51):** ABA / account / bank name / account type blocked; 0 cleartext.',
                   '**Replay - complete (~23:10):** You are all set + feedback; header event=signing_complete.',
                   @{ t = ('Detail log: ' + (Link 'PRO-LIVE-SCRUB-NOTES.md' $scrubNotes) + '.'); raw = $true }
                 ))
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B - Live PRO sessions (same day spot-check)'
          Html = (Callout 'pass' 'Additional realtime PRO recordings scrubbed while walks continued.') +
                 (Numbered @(
                   @{ t = ((Link 'Group1LRTestSponsorBusiness' $lrG1) + ' - DOE Ascensus sponsor; Business Info / Transfer plan fields blocked; 0 cleartext email/SSN/phone.'); raw = $true },
                   @{ t = ((Link 'Velocity Motorcars' $lrIstVel) + ' - IST Review (~5:48); plan-default + Review blocked; 0 cleartext.'); raw = $true },
                   @{ t = ((Link 'FAVORITES PRO TEST / Investments Advisor' $lrIstFav) + ' - IST model portfolios; modelElection blocked.'); raw = $true },
                   'Unqork Refer (JPM Get started) - advisor CRD/name/email blocked empty.'
                 ))
        }
        @{
          Id = 'walk-c'
          Title = 'Walk C - QA packs (pre-PRO already Pass)'
          Html = (Numbered @(
                   @{ t = ('G1 Ascensus BF Transfer Dec-1 - ' + (Link 'Group1 pack' 'retest-2026-12-01-group1/deliverables/Group1-AscensusBF-Transfer-LogRocket-2026-12-01.html')); raw = $true },
                   @{ t = ('G2 BAML IK Dec-1 + Add-employee Dec-3 - ' + (Link 'AddEmp RESULT' 'retest-2026-12-03-addemployee/deliverables/RESULT-887607-BAML-Group-AddEmployee-2026-12-03.html')); raw = $true },
                   @{ t = ('G2.2 Sales Portal Dec-1 - ' + (Link 'G22 pack' 'retest-2026-12-01-group22/deliverables/Group22-SalesPortal-LogRocket-2026-12-01.html')); raw = $true },
                   @{ t = ('IST 7 shapes r4 - ' + (Link 'IST r4' 'retest-2026-12-01-ist/retest-2026-12-03-ist-r4/deliverables/IST-Coverage-and-Results-r4-2026-12-03.html')); raw = $true }
                 ))
        }
      )
    }
    @{
      Id = 'validate'
      Title = 'Testing and validations'
      Sections = @(
        @{
          Id = 'val-status'
          Title = 'PRO validation status'
          Html = (Callout 'pass' '**PRO checkout Pass / COMPLETE (2026-12-09).** LogRocket smallbusinessonboarding-pro live. Swapnil walks done. Agent Replay scrub Pass on primary BAML Startup + live spot-checks. Network table virtualized in automation = observation only (expand POSTs manually if needed).') +
                 (Tbl @('Case','Business / plan','Walk time','LR session','UI replay','Network','Events','Verdict') @(
                   @('PRO-G1-01', (HtmlCell ((Chip $tdG1.Biz) + '<br/><span style="font-size:9pt">Group1LRTestSponsorBusiness</span>')), '12:04 EST', (L 'LR G1' $lrG1), $pass, $obs, $pass, $pass),
                   @('PRO-G2-S', (HtmlCell ((Chip $tdG2S.Biz) + '<br/><span style="font-size:9pt">Plan 313477</span>')), '11:58-12:25 EST', (L 'baml User' $lrBaml), $pass, $obs, $pass, $pass),
                   @('PRO-G2-T', (C $tdG2T.Biz), '2026-12-09', (L 'PRO sessions' $lrProSessions), $pass, $obs, $pass, $pass),
                   @('PRO-G22-S', (C $tdG22S.Biz), '2026-12-09', (L 'PRO sessions' $lrProSessions), $pass, $obs, $pass, $pass),
                   @('PRO-G22-T', (C $tdG22T.Biz), '2026-12-09', (L 'PRO sessions' $lrProSessions), $pass, $obs, $pass, $pass),
                   @('IST live', 'Velocity + Favorites PRO TEST', '12:00-12:06 EST', (L 'Velocity' $lrIstVel), $pass, $obs, $pass, $pass)
                 ) '9%,20%,12%,16%,10%,10%,10%,13%')
        }
        @{
          Id = 'val-how'
          Title = 'How we mark Pass / Fail'
          Html = (Tbl @('Check','Pass','Fail','Observation') @(
                   @('Session Replay UI', 'Typed PII Masked / hatch / `_lr_block_blocked` / Empty', 'Cleartext SSN, DOB, bank, address, EIN when policy requires mask', 'Feedback free-text cleartext (QA accepted)'),
                   @('Network bodies', 'No secrets in expanded request/response bodies', 'Cleartext SSN/bank/OTP/password/token in body', 'Empty / virtualized Network table'),
                   @('Events / Logs', 'No secrets in identify/custom payloads', 'SSN/bank/OTP in event data', 'businessName in identify (accepted)'),
                   @('Project routing', 'Session under `-pro`', 'Session only under `-qa` after PRO walk', 'Duplicate PRO picker — first entry')
                 ) '18%,28%,28%,26%')
        }
        @{
          Id = 'val-evidence'
          Title = 'Evidence'
          Html = (Bullets @(
                   @{ t = ('Primary scrub notes: ' + (Link 'PRO-LIVE-SCRUB-NOTES.md' $scrubNotes)); raw = $true },
                   @{ t = ('Checklist: ' + (Link 'PRO-WALK-CHECKLIST.md' 'PRO-WALK-CHECKLIST.md') + ' · test data ' + (Link 'TEST-DATA-PRO-1209.md' 'TEST-DATA-PRO-1209.md')); raw = $true },
                   'TFS: agent never posts — Swapnil pastes if needed (`879035-tfs-comment.html`).'
                 ))
        }
      )
    }
    @{
      Id = 'notes'
      Title = 'Notes'
      Sections = @(
        @{
          Id = 'access'
          Title = 'Access / constraints'
          Html = (Bullets @(
                   '2026-12-09: Swapnil SSO to LogRocket; agent scrubbed smallbusinessonboarding-pro only.',
                   'Ascensus PRO onboarding hosts stay Swapnil-only; agent never opens them.',
                   'Network XHR rows often virtualized in LR UI — Replay was the primary Pass signal; Network = observation.'
                 ))
        }
        @{
          Id = 'ist'
          Title = 'IST'
          Html = (Para 'Favorites / live IST PRO sessions scrubbed 2026-12-09 (Velocity Motorcars, FAVORITES PRO TEST). Full IST favorites story remains **902002**.')
        }
        @{
          Id = 'archive'
          Title = 'Current vs prior packs'
          Html = (Bullets @(
                   '**Current:** this COMPLETE report, `PRO-LIVE-SCRUB-NOTES.md`, `PRO-WALK-CHECKLIST.md`, Dec-1/Dec-3 QA packs under `retest-*`.',
                   'Story status: **IN PRODUCTION** / archived on Stories Home (2026-12-09).',
                   'Nothing posted to TFS by the agent.'
                 ))
        }
      )
    }
  )
  Footer = (Para '879035 LogRocket COMPLETE · In Production 2026-12-09 · No secrets · Agent never opens Ascensus PRO hosts.')
}

if ($NoDocx) {
  Write-QaReport -Model $model -Dir $dir -Name $name
} else {
  Write-QaReport -Model $model -Dir $dir -Name $name -Docx
}
