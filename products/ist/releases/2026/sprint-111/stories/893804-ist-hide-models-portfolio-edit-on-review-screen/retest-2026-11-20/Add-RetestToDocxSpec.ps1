<#
  Adds the 2026-11-20 retest, link-creation steps, test steps and LogRocket sessions to docx-spec.json,
  then rebuilds 893804-qa-summary.docx. Run once. Local only.
#>
$ErrorActionPreference = 'Stop'
$d = Split-Path -Parent $PSScriptRoot
$spec = Get-Content "$d\docx-spec.json" -Raw | ConvertFrom-Json
$b = @($spec.blocks)
if ($b | Where-Object { $_.text -like 'Retest 2026-11-20*' }) { throw 'Retest section already in spec.' }
$b[1].text = "QA summary. Environment: QA only. Task 894170. Tester: Swapnil Patil. First test: 2026-11-19. Retest: 2026-11-20, about 9:15 to 9:55 AM EST, before the 11:00 AM EST release. Nothing was submitted and nothing was posted to TFS."
$b[2].text = "Verdict (2026-11-20 retest): Pass. All five scenarios and the CC 23 baseline behave as the story says, including Scenario 5, which was Not run yesterday. No regression since yesterday. Yesterday's observations stand (O-1 to O-6) and none blocks the release."
function blk($o) { [pscustomobject]$o }
$new = @()
$new += blk @{ type = 'h1'; text = 'Retest 2026-11-20 (new links, fresh proposal ids)' }
$new += blk @{ type = 'p'; text = 'Rule under test (Command Center 160, ML, flag skipModelsCustomML = yes): models are not offered for a Startup at any asset size, and for a Takeover under 1,000,000. Then the Model Portfolios block on Review must have no Edit button. When models are offered (Takeover over 1,000,000), Edit stays.' }
$rows = @(
    @('S1', 'Startup / 500,000', 'No (step skipped)', 'Hidden', 'Pass', '16'),
    @('S2', 'Startup / 2,000,000', 'No (step skipped)', 'Hidden', 'Pass', '17'),
    @('S3', 'Takeover / 500,000, plan type 401(k)', 'No (step skipped)', 'Hidden', 'Pass', '18, 19'),
    @('S4', 'Takeover / 2,000,000, answer No', 'Yes (question shown)', 'Shown', 'Pass', '20, 21'),
    @('S5', 'Takeover / 2,000,000, answer Yes, 3 models filled', 'Yes', 'Shown', 'Pass (was Not run on 11-19)', '22, 23'),
    @('B1', 'Takeover / exactly 1,000,000, answer No', 'Yes (question shown)', 'Shown (same as O-4)', 'Pass, text check only', 'none'),
    @('C23', 'CC 23 baseline, Startup / 500,000, answer No', 'Yes (question shown)', 'Shown', 'Pass', '24')
)
$new += blk @{ type = 'table'; header = @('Case', 'Installation / assets', 'Models offered?', 'Edit on Model Portfolios (Review)', 'Result', 'Evidence'); rows = $rows }
$new += blk @{ type = 'h2'; text = 'S1 Startup 500,000: models skipped, no Edit on Model Portfolios' }
$new += blk @{ type = 'image'; path = 'evidence/16-retest-s1-startup-500k-review-models-no-edit.png'; caption = 'S1. Fund Lineup has Edit. Model Portfolios shows Complete and no Edit.' }
$new += blk @{ type = 'h2'; text = 'S2 Startup 2,000,000: still hidden (size does not matter for Startup)' }
$new += blk @{ type = 'image'; path = 'evidence/17-retest-s2-startup-2m-review-models-no-edit.png'; caption = 'S2. Model Portfolios has no Edit. Plan Default and Designated Investment Account(s) keep Edit.' }
$new += blk @{ type = 'h2'; text = 'S3 Takeover 500,000: hidden' }
$new += blk @{ type = 'image'; path = 'evidence/18-retest-s3-takeover-500k-review-top-models-no-edit.png'; caption = 'S3. Top of Review. Model Portfolios has no Edit.' }
$new += blk @{ type = 'image'; path = 'evidence/19-retest-s3-takeover-500k-review-all-sections.png'; caption = 'S3. Lower sections, including Transfer Plan Details. Every other section keeps Edit.' }
$new += blk @{ type = 'h2'; text = 'S4 Takeover 2,000,000, answer No: models offered, Edit shown' }
$new += blk @{ type = 'image'; path = 'evidence/20-retest-s4-takeover-2m-models-question-shown.png'; caption = 'S4. The question "Do you want to include model portfolios in this plan?" is shown.' }
$new += blk @{ type = 'image'; path = 'evidence/21-retest-s4-takeover-2m-no-review-models-edit-shown.png'; caption = 'S4. Models were offered, so Edit stays on Model Portfolios.' }
$new += blk @{ type = 'h2'; text = 'S5 Takeover 2,000,000, answer Yes: closes the gap from 11-19' }
$new += blk @{ type = 'image'; path = 'evidence/22-retest-s5-takeover-2m-yes-create-model-portfolios.png'; caption = 'S5. Create model portfolios screen (grid before values). It was filled with three models of 100 percent each and a quarterly rebalance.' }
$new += blk @{ type = 'image'; path = 'evidence/23-retest-s5-takeover-2m-yes-review-models-edit-shown.png'; caption = 'S5. Review after saving the models. Edit is shown on Model Portfolios.' }
$new += blk @{ type = 'h2'; text = 'C23 baseline: a plan that does not skip models' }
$new += blk @{ type = 'image'; path = 'evidence/24-retest-cc23-baseline-review-models-edit-shown.png'; caption = 'CC 23 baseline. Models question shown, Edit on Model Portfolios shown. The hide rule is limited to the ML skip rows.' }
$new += blk @{ type = 'h1'; text = 'How the retest links were made' }
$new += blk @{ type = 'p'; text = 'The local IST Studio (http://localhost:5088) was NOT used for the retest. It can pick the command center row and Startup or Transfer, but it does not send estimatedAssets, and the asset size is what drives this story. So the links were created with a script that posts the same payload straight to the QA API.' }
$new += blk @{ type = 'bullets'; items = @(
        'Script: retest-2026-11-20\New-RetestLinks.ps1 (in the story folder). Run it in Windows PowerShell. It needs no login.',
        'It calls POST https://internal-api-qa.ascensus.com/onboarding/api/investments, then GET investments/{id} and reads data.portalLink. QA host only.',
        'Fields that matter for CC 160: productName ML, channel Advisor Sold, advisorCompensationModel Fee Based, fiduciaryServiceType 3(21), fiduciaryServiceProvider Merrill Lynch. These match Command Center row 160 (ML -FAS).',
        'Fields that drive the story: installationType (Startup or Transfer; Transfer is what the Unqork flow calls Takeover) and estimatedAssets as a number (500000, 2000000, 1000000).',
        'Takeover needs planType 401(k). Without it Non-Liquid Assets returns 500 No Gateway Result Found (O-1).',
        'CC 23 baseline: productName Ascensus, fiduciaryServiceType None, managedAccountProvider None, planType 401(k).',
        'Every link gets a new 12 digit salesProposalId (yyMMddHHmmss) and a new business name. The API accepts duplicates, so never reuse one.',
        'The portal link carries a session token. It is kept in a temp file, never in this folder, and not in any screenshot.'
    )
}
$new += blk @{ type = 'h1'; text = 'How to test one link (about 3 minutes each)' }
$new += blk @{ type = 'bullets'; items = @(
        'Open the portal link in a browser. It redirects to retsupport-qax.unqork.io. Click "Let''s do it".',
        'Fund Lineup: add three funds (VFIAX, VTSAX, VBTLX). The screen requires at least 3. Type the ticker in the Ticker box and pick the row. Save and continue.',
        'Models: on skip rows (Startup, or Takeover under 1,000,000) the Models question must NOT appear. Over 1,000,000 on a Takeover it must appear: answer No, or answer Yes and fill three models that each total 100 percent plus a rebalance frequency.',
        'Plan Default: choose Select individual fund and pick VBTLX. Plan Election: pick VBTLX for Forfeiture and AFCA. Save Favorite: choose No.',
        'Takeover only: Non-Liquid Assets choose "None of these". Investment transfer method choose Liquidate & re-enroll. That goes straight to Review.',
        'On Review check one thing: does the Model Portfolios card have an Edit button? Hidden for the skip cases, shown otherwise. Fund Lineup, Plan Default and Designated Investment Account(s) should keep Edit.',
        'Take the screenshot at the top of Review and one scrolled down. Do not click Submit.'
    )
}
$new += blk @{ type = 'h1'; text = 'Points to watch' }
$new += blk @{ type = 'bullets'; items = @(
        'The exact 1,000,000 boundary shows models (O-4). The story does not say. It is in the questions for Erik.',
        'A re-opened link starts from the landing page again. For a clean first-open check, create a new link.',
        'Nothing was submitted. The test plans are QA only and are not real plans.'
    )
}
$new += blk @{ type = 'h1'; text = 'LogRocket sessions' }
$new += blk @{ type = 'p'; text = 'Project smallbusinessonboarding-qa. Base link: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/<session id>/0' }
$lr = @(
    @('2026-11-20 (retest)', '9:19 AM, 32 min', 'Swapnil Retest 893804 S2 261120091651 (+13 more users). One session covers S1 to S5, B1 and C23.', '6-01a1f953-4988-7373-b29f-364b7f6cb4fe'),
    @('2026-11-19', '12:23 PM', 'Investments Advisor', '6-01a1f4d5-ab74-7fe6-b07e-05a9f078ea66'),
    @('2026-11-19', '1:18 PM', 'Investments Advisor', '6-01a1f508-57ef-78f3-a562-684f9d075702'),
    @('2026-11-19', '1:58 PM', 'Investments Advisor', '6-01a1f52c-acab-73e5-8c19-1b1f62a3a34f'),
    @('2026-11-19', '2:57 PM', 'Swapnil Review Models 261119135846', '6-01a1f562-7e9d-7a3b-8018-bdbf72d6f930'),
    @('2026-11-19', '5:46 PM', 'Swapnil Review Models 261119135846', '6-01a1f5fd-aee3-74a6-aa75-28f2293d57f8')
)
$new += blk @{ type = 'table'; header = @('Day', 'Time (EST)', 'Named in LogRocket as', 'Session id'); rows = $lr }
$new += blk @{ type = 'p'; text = 'Today''s session is certain (named after our business names and timed with the walks). Yesterday''s five were matched by name and by the time of the evidence screenshots (12:32 to 15:32). They were not opened to confirm.' }
$out = @($b[0], $b[1], $b[2]) + $new + @($b[3..($b.Count - 1)])
$spec.blocks = $out
$spec | ConvertTo-Json -Depth 8 | Set-Content "$d\docx-spec.json" -Encoding UTF8
& C:\Development\workspace\qa-hub\products\ist\scripts\New-QaSummaryDocx.ps1 -SpecPath "$d\docx-spec.json" -OutPath "$d\893804-qa-summary.docx"
"docx bytes: " + (Get-Item "$d\893804-qa-summary.docx").Length
