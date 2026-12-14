$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '895582-PickOne-Review-Models-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$qa = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'

$pass = @{ t = 'Pass'; s = 'pass' }
$obs = @{ t = 'Pass with observation'; s = 'obs' }
$nr = @{ t = 'Not run'; s = 'info' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'Local files') +
  (Para 'Screenshots and the Word file stay in this story folder. Portal tokens are not stored. Download a copy PDF was not opened on this pass.') +
  (Tbl @('File','Open') @(
    @('Word report', (L '895582-PickOne-Review-Models-QA-Report.docx' '895582-PickOne-Review-Models-QA-Report.docx')),
    @('First Review Defensive (not None)', (L '04-p42-review-defensive.png' 'evidence/04-p42-review-defensive.png')),
    @('After set change Global Tilt Plus', (L '06-p42-review-tilt-plus-defensive.png' 'evidence/06-p42-review-tilt-plus-defensive.png')),
    @('CC 107 model set 3% ICR', (L '08-p107-models-3icr.png' 'evidence/08-p107-models-3icr.png')),
    @('TFS expected (good)', (L 'expected-good.png' 'evidence/tfs-refs/expected-good.png'))
  )) +
  (H3 'Related work') +
  (Tbl @('Item','Link') @(
    @('Story 895582', (L 'Pick One Custom Model — Review Screen Display Issues (Focus Partners)' "$tfs/895582")),
    @('899277 Development', (L '899277' "$tfs/899277")),
    @('899278 Add to Promotion List', (L '899278' "$tfs/899278")),
    @('899279 Promote to QA', (L '899279' "$tfs/899279")),
    @('899280 QA Review (this pass)', (L '899280' "$tfs/899280")),
    @('Prior finding (891374 folder)', 'CC 42 wipe after set change + None titles (2026-11-20)')
  )) +
  (H3 'Investments / links') +
  (Para 'QA only. Portal tokens are not stored. Submit was not clicked. PDF out of scope for this agent pass.') +
  (Tbl @('Walk','CC','Proposal','Investment','Business','QA address (no token)') @(
    @('A primary PickOne Focus Partners', '42', '261214113852', '2b859808-083f-485d-a96a-6c0415cc0651', 'QA 895582 P42 261214113852', (L 'Open in QA' "$qa`?investmentId=2b859808-083f-485d-a96a-6c0415cc0651&userRole=Advisor")),
    @('B regression DBCB Ascensus', '107', '261214120518', '35aa1e2f-8bda-4a96-a49a-20643adab1ea', 'QA 895582 P107 261214120518', (L 'Open in QA' "$qa`?investmentId=35aa1e2f-8bda-4a96-a49a-20643adab1ea&userRole=Advisor")),
    @('C regression DBCB Vanguard Advisor', '111/112 matched', '261214113910', '55a1e7e7-b8b1-4cbe-94a5-a9108c6a3541', 'QA 895582 P112 261214113910', (L 'Open in QA' "$qa`?investmentId=55a1e7e7-b8b1-4cbe-94a5-a9108c6a3541&userRole=Advisor"))
  )) +
  (H3 'Criteria') +
  (Bullets @(
    'AC1: First Review shows set name + real model titles (not None).',
    'AC2: Each model table has Ticker / Fund Name / Percentage with rows.',
    'AC3: Back / continue without changing the set keeps data.',
    'AC4: Change Pick One model set then Review shows the new set.',
    'AC5: Edit Model Portfolios from Review then return keeps / updates data.',
    'AC6: Regression on other Pick One Focus Partners rows (107, 112).'
  )) +
  (H3 'What we tested') +
  (Tbl @('What we tested','Result','Observation') @(
    @('CC 42 first Review titles + allocations', $pass, 'Global Tilt. Defensive / Conservative / Moderate / Aggressive / Highly Aggressive. No None. Fund rows filled.'),
    @('CC 42 Back then continue same set', $pass, 'Global Tilt Plus still populated after Back from Review and Save and continue.'),
    @('CC 42 Edit → change set → Review', $pass, 'Changed Global Tilt to Global Tilt Plus. Review shows Global Tilt Plus and Defensive table with new % (for example VTSAX 7%). No Dynamic Grid empty message.'),
    @('CC 107 Pick One model titles on select screen', $obs, 'Sets are 3% / 4% / 5% ICR Portfolio. Column title 4% ICR PORTFOLIO (not None). Cash Balance investment allocation step blocked agent reach of Review; link left for Swapnil.'),
    @('CC 112 full Review walk', $nr, 'Investment created. Walk deferred so Swapnil can finish Cash Balance / Review + PDF.'),
    @('Download a copy PDF', $nr, 'Out of scope for this pass per Swapnil.')
  ) '36%,18%,46%')

$model = @{
  Title = '895582 — Pick One Review Model Portfolios (Focus Partners)'
  Subtitle = 'IST QA · Sprint 112 · Task 899280 · 2026-12-14 · QA only · Submit not clicked · PDF not downloaded'
  DocxHeader = '895582 Pick One Review models'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass with observations'; c = 'pass' }
    @{ t = 'CC 42 PickOne'; c = 'pass' }
    @{ t = 'Titles not None'; c = 'pass' }
    @{ t = 'Submit not clicked'; c = 'info' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Paste <code>899280-tfs-comment-plan.html</code> then <code>899280-tfs-comment-results.html</code> onto task 899280.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Pass with observations.** On CC 42 Pick One (Focus Partners), Review Model Portfolios shows the selected set name and real model titles (Defensive, Conservative, …) with filled allocation tables. Edit, change of set, Back, and return keep the data. The old `None` titles and empty Dynamic Grid after a set change were not seen. CC 107 model titles on the Pick One screen look correct (ICR Portfolio names); full Review there needs the Cash Balance allocation step (left for Swapnil). PDF not downloaded.')
        }
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Case','Result','What was seen') @(
            @('TC-895582-001 First Review titles/allocations (CC 42)', $pass, 'Global Tilt; Defensive…Highly Aggressive; fund rows present.'),
            @('TC-895582-002 Back / continue same set (CC 42)', $pass, 'Still Global Tilt Plus with tables after Back.'),
            @('TC-895582-003 Change model set → Review (CC 42)', $pass, 'Global Tilt Plus + new percentages.'),
            @('TC-895582-004 Edit from Review → return (CC 42)', $pass, 'Edit opened Pick One; after change, Review correct.'),
            @('TC-895582-005 Regression CC 107', $obs, 'ICR set titles correct on models screen; Review not finished (Cash Balance allocation).'),
            @('TC-895582-006 Regression CC 112', $nr, 'Link ready; not walked this session.')
          ) '28%,18%,54%')
        }
      )
    }
    @{
      Id = 'steps'
      Title = 'How we tested'
      Sections = @(
        @{
          Id = 'setup'
          Title = 'Setup'
          Html = (Bullets @(
            'Environment: QA only. Submit not clicked. Download a copy not used.',
            'Primary: command center 42 Ascensus · 3(38) Focus Partners · models PickOne · fixed fund lineup · fixed target date default.',
            'Regression: CC 107 DBCB Ascensus Cash Balance PickOne (ICR portfolios). CC 112 link created.',
            'Payloads: Docs/scenarios/payloads/P42.json, P107.json, P112.json.'
          ))
        }
        @{
          Id = 'walk-a'
          Title = 'Walk A — CC 42 first Review + navigation'
          Html = (Tbl @('Field','Value') @(
            @('Investment','2b859808-083f-485d-a96a-6c0415cc0651'),
            @('Proposal','261214113852'),
            @('Business','QA 895582 P42 261214113852'),
            @('Submission','6b201c0404a2a1493d376459')
          )) +
          (Numbered @(
            'Open the QA link. Landing → Review fund lineup (Fixed) → Save and continue.',
            'Select model set Global Tilt (after an earlier Global Market attempt). Save and continue through plan default and FFR.',
            'On Review, expand Model Portfolios. Confirm Global Tilt and titles Defensive…Highly Aggressive with fund rows. No None.',
            'Edit Model Portfolios. Change set to Global Tilt Plus. Continue through plan default and FFR to Review.',
            'Confirm Global Tilt Plus and Defensive allocations updated (for example VTSAX 7%). No empty Dynamic Grid.',
            'Back from Review, Save and continue back without changing the set. Titles and tables still present. Stop before Submit.'
          )) +
          (Fig 'evidence/01-p42-fund-lineup.png' 'Fixed fund lineup') +
          (Fig 'evidence/02-p42-models-loaded.png' 'Pick One models loaded') +
          (Fig 'evidence/03-p42-review-first-pass.png' 'Review — set name Global Tilt') +
          (Fig 'evidence/04-p42-review-defensive.png' 'Review — Defensive table (not None)') +
          (Fig 'evidence/05-p42-review-after-set-change.png' 'Review after Edit — Global Tilt Plus') +
          (Fig 'evidence/06-p42-review-tilt-plus-defensive.png' 'Defensive after set change') +
          (Fig 'evidence/07-p42-review-after-back.png' 'Review after Back / continue')
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B — CC 107 ICR Pick One (regression)'
          Html = (Tbl @('Field','Value') @(
            @('Investment','35aa1e2f-8bda-4a96-a49a-20643adab1ea'),
            @('Proposal','261214120518'),
            @('Business','QA 895582 P107 261214120518')
          )) +
          (Numbered @(
            'Open CC 107. Fixed fund lineup → Select your model portfolios.',
            'Sets are 3% / 4% / 5% ICR Portfolio (not Global Market).',
            'Select 4% ICR Portfolio. Column header shows 4% ICR PORTFOLIO (not None). Allocations load.',
            'Save and continue reaches Cash Balance investment allocation (must total 100%). Agent stopped here for Swapnil to finish Review + PDF.'
          )) +
          (Fig 'evidence/08-p107-models-3icr.png' 'CC 107 Pick One — ICR portfolio sets') +
          (Fig 'evidence/09-p107-cash-balance-note.png' 'Cash Balance allocation step before Review')
        }
        @{
          Id = 'walk-c'
          Title = 'Walk C — CC 112 (link ready)'
          Html = (Para 'Investment 55a1e7e7-b8b1-4cbe-94a5-a9108c6a3541 (proposal 261214113910) created. Not walked this session. Same Pick One Focus Partners shape as R34.')
        }
      )
    }
    @{
      Id = 'notes'
      Title = 'Notes'
      Sections = @(
        @{
          Id = 'observations'
          Title = 'Observations'
          Html = (Bullets @(
            'Prior defect (2026-11-20): model titles None; after set change, Dynamic Grid empty. Not reproduced on CC 42 this pass.',
            'Set names on CC 42 remain Global Market / Global Tilt / Global Tilt Plus. CC 107 uses 3% / 4% / 5% ICR Portfolio.',
            'Minimum-investment warning can appear on Review. Outside this story. Submit not clicked.',
            'Promote to QA task 899279 was In Progress when pulled; walk used QA Unqork as directed.',
            'Paste-ready: 899280-tfs-comment-plan.html (criteria + links + cases) and 899280-tfs-comment-results.html (results).'
          ))
        }
      )
    }
    @{
      Id = 'evidence'
      Title = 'Evidence'
      Sections = @(
        @{
          Id = 'pics'
          Title = 'Pictures'
          Html = (Para 'Walk pictures are under How we tested. TFS error/expected samples are in evidence/tfs-refs/.')
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
Write-Host "Wrote $name.html / .docx"
