$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '904412-Favorites-Model-Portfolios-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$fail = @{ t = 'Fail'; s = 'fail' }
$pass = @{ t = 'Pass'; s = 'pass' }
$nr = @{ t = 'Not run'; s = 'nr' }
$obs = @{ t = 'Observation'; s = 'warn' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$header = (H3 'What I need to do') +
  (Bullets @(
    '**Verdict: Fail.** On QA, reusing a favorite with models and choosing I would like to make edits shows the model allocations first. Save and Continue then clears them from the current investment.',
    'After that save, Select model as default is empty. Back returns Create model portfolios with blank allocations and 0% totals.',
    'The saved favorite still shows the model allocations. The wipe is on the reused investment, not on the favorite record.',
    '**How we tested** has Walk A (reported investment), Walk B (fresh reuse of JodiModelFav-ReTest), and the reported screenshots.',
    'Paste `905608-tfs-comment.html` onto QA Review task 905608. Nothing was posted to TFS. Submit was not clicked.'
  )) +
  (H3 'Work items') +
  (Tbl @('Item','State','Owner','Link') @(
    @('Story 904412 - Model portfolios are not saved after Save and Continue', 'Committed', 'Aashay Bhargava', (L '904412' "$tfs/904412")),
    @('904504 Analysis of the issue', 'In Progress', 'Aashay Bhargava', (L '904504' "$tfs/904504")),
    @('904505 Fixing in Dev', 'To Do', 'Aashay Bhargava', (L '904505' "$tfs/904505")),
    @('905608 QA Review', 'To Do', 'Swapnil Patil', (L '905608' "$tfs/905608"))
  )) +
  (H3 'Investments used (no token)') +
  (Tbl @('Walk','CC','Proposal','Investment','Business','Favorite') @(
    @('A reported link', '23 Custom', '654503', '77e8ec9b-65bb-41a3-b67c-c8fcb124060a', 'Swapnil Review Models Test 654503', 'JodiModelFav-ReTest (304)'),
    @('B fresh reuse', '23 Custom', '261210170806', '4bf20751-4022-4884-9511-cf7aee0cfbc4', 'QA 893804 C23 261210170806', 'JodiModelFav-ReTest (304)')
  )) +
  (H3 'Acceptance') +
  (Tbl @('Criterion','QA result') @(
    @('Save and Continue retains the model portfolios, allocation percentages, and selected default model on the current investment, both when going back and when reopening it.', $fail),
    @('Changes made to an investment are retained on that investment without overwriting the saved Favorite.', $fail),
    @('Use Favorite as is still displays the expected models on the review screen.', $nr)
  ) '72%,28%') +
  (Fig 'evidence/904412-reported-empty-model-dropdown.png' 'Reported screen: Model portfolio is selected and Select model as default is empty.' 620) +
  (Fig 'evidence/904412-reported-blank-model-grid.png' 'Reported screen: Create model portfolios allocations are blank and totals are 0%.' 620)

$model = @{
  Title = '904412 - IST Favorites | Model portfolios are not saved after Save and Continue'
  Subtitle = 'IST · Sprint 112 · QA Review 905608 · 2026-12-10 · QA only · Fail, defect reproduced'
  DocxHeader = '904412 Favorites model portfolios'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Fail'; c = 'fail' }
    @{ t = 'QA reproduced'; c = 'fail' }
    @{ t = 'CC 23 Custom'; c = 'info' }
    @{ t = 'Submit not clicked'; c = 'pass' }
    @{ t = 'Use as is not run'; c = 'warn' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Portal tokens are not in this report. Paste <code>905608-tfs-comment.html</code> onto task 905608.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'fail' '**Fail.** Reusing a favorite that contains model portfolios, then choosing I would like to make edits, shows the allocations on Create model portfolios. Save and Continue stores the current investment with models empty. The default-model dropdown is empty, and Back shows blank allocations.') +
                 (Para 'The favorite preview still lists the saved model allocations. The current investment is the record that loses them.') +
                 (Tbl @('Check','Expected','Actual','Status') @(
                   @('Favorite preview', 'Saved models and percentages are listed', 'JodiModelFav-ReTest shows Conservative, Growth and Income, Moderately-Conservative, and Moderate models at 100%', $pass),
                   @('Model grid before save', 'Favorite allocations are visible', 'On the fresh reuse, after the model page loaded the allocations, Conservative 100%, Growth and Income 100%, Moderately-Conservative 100%, Moderate 100%', $pass),
                   @('Save and Continue', 'Models and percentages stay on the current investment', 'After save, investment models and modelNames are empty arrays', $fail),
                   @('Default model dropdown', 'Saved model names are available', 'Select model as default has only blank options. modelSetNames is empty.', $fail),
                   @('Back to model portfolios', 'Same allocations are still present', 'Allocation inputs are blank and column totals are 0%', $fail),
                   @('Favorite record', 'Saved favorite keeps its models', 'A later apply of JodiModelFav-ReTest still showed the four model allocations', $pass),
                   @('Use favorite as is', 'Review shows the expected models', 'Not walked in this review', $nr)
                 ) '22%,26%,40%,12%')
        }
        @{
          Id = 'cause'
          Title = 'What the network data showed'
          Html = (Para 'Favorite apply copies the model rows onto the new investment. On this reuse, modelNames stays empty. The grid can still show the percentages from modelsFormat.') +
                 (Para 'Save and Continue sends formatedModels as an empty list. After the save, GET of the investment returns models as an empty list and modelNames as an empty list.') +
                 (Para 'The plan default page loads model names through plugGetSingleModelData. That call returns modelSetNames empty, so Select model as default has no model names.') +
                 (Para 'Back then reloads Create model portfolios from the saved investment. The request already carries empty models, and the grid is blank.') +
                 (Tbl @('Field','When the favorite is applied','After Save and Continue') @(
                   @('models', '49 rows with the favorite allocations', 'Empty array'),
                   @('modelNames', 'Empty array', 'Empty array'),
                   @('modelsFormat', 'Percentages present while the grid is populated', 'Null percentages after Back'),
                   @('formatedModels', 'Empty list on save', 'Empty list'),
                   @('modelSetNames', 'Not used on the model grid', 'Empty, so the default dropdown has no names')
                 ) '22%,39%,39%')
        }
        @{
          Id = 'cases'
          Title = 'Test cases'
          Html = (Tbl @('Case','Scenario','Expected','Result') @(
            @('TC-904412-001', 'Open the reported QA investment and reach the model flow', 'Investment opens on QA without a stored token', $pass),
            @('TC-904412-002', 'Favorite preview lists saved model portfolios', 'Model names and percentages from the favorite are visible', $pass),
            @('TC-904412-003', 'Reuse the favorite and choose I would like to make edits', 'Fund lineup and later model screens open for editing', $pass),
            @('TC-904412-004', 'Open Create model portfolios without changing allocations', 'Favorite allocations are populated', $pass),
            @('TC-904412-005', 'Save and Continue with no further model changes', 'Model portfolios and percentages stay on the current investment', $fail),
            @('TC-904412-006', 'On plan default, choose Model portfolio and Single model as default', 'Select model as default lists the saved models', $fail),
            @('TC-904412-007', 'Click Back to Create model portfolios', 'Allocations and 100% totals are retained', $fail),
            @('TC-904412-008', 'Reopen the same investment after the wipe', 'Saved model portfolios are still on the investment', $fail),
            @('TC-904412-009', 'Apply the same favorite again after the reused investment was saved', 'Favorite still shows its model allocations', $pass),
            @('TC-904412-010', 'Change models on the reused investment and confirm the favorite is not overwritten', 'Current investment keeps its own changes; favorite stays unchanged', $fail),
            @('TC-904412-011', 'Use this favorite with no changes and open Review', 'Review displays the expected models', $nr),
            @('TC-904412-012', 'Inspect save and reload network data', 'Save keeps models; reload returns the same allocations', $fail)
          ) '16%,34%,32%,18%') +
          (Para 'TC-904412-008 is Fail from the reported investment, which opened later with models already empty after the favorite path. A separate reopen after Walk B was not repeated.') +
          (Para 'TC-904412-010 is Fail because the unchanged allocations were not retained on the current investment. The favorite itself still showed the original allocations on the next apply.')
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
            'Environment: **QA only** (`retsupport-qax.unqork.io`, `secure-qa.ascensus.com`). Production was not opened.',
            'Command center **23**: Ascensus, Advisor Sold, Fee Based, fiduciary None, plan type 401(k). Models experience Custom.',
            'Favorite used: **JodiModelFav-ReTest**, id 304. It contains the American Century One Choice funds and four model allocations at 100%.',
            'Submit was not clicked. No portal token is stored in this folder.',
            'Unqork designer was not opened. Findings come from the QA screens and the save and reload calls.'
          )) +
          (Tbl @('Field','Walk A','Walk B') @(
            @('Investment', '77e8ec9b-65bb-41a3-b67c-c8fcb124060a', '4bf20751-4022-4884-9511-cf7aee0cfbc4'),
            @('Proposal', '654503', '261210170806'),
            @('Business', 'Swapnil Review Models Test 654503', 'QA 893804 C23 261210170806'),
            @('Submission', '6b1b219304a2a1493d35a08c', '6b1b22d404a2a1493d35a1ab'),
            @('CC', '23', '23')
          ))
        }
        @{
          Id = 'walk-a'
          Title = 'Walk A - Reported investment'
          Html = (Numbered @(
            'Open the QA investment created for this issue. Landing shows Swapnil Review Models Test 654503.',
            'Continue to Build a fund lineup. The seven American Century One Choice funds from the favorite are present.',
            'Save and continue to the model question. Choose Yes, then Save and continue.',
            'Create model portfolios opens with the seven funds. On this already-used investment the allocation inputs were already blank.',
            'Enter three models that each total 100%, set rebalance frequency to Quarterly, and Save and continue.',
            'On plan default, choose Model portfolio, then Single model as default. Select model as default is empty.',
            'Click Back. Create model portfolios shows blank allocation inputs.'
          )) +
          (Fig 'evidence/904412-open-investment.png' 'Walk A: landing for the reported QA investment.' 680) +
          (Fig 'evidence/904412-lineup-current-state.png' 'Walk A: fund lineup already holding the favorite funds.' 680) +
          (Fig 'evidence/904412-model-question.png' 'Walk A: model portfolios question.' 680) +
          (Fig 'evidence/904412-models-before-edit.png' 'Walk A: Create model portfolios on the already-used investment, allocations blank.' 680) +
          (Fig 'evidence/904412-models-ready-to-save.png' 'Walk A: three model columns filled to 100% before Save and continue.' 680) +
          (Fig 'evidence/904412-plan-default-after-save.png' 'Walk A: plan default after Save and continue.' 680) +
          (Fig 'evidence/904412-model-dropdown-empty.png' 'Walk A: Model portfolio and Single model as default. The model list is empty.' 680) +
          (Fig 'evidence/904412-models-after-back.png' 'Walk A: Back returns blank model allocations.' 680)
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B - Fresh reuse of the favorite'
          Html = (Numbered @(
            'Create a fresh CC 23 QA investment and start IST.',
            'Choose Use a saved favorite, select JodiModelFav-ReTest, and Save and continue.',
            'Confirm the favorite preview lists the fund lineup and the model allocations.',
            'Choose I would like to make edits, then Save and continue without changing the lineup.',
            'On the model question, Yes is already selected. Save and continue.',
            'The first paint of Create model portfolios showed no rows. Reloading the same step showed the favorite allocations.',
            'Leave the allocations unchanged and click Save and continue.',
            'On plan default, choose Model portfolio and Single model as default. Select model as default is empty.',
            'Click Back. The allocation inputs are blank and the totals are 0%.'
          )) +
          (Fig 'evidence/904412-favorite-preview.png' 'Walk B: How would you like to use this saved favorite, with the JodiModelFav-ReTest lineup.' 680) +
          (Fig 'evidence/904412-fresh-favorite-models.png' 'Walk B: first paint of Create model portfolios showed No Rows To Show.' 680) +
          (Fig 'evidence/904412-fresh-models-after-reload.png' 'Walk B: after reload, favorite allocations are visible. Conservative 100%, Growth and Income 100%, Moderately-Conservative 100%.' 680) +
          (Fig 'evidence/904412-fresh-plan-default.png' 'Walk B: plan default after Save and continue with no model edits.' 680) +
          (Fig 'evidence/904412-fresh-empty-model-dropdown.png' 'Walk B: Select model as default is empty after the save.' 680) +
          (Fig 'evidence/904412-fresh-models-blank-after-back.png' 'Walk B: Back clears the allocations that were visible before Save and continue.' 680)
        }
        @{
          Id = 'reported'
          Title = 'Reported screenshots'
          Html = (Para 'These are the screens captured while the issue was observed. They match the QA result: empty default-model list, and blank model allocations after returning.') +
          (Fig 'evidence/904412-reported-empty-model-dropdown.png' 'Reported: Select model as default has no model names.' 620) +
          (Fig 'evidence/904412-reported-blank-model-grid.png' 'Reported: Create model portfolios allocations are blank, totals 0%.' 620)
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
          Html = (Callout 'warn' '**O-1.** On the fresh reuse, the first visit to Create model portfolios showed No Rows To Show and placeholder columns COL3 and COL4. After reload, the model columns and favorite percentages were present. The defect under review is the wipe after Save and Continue.') +
                 (Fig 'evidence/904412-fresh-favorite-models.png' 'O-1: first paint showed no model rows.' 640) +
                 (Para '**O-2.** One plan-default model lookup returned HTTP 503, upstream connection termination. The empty dropdown was also reproduced when that lookup returned empty model names after the models had already been cleared.') +
                 (Para '**O-3.** Use this favorite with no changes was not walked to Review. Submit was not clicked.')
        }
        @{
          Id = 'files'
          Title = 'Files'
          Html = (Bullets @(
            'Report: `904412-Favorites-Model-Portfolios-QA-Report.html` and `.docx`.',
            'Paste comment: `905608-tfs-comment.html`.',
            'Test cases: `test-cases.md`.',
            'Evidence screenshots are in `evidence/`.'
          ))
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
