$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '901542-Model-Total-Rounding-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$qa = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'

$pass = @{ t = 'Pass'; s = 'pass' }
$nr = @{ t = 'Not run'; s = 'nr' }
function Pf([string]$t) { @{ t = $t; s = 'pass' } }
function Nr([string]$t) { @{ t = $t; s = 'nr' } }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'Local files') +
  (Para 'Screenshots and the Word file stay in this story folder on the QA Hub machine. Open them from here.') +
  (Tbl @('File','Open') @(
    @('Word report', (L '901542-Model-Total-Rounding-QA-Report.docx' '901542-Model-Total-Rounding-QA-Report.docx')),
    @('Growth total, green 100%', (L '02-models-growth-aggressive-totals-qa.png' 'evidence/02-models-growth-aggressive-totals-qa.png')),
    @('Mercer grid after scroll', (L '02-models-full-table-scrolled-qa.png' 'evidence/02-models-full-table-scrolled-qa.png')),
    @('Review download', (L '03-review-download-a-copy-qa.pdf' 'evidence/03-review-download-a-copy-qa.pdf')),
    @('Custom 99.19 and 98.19', (L '04-custom-99-19-and-98-19-red.png' 'evidence/04-custom-99-19-and-98-19-red.png')),
    @('Custom 99.99', (L '05-custom-99-99-red.png' 'evidence/05-custom-99-99-red.png')),
    @('Custom 100 and 99.99', (L '06-custom-aggressive-100-green.png' 'evidence/06-custom-aggressive-100-green.png')),
    @('Continue blocked', (L '07-near-100-continue-blocked.png' 'evidence/07-near-100-continue-blocked.png'))
  )) +
  (H3 'Related work') +
  (Tbl @('Item','Link') @(
    @('Story 901542', (L 'BUG: IST PRODUCTION ISSUE 99.99999999%' "$tfs/901542")),
    @('901613 Analysis', (L '901613' "$tfs/901613")),
    @('901614 Fix', (L '901614' "$tfs/901614")),
    @('901615 Dev testing', (L '901615' "$tfs/901615")),
    @('901616 QA promotion', (L '901616' "$tfs/901616")),
    @('901617 QA testing (this pass)', (L '901617' "$tfs/901617")),
    @('901663 Horizontal scroll', (L '901663 retested in QA' "$tfs/901663")),
    @('IST Studio', (L 'http://localhost:5088' 'http://localhost:5088'))
  )) +
  (H3 'Links created in IST Studio') +
  (Para 'Portal tokens are not stored. The first Mercer link was submitted. Spare 2 is the 2026-12-07 scroll retest and is still open (not submitted). Spare 3 has not been opened. Open one at a time.') +
  (Tbl @('Walk','Command center','Proposal','Investment','QA address (no token)') @(
    @('Mercer Fixed, submitted','288','261207084105','8215e1a0-fd1c-41d5-ba3d-644ccdd10928', 'Submitted. Do not reuse.'),
    @('Mercer spare 1, fund grid empty','288','261207093707','8c2e0f36-0b91-4f7e-ab25-52214f38db9c', (L 'Open in QA' "$qa`?investmentId=8c2e0f36-0b91-4f7e-ab25-52214f38db9c&userRole=Advisor")),
    @('Mercer spare 2, scroll retest','288','261207093718','861abe32-78a9-45f6-8467-97fd2649b1ca', (L 'Open in QA' "$qa`?investmentId=861abe32-78a9-45f6-8467-97fd2649b1ca&userRole=Advisor")),
    @('Mercer spare 3','288','261207093720','cc678a9b-d9bd-4064-bcb5-6b33b404224c', (L 'Open in QA' "$qa`?investmentId=cc678a9b-d9bd-4064-bcb5-6b33b404224c&userRole=Advisor")),
    @('Custom near-100','23','261207090148','1c5cde05-d69d-4bae-984e-7195f3deda5e', (L 'Open in QA' "$qa`?investmentId=1c5cde05-d69d-4bae-984e-7195f3deda5e&userRole=Advisor"))
  )) +
  (Para 'Spare names: **QA 901542 C288 261207093707**, **QA 901542 C288 261207093718**, **QA 901542 C288 261207093720**. Same product as the submitted walk: Ascensus, Advisor Sold, Fee Based, 3(38) Mercer Advisors, models Fixed. The custom walk is command center 23 so percentages can be typed. Funds on that walk: VBTLX, VTSAX, VFIAX.') +
  (H3 'Criteria') +
  (Bullets @(
    'Mercer Growth (4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8) displays green **100%**. The production total 99.999999999999 does not appear.',
    'A custom total of **99.19**, **98.19**, or **99.99** stays that number, in red, and is not shown as 100%.',
    'A real 100, including 0.1 + 0.2 + 99.7, displays green **100%**.',
    'Save and continue stays on the page while a used column is short of 100%.',
    'Back and other clicking does not bring 99.999 back.',
    'The horizontal scrollbar on the Mercer model grid brings the full AGGRESSIVE header into view, lined up with the Aggressive cells.',
    'Submit is not clicked.'
  )) +
  (H3 'What we tested') +
  (Tbl @('What we tested','Result','Observation') @(
    @('Mercer Fixed, Growth 4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8, first open', $pass, 'Green 100%. Page text has no 99.999.'),
    @('Same Mercer link, Back from Review to the model grid', $pass, 'Totals still 100%. Fixed percent cells are read-only.'),
    @('Review the plan, Growth percentages', $pass, 'Same six numbers. Submit not clicked.'),
    @('Custom 50 + 49.19 + 0', $pass, 'Red 99.19%. Not rounded to 100%.'),
    @('Custom 40 + 30 + 28.19', $pass, 'Red 98.19%. Not rounded to 100%.'),
    @('Custom 33.3 + 33.3 + 33.4', $pass, 'Green 100%. A real 100 still passes.'),
    @('Custom 33.33 three times', $pass, 'Red 99.99%. Not rounded to 100%.'),
    @('Typed 33.33333333', $pass, 'Editor stores 33.33%. Total stays red 99.99%.'),
    @('Custom 0.1 + 0.2 + 99.7', $pass, 'Green 100%. The 0.1 + 0.2 float does not show 99.999.'),
    @('Save and continue with the short columns', $pass, 'Blocked. "Model allocations must equal 100%."'),
    @('Back to Yes/No, then forward, on the custom grid', $pass, 'Unsaved percents cleared to 0%. No 99.999.'),
    @('Aggressive column scroll on the Mercer grid, spare 2', $pass, 'Scrollbar max 246 px. AGGRESSIVE header and cells share the same edge and sit fully in the viewport. No 99.999.')
  ) '34%,12%,54%') +
  (Fig 'evidence/02-models-growth-aggressive-totals-qa.png' 'Mercer Growth total is green 100%. Aggressive is still clipped. Scrollbar is visible.' 640) +
  (Fig 'evidence/04-custom-99-19-and-98-19-red.png' 'Custom grid. 99.19% and 98.19% are red. 33.3 + 33.3 + 33.4 is green 100%.' 700) +
  (Fig 'evidence/06-custom-aggressive-100-green.png' '33.33 three times is red 99.99%. Aggressive 0.1 + 0.2 + 99.7 is green 100%.' 700) +
  (Fig 'evidence/07-near-100-continue-blocked.png' 'Save and continue stayed on the page. Allocations must equal 100%.' 700)

$model = @{
  Title = '901542 — Model total shows 100%'
  Subtitle = 'IST QA · Sprint 112 · Task 901617 · 2026-12-07 · QA only · Submit not clicked'
  DocxHeader = '901542 Model total rounding'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass with observations'; c = 'pass' }
    @{ t = 'CC 288 Mercer Fixed'; c = 'info' }
    @{ t = 'Near-100 stayed red'; c = 'pass' }
    @{ t = '901663 scroll Pass'; c = 'pass' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Portal tokens are not in this report. Paste <code>901617-qa-testing-99-99999999.html</code> onto task 901617.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Pass with observations.** Mercer Growth shows green **100%**. Custom totals of 99.19, 98.19, and 99.99 stay red and block Save and continue. The 2026-12-07 retest of **901663** passes: the horizontal scrollbar brings the full AGGRESSIVE header into view, lined up with the Aggressive cells.') +
                 (Para 'Acceptance criteria on 901542 are empty. The expected result is the 2026-12-04 discussion: the command center values already sum to 100, and the screen must round the browser total. Near-100 values that are not 100 must stay short of 100.')
        }
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Id','Title','Result') @(
                    @('TC-901542-001','Growth column total displays 100%', $pass),
                    @('TC-901542-002','Review lists the same percentages', $pass),
                    @('TC-901542-003','Last column scroll (task 901663)', $pass),
                    @('TC-901542-004','99.19 and 98.19 stay short of 100%', $pass),
                    @('TC-901542-005','33.33 three times stays 99.99%', $pass),
                    @('TC-901542-006','0.1 + 0.2 + 99.7 displays 100%', $pass),
                    @('TC-901542-007','Continue blocked while a column is short', $pass),
                    @('TC-901542-008','Back does not bring back 99.999', $pass)
                 ))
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
                    'Environment: **QA only**. IST Studio → Create link. Submit **not** clicked.',
                    'Mercer Fixed = command center **288**. Custom near-100 = command center **23**.',
                    'Portal tokens not stored. Prefer ``loadingpage?investmentId=…&userRole=Advisor``.'
                 ))
        }
        @{
          Id = 'walk-mercer'
          Title = 'Walk A — Mercer Fixed Growth 100% (CC 288)'
          Html = (Tbl @('Field','Value') @(
                    @('Investment (submitted)', '8215e1a0-fd1c-41d5-ba3d-644ccdd10928'),
                    @('Spare 2 scroll retest', '861abe32-78a9-45f6-8467-97fd2649b1ca'),
                    @('Proposal spare 2', '261207093718')
                 )) +
                 (Numbered @(
                   'Create CC 288 Mercer Fixed / Ascensus Fee Based / 3(38) Mercer Advisors.',
                   'Open models grid — Growth column (4.8+38.4+20+6.4+9.6+20.8) shows green **100%** (no 99.999).',
                   'Scroll horizontal bar to end — AGGRESSIVE header lines up with Aggressive cells (901663).',
                   'Continue to Review (optional) — same percentages. **Do not Submit.**'
                 )) +
                 (Fig 'evidence/02-models-growth-aggressive-totals-qa.png' 'Walk A: Growth green 100%.' 640) +
                 (Fig 'evidence/02-models-full-table-scrolled-qa.png' 'Walk A: Mercer grid after horizontal scroll.' 700)
        }
        @{
          Id = 'walk-custom'
          Title = 'Walk B — Custom near-100 stays red (CC 23)'
          Html = (Tbl @('Field','Value') @(
                    @('Investment', '1c5cde05-d69d-4bae-984e-7195f3deda5e'),
                    @('Proposal', '261207090148'),
                    @('Funds', 'VBTLX, VTSAX, VFIAX')
                 )) +
                 (Numbered @(
                   'Create CC 23 Custom link. Enter near-100 totals: 99.19, 98.19, 99.99 — stay **red**, not rounded to 100%.',
                   'Enter a true 100 (e.g. 0.1+0.2+99.7 or 33.3×3) — green **100%**.',
                   'With a short column, Save and continue stays blocked with allocations-must-equal-100 message.',
                   'Back then forward clears unsaved custom percents; no 99.999 returns. Stop before Submit.'
                 )) +
                 (Fig 'evidence/04-custom-99-19-and-98-19-red.png' 'Walk B: 99.19 / 98.19 red.' 700) +
                 (Fig 'evidence/05-custom-99-99-red.png' 'Walk B: 99.99 red.' 700) +
                 (Fig 'evidence/06-custom-aggressive-100-green.png' 'Walk B: real 100 green.' 700) +
                 (Fig 'evidence/07-near-100-continue-blocked.png' 'Walk B: Continue blocked while short.' 700)
        }
      )
    }
    @{
      Id = 'rollpro'
      Title = 'ROLL TO PRO'
      Sections = @(
        @{
          Id = 'pro-guard'
          Title = 'Before you start (PRO — Swapnil only)'
          Html = (Callout 'warn' '**ROLL TO PRO — manual.** Agent never opens PRO IST / Partner Dashboard PRO. One IST tab. No portal tokens in files. **Submit not clicked** unless release checkout requires Complete.') +
                 (Bullets @(
                   'QA Pass for Mercer 100%, near-100 red, continue blocked, 901663 scroll.',
                   'Need PRO advisor that can create Fixed Mercer (CC 288 shape) and Custom (CC 23 shape) investments.'
                 ))
        }
        @{
          Id = 'pro-create'
          Title = 'Create the PRO investments'
          Html = (Para 'PRO Partner Dashboard → Create New IST Record (match QA criteria).') +
                 (Tbl @('Walk','Product criteria') @(
                   @('Mercer Fixed', 'Ascensus · Advisor Sold · Fee Based · 3(38) Mercer Advisors · models Fixed (CC 288 shape)'),
                   @('Custom near-100', 'Ascensus · Advisor Sold · Fee Based · Custom fund list / models (CC 23 shape)')
                 ) '28%,72%')
        }
        @{
          Id = 'pro-matrix'
          Title = 'Expected behaviour matrix'
          Html = (Tbl @('Case','What you do','Expected','QA','PRO') @(
                    @('1 — Mercer 100%', 'Open Fixed Mercer models grid', 'Growth total green 100%; no 99.999', (Pf 'PASS'), (Nr 'Not run')),
                    @('2 — Scroll 901663', 'Scroll Mercer grid horizontally', 'AGGRESSIVE header fully visible / aligned', (Pf 'PASS'), (Nr 'Not run')),
                    @('3 — Near-100 red', 'Custom 99.19 / 98.19 / 99.99', 'Stay red; not shown as 100%', (Pf 'PASS'), (Nr 'Not run')),
                    @('4 — True 100', 'Custom 0.1+0.2+99.7 (or equal 100)', 'Green 100%', (Pf 'PASS'), (Nr 'Not run')),
                    @('5 — Continue block', 'Save and continue while short', 'Blocked; must equal 100%', (Pf 'PASS'), (Nr 'Not run'))
                 ) '14%,28%,30%,14%,14%')
        }
        @{
          Id = 'pro-steps'
          Title = 'Exact PRO steps'
          Html = (Numbered @(
                   'Create Mercer Fixed PRO plan → open models → confirm Growth **100%** green; scroll Aggressive into view.',
                   'Create Custom PRO plan → type near-100 totals → confirm red + Continue blocked.',
                   'Type a real 100 → green. Back/forward must not resurrect 99.999.',
                   'Stop before Submit. Capture screenshots in your notes (not agent PRO automation).'
                 ))
        }
        @{
          Id = 'pro-checklist'
          Title = 'PRO sign-off checklist'
          Html = (RollToProChecklist '901542' @(
                    @{ Id = 'mercer'; Label = 'Case 1 — Mercer Growth 100% Pass in PRO' }
                    @{ Id = 'scroll'; Label = 'Case 2 — Aggressive column scroll Pass in PRO' }
                    @{ Id = 'near100'; Label = 'Case 3 — Near-100 stays red Pass in PRO' }
                    @{ Id = 'true100'; Label = 'Case 4 — True 100 green Pass in PRO' }
                    @{ Id = 'block'; Label = 'Case 5 — Continue blocked while short Pass in PRO' }
                    @{ Id = 'nosubmit'; Label = 'Submit not clicked (unless release requires Complete)' }
                    @{ Id = 'close'; Label = 'PO OK → close QA task 901617' }
                 ))
        }
      )
    }
    @{
      Id = 'evidence'
      Title = 'Evidence'
      Sections = @(
        @{
          Id = 'grid'
          Title = 'Pictures'
          Html = (Para 'The same pictures are at the top of this report, next to the table to paste onto 901617.') +
                 (Fig 'evidence/02-models-full-table-scrolled-qa.png' 'Mercer grid after the horizontal scroll. Visible totals are green 100%.' 700) +
                 (Fig 'evidence/05-custom-99-99-red.png' 'Custom grid scrolled. Three columns of 33.33 total red 99.99%.' 700) +
                 (Para 'Review lists Growth as FXAIX 38.4%, VIMAX 9.6%, SWSSX 6.4%, VTMGX 20.8%, FPADX 4.8%, SWAGX 20%. Download a copy is `evidence/03-review-download-a-copy-qa.pdf`.')
        }
      )
    }
    @{
      Id = 'notes'
      Title = 'Notes'
      Sections = @(
        @{
          Id = 'obs'
          Title = 'Observations'
          Html = (Callout 'pass' '**901663 retest, spare 2 (proposal 261207093718).** At rest the Aggressive header sits past the center viewport. Scrolling the horizontal bar to the end (246 px on this window) puts the AGGRESSIVE header and the Aggressive cells on the same edge, fully inside the viewport. Growth is still green 100% (4.8, 38.4, 20, 6.4, 9.6, 20.8). No 99.999. Submit was not clicked.') +
                 (Para 'A "Data is loading, please wait." dialog stayed on top of the model grid after the 100% cells were already on the page and blocked Back and Save and continue until it was closed. Spare 1 (proposal 261207093707) opened to an empty fund lineup (Page 1 of 0), so the signed scroll result is spare 2.') +
                 (Para 'The custom percent editor stores two decimal places. 33.33333333 becomes 33.33, and the total stays 99.99%.') +
                 (Para 'Back from the custom grid, then forward, cleared the unsaved percentages to 0%. Mercer totals survived Back and stayed 100%.') +
                 (Para 'Review also shows a minimum-investment warning. It is outside this story. Submit was not clicked.') +
                 (Para 'Paste-ready comment, same table and pictures: `901617-qa-testing-99-99999999.html`.')
        }
      )
    }
  )
}

# refresh badges/subtitle for ROLL TO PRO
$model.Subtitle = 'IST QA · Sprint 112 · Task 901617 · ROLL TO PRO ready · 2026-12-07 · QA only · Submit not clicked'
$model.Badges = @(
  @{ t = 'ROLL TO PRO'; c = 'info' }
  @{ t = 'Pass with observations'; c = 'pass' }
  @{ t = 'CC 288 Mercer Fixed'; c = 'info' }
  @{ t = 'Near-100 stayed red'; c = 'pass' }
  @{ t = '901663 scroll Pass'; c = 'pass' }
)

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
