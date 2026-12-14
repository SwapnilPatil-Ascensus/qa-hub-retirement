$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '895581-Hide-Models-Review-Section-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$qa = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'

$pass = @{ t = 'Pass'; s = 'pass' }
$obs = @{ t = 'Pass with observation'; s = 'obs' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'Local files') +
  (Para 'Screenshots and the Word file stay in this story folder. Portal tokens are not stored. Submit was not clicked. PDF was not opened.') +
  (Tbl @('File','Open') @(
    @('Word report', (L '895581-Hide-Models-Review-Section-QA-Report.docx' '895581-Hide-Models-Review-Section-QA-Report.docx')),
    @('Walk A Review — section hidden', (L '01-h1-review-no-models.png' 'evidence/01-h1-review-no-models.png')),
    @('Walk B Review — section hidden', (L '02-h3-review-no-models.png' 'evidence/02-h3-review-no-models.png')),
    @('Walk C Review — section shown', (L '03-h4-review-models-shown.png' 'evidence/03-h4-review-models-shown.png'))
  )) +
  (H3 'Related work') +
  (Tbl @('Item','Link') @(
    @('Story 895581', (L 'Hide Models Portfolio section on Review (ML skip)' "$tfs/895581")),
    @('904493 QA Review (this pass)', (L '904493' "$tfs/904493")),
    @('893804 prior (Edit only)', (L '893804' "$tfs/893804")),
    @('895615 Development', (L '895615' "$tfs/895615")),
    @('901362 Promote to QA', (L '901362' "$tfs/901362"))
  )) +
  (H3 'Investments / links') +
  (Para 'QA only. Command Center 160 (ML · 3(21) · Merrill Lynch · skipModelsCustomML). Portal tokens are not stored.') +
  (Tbl @('Walk','Key','Install','Assets','Expect','Proposal','Investment','QA address (no token)') @(
    @('A hide', 'H1', 'Startup', '500,000', 'Section hidden', '261214133039', 'c1401838-1fa5-456f-a79f-75ddf7a973cf', (L 'Open in QA' "$qa`?investmentId=c1401838-1fa5-456f-a79f-75ddf7a973cf&userRole=Advisor")),
    @('B hide', 'H3', 'Transfer', '500,000', 'Section hidden', '261214133043', 'bc55f86a-6541-4f4f-ab51-4d7a40fe8821', (L 'Open in QA' "$qa`?investmentId=bc55f86a-6541-4f4f-ab51-4d7a40fe8821&userRole=Advisor")),
    @('C show', 'H4', 'Transfer', '2,000,000', 'Section shown', '261214133047', '02a4f542-2fe6-4ed1-8e27-14f36a8d439b', (L 'Open in QA' "$qa`?investmentId=02a4f542-2fe6-4ed1-8e27-14f36a8d439b&userRole=Advisor"))
  )) +
  (H3 'Criteria') +
  (Bullets @(
    'AC1: CC 160 Startup — Model Portfolios section absent on Review (whole section, not Edit-only).',
    'AC2: CC 160 Transfer under $1M — Model Portfolios section absent on Review.',
    'AC3: CC 160 Transfer ≥ $1M — Model Portfolios section present on Review.',
    'AC4: When skipped, Models steps are not offered earlier in the runtime flow.'
  )) +
  (H3 'What we tested') +
  (Tbl @('What we tested','Result','Observation') @(
    @('H1 Startup 500k Review', $pass, 'No Model Portfolios card. Visible: Fund Lineup, Plan Default, Designated. Models steps skipped after lineup.'),
    @('H3 Transfer 500k Review', $pass, 'No Model Portfolios card. Transfer Plan Details present. Liquidate & re-enroll.'),
    @('H4 Transfer 2M Review', $pass, 'Models question shown; chose No. Review shows Model Portfolios Complete + Edit.'),
    @('Download a copy PDF', @{ t = 'Not run'; s = 'info' }, 'Out of scope for this pass.')
  ) '36%,18%,46%')

$model = @{
  Title = '895581 — Hide Model Portfolios section on Review (ML skip)'
  Subtitle = 'IST QA · Sprint 112 · Task 904493 · 2026-12-14 · QA only · Submit not clicked · PDF not downloaded'
  DocxHeader = '895581 Hide Models Review section'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass with observations'; c = 'pass' }
    @{ t = 'CC 160 ML skip'; c = 'pass' }
    @{ t = 'Section hide (not Edit-only)'; c = 'pass' }
    @{ t = 'Submit not clicked'; c = 'info' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Paste <code>904493-tfs-comment-plan.html</code> then <code>904493-tfs-comment-results.html</code> onto task 904493.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Pass with observations.** On CC 160, when models are skipped (Startup, or Transfer under $1M), the whole Model Portfolios section is hidden on Review — not merely missing Edit. When Transfer assets are $2M, the Models question appears and Review still shows the Model Portfolios section with Complete and Edit. Submit and PDF were not used.')
        }
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Case','Result','What was seen') @(
            @('TC-895581-001 Startup 500k section hidden', $pass, 'No Model Portfolios Complete/Edit card. Heading only under ng-hide.'),
            @('TC-895581-002 Transfer 500k section hidden', $pass, 'Same hide behaviour; Transfer Plan Details present.'),
            @('TC-895581-003 Transfer 2M section shown', $pass, 'Models question Yes/No; Review Model Portfolios Complete + Edit.')
          ) '32%,16%,52%')
        }
        @{
          Id = 'obs'
          Title = 'Observations'
          Html = (Bullets @(
            'Workflow preview on Landing can still list Model Portfolios steps before runtime skip rewrites the path.',
            'Skip Reviews may keep a Model Portfolios heading in the DOM under ng-hide; it is not visible and has no card.',
            'Plan Default still says “model portfolio default” when models are skipped (outside Review AC).',
            'Save Favorite collapsed summary can still label Model Portfolios when models were skipped (outside Review AC).'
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
            'Environment: QA Unqork only. Submit not clicked. PDF not opened.',
            'Command Center 160 · ML · 3(21) · Merrill Lynch · skipModelsCustomML.',
            'Payloads: Docs/scenarios/payloads/H1.json, H3.json, H4.json. Transfer requires planType 401(k).',
            'Funds: VFIAX, VTSAX, VBTLX. Plan default / FFR: VFIAX. Favorites: No. Transfer: None of these → Liquidate & re-enroll.'
          ))
        }
        @{
          Id = 'walk-a'
          Title = 'Walk A — H1 Startup 500k (expect section hidden)'
          Html = (Tbl @('Field','Value') @(
            @('Investment','c1401838-1fa5-456f-a79f-75ddf7a973cf'),
            @('Proposal','261214133039'),
            @('Business','QA 895581 H1 261214133039')
          )) +
          (Numbered @(
            'Open the QA link. Landing then Lets do it.',
            'Build fund lineup: add VFIAX, VTSAX, VBTLX. Save and continue.',
            'Confirm Models steps are not next (workflow goes to Plan Default).',
            'Plan Default: Select individual fund then VFIAX. Save and continue.',
            'FFR: Forfeiture and AFCA then VFIAX. Save and continue.',
            'Save Favorite: No. Save and continue.',
            'Review: confirm Model Portfolios section is absent (no Complete/Edit card). Stop before Submit.'
          )) +
          (Fig 'evidence/01-h1-review-no-models.png' 'H1 Review - Model Portfolios section hidden')
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B - H3 Transfer 500k (expect section hidden)'
          Html = (Tbl @('Field','Value') @(
            @('Investment','bc55f86a-6541-4f4f-ab51-4d7a40fe8821'),
            @('Proposal','261214133043'),
            @('Business','QA 895581 H3 261214133043')
          )) +
          (Numbered @(
            'Open the QA link. Landing then Lets do it.',
            'Fund lineup: VFIAX, VTSAX, VBTLX. Save and continue (Models skipped).',
            'Plan Default and FFR as Walk A. Favorites: No.',
            'Non-liquid assets: None of these. Plan Asset Conversion: Liquidate and re-enroll.',
            'Review: Model Portfolios section absent; Transfer Plan Details present. Stop before Submit.'
          )) +
          (Fig 'evidence/02-h3-review-no-models.png' 'H3 Review - Model Portfolios section hidden')
        }
        @{
          Id = 'walk-c'
          Title = 'Walk C - H4 Transfer 2M (expect section shown)'
          Html = (Tbl @('Field','Value') @(
            @('Investment','02a4f542-2fe6-4ed1-8e27-14f36a8d439b'),
            @('Proposal','261214133047'),
            @('Business','QA 895581 H4 261214133047')
          )) +
          (Numbered @(
            'Open the QA link. Landing then Lets do it.',
            'Fund lineup: VFIAX, VTSAX, VBTLX. Save and continue.',
            'Models question appears. Choose No. Save and continue.',
            'Plan Default and FFR as Walk A. Favorites: No.',
            'Non-liquid: None of these. Liquidate and re-enroll.',
            'Review: Model Portfolios section present with Complete and Edit. Stop before Submit.'
          )) +
          (Fig 'evidence/03-h4-review-models-shown.png' 'H4 Review - Model Portfolios section shown')
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
Write-Host "Wrote $name.html and .docx"
