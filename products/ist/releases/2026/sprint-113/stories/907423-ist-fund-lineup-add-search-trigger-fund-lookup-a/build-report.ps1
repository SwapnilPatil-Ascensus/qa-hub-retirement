$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$name = '907423-Fund-Lineup-Three-Char-Search-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$arc = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/istfundlineupopenarc/submission/6b1b1c5104a2a1493d35942c'
$load = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'

$pass = @{ t = 'Pass'; s = 'pass' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'What this is') +
  (Para 'Story 907423 lowers the inline add-fund search minimum from 4 to 3 characters on Build a fund lineup. QA task 909117. Sprint 113. Submit was not clicked.') +
  (H3 'Verdict') +
  (Callout 'pass' '**Pass.** Inline add-fund search returns results after 3 characters (ticker and fund name). Two characters still do not search. VFIAX is findable in both inline search and Available funds for query VFI.') +
  (H3 'Work items') +
  (Tbl @('Item','Link') @(
    @('Story 907423', (L '907423' "$tfs/907423")),
    @('QA task 909117', (L '909117' "$tfs/909117"))
  )) +
  (H3 'Investments (no portal token)') +
  (Tbl @('Proposal','Investment','Business','Open (deep arc)') @(
    @('261221150514', 'c193c07d-dfa5-43e0-b71f-00c3cd42672a', 'QA 893804 C23 261221150514', (L 'Fund lineup' "$arc`?investmentId=c193c07d-dfa5-43e0-b71f-00c3cd42672a&userRole=Advisor")),
    @('(existing)', '77e8ec9b-65bb-41a3-b67c-c8fcb124060a', 'Swapnil Review Models Test 654503', (L 'Fund lineup' "$arc`?investmentId=77e8ec9b-65bb-41a3-b67c-c8fcb124060a&userRole=Advisor"))
  )) +
  (Para (Link 'QA link matrix' '00-qa-link-matrix.md') + ' explains why deep Unqork lineup URLs can work when secure-qa portal links do not.') +
  (H3 'Criteria') +
  (Tbl @('Criterion','QA result') @(
    @('3-character minimum (ticker or name)', $pass),
    @('4+ characters unchanged', $pass),
    @('Match Available funds for 3-char query', $pass),
    @('Under 3 characters — no search', $pass),
    @('Performance at 3 characters', $pass)
  ) '72%,28%')

$model = @{
  Title = '907423 — Fund lineup add-search at 3 characters'
  Subtitle = 'IST QA · Sprint 113 · Task 909117 · 2026-12-21 · QA only · Submit not clicked'
  DocxHeader = '907423 three-character search'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass'; c = 'pass' }
    @{ t = 'CC 23 Custom'; c = 'info' }
    @{ t = 'Submit not clicked'; c = 'info' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Paste <code>909117-tfs-comment-plan.html</code> then <code>909117-tfs-comment-results.html</code> on task 909117. Not posted to TFS.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Id','Title','Result') @(
            @('TC-907423-001', 'Two characters — no lookup', $pass),
            @('TC-907423-002', 'Three ticker chars — VFI / VFIAX', $pass),
            @('TC-907423-003', 'Four-plus characters', $pass),
            @('TC-907423-004', 'Three fund-name chars — 500', $pass),
            @('TC-907423-005', 'Available funds parity — VFI', $pass),
            @('TC-907423-006', 'Fresh C23 — VTS / VTSAX', $pass),
            @('TC-907423-007', 'Performance', $pass)
          ))
        }
      )
    }
    @{
      Id = 'steps'
      Title = 'How we tested'
      Sections = @(
        @{
          Id = 'walk-a'
          Title = 'Walk A — Primary investment (77e8ec9b)'
          Html = (Numbered @(
            'Opened Build a fund lineup via istfundlineupopenarc deep link on retsupport-qax.',
            'Ticker mode: typed VF — no dropdown results.',
            'Typed VFI — dropdown listed VFIAX and related tickers.',
            'Switched to Search by fund name; typed 500 — name matches including Vanguard S&P 500 ETF.',
            'Browse available funds: searched VFI — grid filtered to VF* tickers including VFIAX.'
          )) +
          (Fig 'evidence/02-three-chars-vfi-results.png' 'Inline search after VFI (3 characters).') +
          (Fig 'evidence/03-available-funds-vfi-match.png' 'Available funds filtered by VFI; VFIAX on page 2.') +
          (Fig 'evidence/04-fund-name-three-chars-500.png' 'Fund name search after 500 (3 characters).')
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B — Fresh C23 (c193c07d)'
          Html = (Numbered @(
            'Created CC 23 proposal 261221150514 via QA onboarding API (no token stored).',
            'Confirmed loadingpage opens Lets get started; deep arc opens fund lineup directly.',
            'On fund lineup, typed VTS — VTSAX appeared after three characters.'
          )) +
          (Para 'Portal link from API redirects to Unqork OIDC; use deep arc or loadingpage when secure-qa SSO is down.')
        }
      )
    }
    @{
      Id = 'links'
      Title = 'QA links'
      Sections = @(
        @{
          Id = 'matrix'
          Title = 'Entry matrix'
          Html = (Tbl @('Entry','Result') @(
            @('istfundlineupopenarc + investmentId', $pass),
            @('loadingpage + investmentId', $pass),
            @('portalLink from investment API', @{ t = 'SSO-dependent'; s = 'warn' }),
            @('/display/loadingpage', @{ t = '404 — do not use'; s = 'fail' })
          )) +
          (Para 'See 00-qa-link-matrix.md for full table.')
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $PSScriptRoot -Name $name -Docx
Write-Host "Wrote $name.html and .docx"