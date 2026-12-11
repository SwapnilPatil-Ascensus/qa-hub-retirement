$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '902978-Two-Decimal-Percent-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$qa = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'

$pass = @{ t = 'Pass'; s = 'pass' }
$obs = @{ t = 'Pass with observation'; s = 'obs' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'Local files') +
  (Para 'Screenshots and the Word file stay in this story folder. Portal tokens are not stored.') +
  (Tbl @('File','Open') @(
    @('Word report', (L '902978-Two-Decimal-Percent-QA-Report.docx' '902978-Two-Decimal-Percent-QA-Report.docx')),
    @('Hard stop at 20.12', (L '09-hard-stop-20-12.png' 'evidence/09-hard-stop-20-12.png')),
    @('Bulk entry reduced to 33.45', (L '10-bulk-entry-33-45.png' 'evidence/10-bulk-entry-33-45.png')),
    @('Green 100% for 0.1 + 0.2 + 99.7', (L '16-total-green-100.png' 'evidence/16-total-green-100.png')),
    @('Mercer Growth green 100%', (L '31-c288-growth-green-100.png' 'evidence/31-c288-growth-green-100.png'))
  )) +
  (H3 'Related work') +
  (Tbl @('Item','Link') @(
    @('Story 902978', (L 'IST Create Model Portfolios — Limit percentage entry to two decimal places' "$tfs/902978")),
    @('903433 Analysis', (L '903433' "$tfs/903433")),
    @('903434 Development', (L '903434' "$tfs/903434")),
    @('903435 Dev testing', (L '903435' "$tfs/903435")),
    @('903436 QA promotion', (L '903436' "$tfs/903436")),
    @('903437 QA testing (this pass)', (L '903437' "$tfs/903437")),
    @('904950 Fixing Dev testing issues', (L '904950' "$tfs/904950")),
    @('Story 901542 regression', (L 'BUG: IST PRODUCTION ISSUE 99.99999999%' "$tfs/901542"))
  )) +
  (H3 'Investments walked') +
  (Para 'QA only. Portal tokens are not stored. Submit was not clicked.') +
  (Tbl @('Walk','Command center','Proposal','Investment','Business','QA address (no token)') @(
    @('Custom Create model portfolios', '23', '261211083143', '55f7cb40-ee59-4b9d-ad05-3e2884ac13e1', 'QA 902978 C23 261211083143', (L 'Open in QA' "$qa`?investmentId=55f7cb40-ee59-4b9d-ad05-3e2884ac13e1&userRole=Advisor")),
    @('Mercer Fixed Review models', '288', '261211085501', 'b3a9197e-d54d-4ed6-83ab-ce7f0e134dcf', 'QA 902978 C288 261211085501', (L 'Open in QA' "$qa`?investmentId=b3a9197e-d54d-4ed6-83ab-ce7f0e134dcf&userRole=Advisor"))
  )) +
  (H3 'Criteria') +
  (Bullets @(
    'AC1: typing stops at two decimal places.',
    'AC2: 20, 20.1, and 20.12 are accepted.',
    'AC3: a longer entry or paste never keeps more than two decimals. Prefer a hard stop.',
    'AC4: totals use the two-decimal values. Continue still requires 100%.',
    'AC5: Mercer Fixed Review model portfolios Growth still displays green 100% for 4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8, not a long float such as 99.99999999%.'
  )) +
  (H3 'What we tested') +
  (Tbl @('What we tested','Result','Observation') @(
    @('Type 20.12999999, and extra digits after 20.12', $pass, 'Focused value stays 20.12. Committed cell shows 20.12%.'),
    @('Type 20, 20.1, and 20.12', $pass, 'Committed as 20%, 20.1%, and 20.12%.'),
    @('Bulk entry of 33.456789', $obs, 'Reduced to 33.45 while the cell was still focused, then committed as 33.45%. A real clipboard paste was not delivered by the automation.'),
    @('Totals from two-decimal values', $pass, '0.1 + 0.2 + 99.7 is green 100%. Three 33.33 cells total red 99.99%. 99.19 and 98.19 stay red. 60 + 50 totals red 110%.'),
    @('Save and continue while short or over 100%', $pass, 'Stayed on Create model portfolios. Allocations must equal 100%.'),
    @('Save and continue when four models total 100%', $pass, 'Advanced to Select the investment default. Submit was not clicked.'),
    @('Mercer Fixed Growth total', $pass, 'Review model portfolios shows green 100%. Page text has no 99.999. Review lists the same Growth percentages.')
  ) '36%,18%,46%')

$model = @{
  Title = '902978 — Limit model percentage entry to two decimal places'
  Subtitle = 'IST QA · Sprint 112 · Task 903437 · 2026-12-11 retest · QA only · Submit not clicked'
  DocxHeader = '902978 Two decimal places'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass with observations'; c = 'pass' }
    @{ t = 'CC 23 Custom'; c = 'info' }
    @{ t = '901542 Growth 100%'; c = 'pass' }
    @{ t = 'Submit not clicked'; c = 'info' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Paste <code>903437-tfs-comment.html</code> onto task 903437.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Pass with observations.** Create model portfolios stops a percentage at two decimals while it is typed. 20, 20.1, and 20.12 are accepted. Totals use those two-decimal values, and Save and continue still requires 100%. Mercer Fixed Review model portfolios still shows Growth as green 100%.') +
                 (Para 'Observations outside the decimal rule: the model grid once showed fewer fund rows than the saved lineup, Back from models left the lineup short or empty, and a reload restored the last saved fund. Those did not change the decimal result. A real clipboard paste was not delivered by the automation; bulk entry of more than two decimals was reduced at input time.')
        }
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Id','Title','Result') @(
            @('TC-902978-001', 'More than two decimals cannot be typed', $pass),
            @('TC-902978-002', 'Whole number and one / two decimals still work', $pass),
            @('TC-902978-003', 'Longer entry does not keep extra digits', $obs),
            @('TC-902978-004', 'Column total uses two-decimal values; continue still needs 100%', $pass),
            @('TC-902978-005', 'Fixed Mercer Review Growth still green 100%', $pass)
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
            'Environment: **QA only**. Submit **not** clicked.',
            'Custom Create model portfolios = command center **23**. Funds VBTLX, VTSAX, VFIAX.',
            'Mercer Fixed regression = command center **288**, models Fixed, fund list Ascensus Mercer 3(38).',
            'Portal tokens not stored.'
          ))
        }
        @{
          Id = 'walk-a'
          Title = 'Walk A — Two-decimal entry on Create model portfolios (CC 23)'
          Html = (Tbl @('Field','Value') @(
            @('Investment', '55f7cb40-ee59-4b9d-ad05-3e2884ac13e1'),
            @('Proposal', '261211083143'),
            @('Business', 'QA 902978 C23 261211083143'),
            @('Submission', '6b1bfb5d0c394d744325aa63')
          )) +
          (Numbered @(
            'Create a fresh CC 23 investment. Open the blank fund list and add VFIAX, VTSAX, and VBTLX.',
            'Save and continue, answer Yes to model portfolios, and open Create model portfolios.',
            'Type 20.12999999. The focused value stops at 20.12.',
            'Commit 20 as 20%, 20.1 as 20.1%, and 20.12 as 20.12%.',
            'Reopen 20.12 and type extra digits. The focused value stays 20.12.',
            'Enter 33.456789 as one value. The focused field shows 33.45, and the committed cell shows 33.45%.'
          )) +
          (Fig 'evidence/01-landing.png' 'Walk A: landing for QA 902978 C23 261211083143.' 700) +
          (Fig 'evidence/02-lineup-three-funds.png' 'Walk A: fund lineup with the three funds.' 700) +
          (Fig 'evidence/03-create-models.png' 'Walk A: Create model portfolios.' 700) +
          (Fig 'evidence/04-first-open-hard-stop-20-12.png' 'Walk A: first open, typing more than two decimals stays at 20.12.' 700) +
          (Fig 'evidence/05-committed-20.png' 'Walk A: 20 committed as 20%. Conservative total 20% in red.' 700) +
          (Fig 'evidence/06-committed-20-1.png' 'Walk A: 20.1 committed as 20.1%. Growth & Income total 20.1% in red.' 700) +
          (Fig 'evidence/07-typed-20-12.png' 'Walk A: 20.12 while the cell is focused.' 700) +
          (Fig 'evidence/08-committed-20-12.png' 'Walk A: 20.12 committed as 20.12%. Total 20.12% in red.' 700) +
          (Fig 'evidence/09-hard-stop-20-12.png' 'Walk A: extra digits after 20.12 do not change the focused value.' 700) +
          (Fig 'evidence/10-bulk-entry-33-45.png' 'Walk A: 33.456789 is reduced to 33.45 while focused.' 700) +
          (Fig 'evidence/11-total-33-45.png' 'Walk A: committed 33.45%. Conservative total 33.45% in red.' 700)
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B — Totals, rounding, and continue (CC 23)'
          Html = (Tbl @('Field','Value') @(
            @('Investment', '55f7cb40-ee59-4b9d-ad05-3e2884ac13e1'),
            @('Funds', 'VBTLX, VTSAX, VFIAX')
          )) +
          (Numbered @(
            'Enter Conservative 0.1, 0.2, and 99.7. The total displays green 100%.',
            'Type 33.33999 on Growth & Income. The focused value stays 33.33.',
            'Enter 33.33 three times. The total displays red 99.99%.',
            'Enter 99.19, then 98.19, on Moderately-Conservative. Each total stays red.',
            'Enter Moderate 60 and 50. The total displays red 110%.',
            'Select Quarterly. Save and continue stays on the page while a used column is short of or over 100%.',
            'Set Growth & Income to 40, 30, 30, Moderately-Conservative to 50, 25, 25, and Moderate to 40, 30, 30.',
            'Save and continue advances to the plan default question. Stop before Submit.'
          )) +
          (Fig 'evidence/14-three-rows.png' 'Walk B: three fund rows on Create model portfolios.' 700) +
          (Fig 'evidence/15-typed-0-1.png' 'Walk B: 0.1 entered on Conservative.' 700) +
          (Fig 'evidence/16-total-green-100.png' 'Walk B: 0.1 + 0.2 + 99.7 displays green 100%.' 700) +
          (Fig 'evidence/17-hard-stop-33-33.png' 'Walk B: 33.33999 stays 33.33 while focused.' 700) +
          (Fig 'evidence/18-growth-99-99-red.png' 'Walk B: three 33.33 cells total red 99.99%.' 700) +
          (Fig 'evidence/19-total-99-19-red.png' 'Walk B: 99.19 stays red and is not shown as 100%.' 700) +
          (Fig 'evidence/20-total-98-19-red.png' 'Walk B: 98.19 stays red.' 700) +
          (Fig 'evidence/21-total-110-red.png' 'Walk B: Moderate 60 + 50 totals red 110%. Growth & Income 99.99% stays red.' 700) +
          (Fig 'evidence/12-continue-blocked-short.png' 'Walk B: Save and continue blocked while totals are short of 100%.' 700) +
          (Fig 'evidence/22-continue-blocked-over.png' 'Walk B: Save and continue blocked while Growth & Income is 99.99% and Moderate is 110%.' 700) +
          (Fig 'evidence/23-three-models-green-100.png' 'Walk B: Growth & Income and Moderately-Conservative display green 100%.' 700) +
          (Fig 'evidence/24-four-models-green-100.png' 'Walk B: Moderate also displays green 100%.' 700) +
          (Fig 'evidence/25-continue-advanced.png' 'Walk B: Save and continue advanced after the used models totaled 100%. Submit was not clicked.' 700)
        }
        @{
          Id = 'walk-c'
          Title = 'Walk C — Mercer Fixed Growth total (CC 288, story 901542)'
          Html = (Tbl @('Field','Value') @(
            @('Investment', 'b3a9197e-d54d-4ed6-83ab-ce7f0e134dcf'),
            @('Proposal', '261211085501'),
            @('Business', 'QA 902978 C288 261211085501'),
            @('Command center', '288, models Fixed')
          )) +
          (Numbered @(
            'Create a fresh CC 288 Mercer Fixed investment and open it.',
            'Continue through the fixed fund lineup to Review model portfolios.',
            'Read Growth: 4.8, 38.4, 20, 6.4, 9.6, 20.8. The total displays green 100%.',
            'Continue to Review the plan and open Model Portfolios. Growth lists the same percentages. Stop before Submit.'
          )) +
          (Fig 'evidence/28-c288-landing.png' 'Walk C: landing for QA 902978 C288 261211085501.' 700) +
          (Fig 'evidence/29-c288-fund-lineup.png' 'Walk C: fixed Mercer fund lineup.' 700) +
          (Fig 'evidence/30-c288-review-models.png' 'Walk C: Review model portfolios with Growth 4.8, 38.4, 20, 6.4, 9.6, and 20.8.' 700) +
          (Fig 'evidence/31-c288-growth-green-100.png' 'Walk C: Growth and the other model totals display green 100%.' 700) +
          (Fig 'evidence/32-c288-review-growth.png' 'Walk C: Review lists Growth as 38.4%, 9.6%, 6.4%, 20.8%, 4.8%, and 20%. No 99.999.' 700)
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
          Html = (Para 'Create model portfolios once showed only one fund row while the lineup had three funds. After the three funds were saved again, the model grid showed No Rows To Show until the page was reloaded.') +
                 (Fig 'evidence/26-models-empty-until-reload.png' 'Model grid before the reload that brought the three fund rows back.' 700) +
                 (Para 'Back from models to the lineup left the saved funds short. One return showed only VBTLX. A later return showed no funds. A reload restored the last saved fund, VFIAX.') +
                 (Fig 'evidence/13-lineup-empty-after-back.png' 'Lineup after Back showed no funds.' 700) +
                 (Fig 'evidence/27-reload-one-fund.png' 'Reload restored VFIAX only.' 700) +
                 (Para 'Keyboard paste of 33.456789 and of 33.45 did not change the open cell. The clipboard write did not reach the page. Bulk entry of 33.456789 did reduce the value to 33.45 at input time.') +
                 (Para 'Review on the Mercer investment shows a minimum-investment warning. It is outside this story. Submit was not clicked.') +
                 (Para 'Paste-ready comment: `903437-tfs-comment.html`.')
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
          Html = (Para 'The walk pictures are under How we tested. The same files are in evidence/.') +
                 (Fig 'evidence/09-hard-stop-20-12.png' 'Hard stop at two decimals.' 700) +
                 (Fig 'evidence/31-c288-growth-green-100.png' 'Mercer Growth total green 100%.' 700)
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
