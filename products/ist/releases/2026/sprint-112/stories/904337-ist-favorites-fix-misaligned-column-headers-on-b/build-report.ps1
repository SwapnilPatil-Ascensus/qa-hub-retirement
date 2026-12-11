$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '904337-Fund-Lineup-Column-Headers-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$pass = @{ t = 'Pass'; s = 'pass' }
$nr = @{ t = 'Not run'; s = 'nr' }
$obs = @{ t = 'Observation'; s = 'warn' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$inv = 'bed14572-0187-4804-986b-69f189ec7043'
$proposal = '261210105221'
$biz = 'QA 904337 C23 261210105221'

$header = (H3 'What I need to do') +
  (Bullets @(
    '**Verdict: Pass, ready for ROLL TO PRO.** On Build a Fund Lineup, long fund names and categories wrap, and each column header stays aligned with the values under it.',
    'QA walk used the fund lineup template. 40 funds loaded, including ZGFAX and ZGFIX.',
    '**How we tested** has Walk A (upload and wrap), Walk B (pages, scroll, page size), and Walk C (sort, delete, add, resize, Back).',
    'One observation is outside this story: at 768 px wide, the fund count overlaps **Upload new file**. Column alignment still holds. At 980 px and 1100 px the toolbar is clear.',
    'Paste `904404-tfs-comment.html` onto QA task 904404. Nothing was posted to TFS. Submit was not clicked.'
  )) +
  (H3 'Work items') +
  (Tbl @('Item','State','Owner','Link') @(
    @('Story 904337 - Fix misaligned column headers', 'Committed', 'Nish Arya', (L '904337' "$tfs/904337")),
    @('904402 Development', 'Done', 'Nish Arya', (L '904402' "$tfs/904402")),
    @('904403 Promote to QA', 'Done', 'Aashay Bhargava', (L '904403' "$tfs/904403")),
    @('904404 QA Testing', 'In Progress - ready to close after PRO', 'Swapnil Patil', (L '904404' "$tfs/904404")),
    @('904951 Add to Production Move', 'To Do', '', (L '904951' "$tfs/904951"))
  )) +
  (H3 'Investment used (no token)') +
  (Tbl @('Date','CC','Proposal','Investment','Business') @(
    @('2026-12-10', '23 Custom', $proposal, $inv, $biz)
  )) +
  (Para 'Payload: `payloads/cc23-904337.json`. Fund file: `evidence/Fund-lineup-template-swapnil.xlsx`.') +
  (H3 'Acceptance') +
  (Tbl @('Criterion','QA result') @(
    @('Each column header aligns with its fund values, including when header text wraps.', $pass),
    @('Verify in QA before promotion. Dev was reported fixed by Nish on 2026-12-09.', $pass),
    @('Screenshot of the corrected table is attached in evidence.', $pass)
  ) '72%,28%') +
  (Fig 'evidence/904337-A5-zgfax-wrap-alignment.png' 'QA: ZGFAX and ZGFIX names wrap. Headers stay over their columns.' 700) +
  (Fig 'evidence/904337-B5-page2-headers-aligned.png' 'QA page 2: Vanguard names wrap. Ticker, fund name, category, rating, min invest, and share class stay under their headers.' 700)

$model = @{
  Title = '904337 - Fix misaligned column headers on Build a Fund Lineup'
  Subtitle = 'IST · Sprint 112 · QA task 904404 · 2026-12-10 · QA only · Ready for ROLL TO PRO'
  DocxHeader = '904337 Fund lineup column headers'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Pass'; c = 'pass' }
    @{ t = 'Ready for ROLL TO PRO'; c = 'info' }
    @{ t = 'CC 23 Custom'; c = 'info' }
    @{ t = '40 funds'; c = 'info' }
    @{ t = 'Submit not clicked'; c = 'pass' }
    @{ t = '768px toolbar observation'; c = 'warn' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Portal tokens are not in this report. Paste <code>904404-tfs-comment.html</code> onto task 904404.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Pass.** Long names and categories wrap inside their columns. Header left edge and width match the cells under them (measured difference 0 px) on page 1, page 2, page size 25, page size 50, after sort, after delete, after add, after horizontal scroll, and at 768 px width.') +
                 (Para 'The production issue was that long text did not wrap, so cell content shifted right while the headers stayed put. On QA after the CSS fix, wrapped text stays in its column.') +
                 (Tbl @('Check','Expected','Actual','Status') @(
                   @('ZGFAX / ZGFIX long names', 'Name wraps inside FUND NAME', 'American Beacon Ninety One Gl Franc Y / R5 wrap to three lines', $pass),
                   @('Category wrap', 'Category wraps inside MSTAR CATEGORY', 'Global Large-Stock Growth and Global Moderately Aggressive Allocation wrap', $pass),
                   @('Wrapped headers', 'Header stays over its values', 'MSTAR RATING, MIN. INVEST., and SHARE CLASS wrap to two lines; values sit under them', $pass),
                   @('Header / cell alignment', 'Same left edge and width', '15 columns, difference 0 px on every measured row', $pass),
                   @('Page 2 Vanguard names', 'Same wrap and alignment as the story picture', 'VTIAX through VTTVX wrap; columns stay aligned', $pass),
                   @('Restriction text', 'Long restriction text stays in FUND NAME', 'XSAF3 and similar rows wrap the restriction inside the name column', $pass),
                   @('Horizontal scroll', 'Headers move with values', 'Right-side columns YTD, 1-YR, 5-YR, 10-YR, 12B-1 CURRENT stay aligned', $pass),
                   @('Sort, delete, add', 'Alignment holds after grid changes', 'Sort by FUND NAME, delete WTRIX (39 funds), add WTRIX back (40 funds)', $pass),
                   @('Narrow width 768', 'Columns still align', 'Alignment difference 0 px. Toolbar overlap is recorded as observation.', $pass),
                   @('Toolbar at 768 px', 'Not part of this story', '39 funds added overlaps Upload new file', $obs)
                 ) '24%,24%,40%,12%')
        }
        @{
          Id = 'funds'
          Title = 'Funds loaded from the template'
          Html = (Para 'Upload of Fund lineup template.xlsx reported **40 funds added**. Tickers:') +
                 (Para 'ZGFAX, ZGFIX, XSAF3, XSAF2, XSAF1, XCEM, XGRF1, WWIAX, WTRIX, 00210Y226, VTIAX, VBIAX, VBTLX, VSIAX, VSGAX, VTMGX, VTAPX, VTINX, VTWNX, VTTVX, VTHRX, VTTHX, VFORX, VTIVX, VFIFX, VFFVX, VTTSX, VLXVX, VSVNX, VEMAX, VMFXX, VIGAX, VVIAX, VSMAX, VEXAX, VFIAX, VTSAX, VTABX, 41023L878, 67074T437.') +
                 (Para 'Story pictures from the earlier check show ZGFAX / ZGFIX wrapping and a 29-fund lineup. Production links in the story were not opened.')
        }
        @{
          Id = 'cases'
          Title = 'Test cases'
          Html = (Tbl @('Case','Scenario','Expected','Result') @(
            @('TC-904337-001', 'Open Build a fund lineup on CC 23 Custom', 'Page loads with Upload a file', $pass),
            @('TC-904337-002', 'Upload Fund lineup template.xlsx', 'Funds load into the grid', $pass),
            @('TC-904337-003', 'Long fund name ZGFAX / ZGFIX', 'Name wraps; stays under FUND NAME', $pass),
            @('TC-904337-004', 'Long category text', 'Category wraps; stays under MSTAR CATEGORY', $pass),
            @('TC-904337-005', 'Wrapped header labels', 'Header stays aligned with values', $pass),
            @('TC-904337-006', 'Measure header vs cell left and width', 'Difference within 1.5 px', $pass),
            @('TC-904337-007', 'Page 2 of the lineup', 'Wrap and alignment hold', $pass),
            @('TC-904337-008', 'Funds per page 25 and 50', 'All visible rows stay aligned', $pass),
            @('TC-904337-009', 'Scroll the grid to the right', 'Later columns stay under their headers', $pass),
            @('TC-904337-010', 'Sort by FUND NAME', 'Alignment holds after sort', $pass),
            @('TC-904337-011', 'Delete WTRIX', 'Count drops to 39; alignment holds', $pass),
            @('TC-904337-012', 'Add WTRIX back by ticker search', 'Count returns to 40; alignment holds', $pass),
            @('TC-904337-013', 'Resize to 768 px', 'Columns still align', $pass),
            @('TC-904337-014', 'Back before save, then return', 'Unsaved lineup returns empty; re-upload still wraps', $pass),
            @('TC-904337-015', 'Save and continue with WWIAX minimum', 'Minimum-investment dialog appears; return keeps 40 funds aligned', $pass),
            @('TC-904337-016', 'Toolbar at 768 / 980 / 1100', 'Record overlap if present', $obs)
          ) '16%,32%,32%,20%')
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
            'Environment: **QA only** (`retsupport-qax.unqork.io`, Partner path via IST Studio).',
            'Command center **23**: Ascensus, Advisor Sold, Fee Based, fiduciary None, plan type 401(k), managed account None. Fund list Ascensus Fee Based. Experiences Custom.',
            ("Investment " + $inv + ", proposal " + $proposal + ", business " + $biz + "."),
            'Path: landing -> Lets do it -> Start with a blank fund list -> Save and continue -> Build a fund lineup.',
            'Submit was not clicked. No portal token is stored in this folder.',
            'Production investment links in the story were not opened.'
          )) +
          (Tbl @('Field','Value') @(
            @('Investment', $inv),
            @('Proposal', $proposal),
            @('Business', $biz),
            @('CC', '23'),
            @('Fund file', 'evidence/Fund-lineup-template-swapnil.xlsx')
          ))
        }
        @{
          Id = 'walk-a'
          Title = 'Walk A - Upload and wrapping'
          Html = (Numbered @(
            'Open Build a fund lineup. Confirm the empty grid and **Upload a file**.',
            'Open the upload dialog and attach Fund lineup template.xlsx.',
            'Upload. Confirm **40 funds added**.',
            'Check ZGFAX and ZGFIX. Long names and Global Large-Stock Growth wrap inside their columns.',
            'Measure each header against the cell under it. Left edge and width matched on all 15 columns.'
          )) +
          (Fig 'evidence/904337-A1-empty-build-fund-lineup.png' 'Walk A: empty Build a fund lineup before upload.' 680) +
          (Fig 'evidence/904337-A2-upload-dialog.png' 'Walk A: Upload fund lineup file dialog.' 680) +
          (Fig 'evidence/904337-A3b-one-file-ready.png' 'Walk A: one template file ready to upload.' 680) +
          (Fig 'evidence/904337-A5-zgfax-wrap-alignment.png' 'Walk A: ZGFAX and ZGFIX wrap. Headers line up with ticker, name, category, rating, minimum investment, and share class.' 700) +
          (Fig 'evidence/00-story-wrap-fund-name-zgfax.png' 'Story picture: same ZGFAX / ZGFIX wrap, kept as the reported example.' 620) +
          (Fig 'evidence/904337-B6-page-size-25.png' 'Walk A: XSAF3 restriction text wraps inside FUND NAME. Ticker stays under TICKER.' 700) +
          (Fig 'evidence/00b-story-upload-29-funds-lineup.png' 'Story picture: earlier upload view with wrapped Vanguard names.' 700)
        }
        @{
          Id = 'walk-b'
          Title = 'Walk B - Pages, page size, and horizontal scroll'
          Html = (Numbered @(
            'Set funds per page to 10. Page 1 of 4. Alignment difference stayed 0 px.',
            'Go to page 2. Vanguard names wrap (VTIAX Vanguard Total Intl Stock Index Adm, and the target-date names). Headers stay over the values.',
            'Set funds per page to 25 (25 rows, page 1 of 2), then 50 (all 40 rows). Alignment difference stayed 0 px.',
            'Scroll the grid right, then to the far right. YTD, 1-YR, 5-YR, and 12B-1 CURRENT stay under their headers. Frozen TICKER and FUND NAME stay in place.'
          )) +
          (Fig 'evidence/904337-B3-page1-bottom-pagination.png' 'Walk B: page 1 bottom. WWIAX name and Moderately Conservative Allocation wrap. Pagination shows page 1 of 4.' 700) +
          (Fig 'evidence/904337-B5-page2-headers-aligned.png' 'Walk B: page 2 with headers. Wrapped names stay under FUND NAME.' 700) +
          (Fig 'evidence/904337-B4-page2-vanguard-wrap.png' 'Walk B: page 2 lower rows, including target-date names.' 700) +
          (Fig 'evidence/904337-B6-page-size-25.png' 'Walk B: 25 funds per page. Alignment holds.' 700) +
          (Fig 'evidence/904337-B1-horizontal-scroll-right-columns.png' 'Walk B: scrolled right. Expense ratio and returns stay under their headers.' 700) +
          (Fig 'evidence/904337-B2-horizontal-scroll-far-right.png' 'Walk B: far right. 12B-1 CURRENT stays over 0%.' 700)
        }
        @{
          Id = 'walk-c'
          Title = 'Walk C - Sort, delete, add, resize, Back'
          Html = (Numbered @(
            'Sort by FUND NAME ascending. Alignment difference stayed 0 px. Global Moderately Aggressive Allocation wraps under MSTAR CATEGORY.',
            'Delete WTRIX. Count becomes 39 funds added. Alignment holds.',
            'Search ticker WTRIX and add it back. Count returns to 40. Alignment holds.',
            'Narrow the window to 768 px. Columns still align. At this width the fund count overlaps Upload new file. At 980 px and 1100 px the toolbar does not overlap.',
            'Back to the setup page before Save and continue. Return with Start with a blank fund list. The unsaved lineup shows 0 funds.',
            'Upload the same template again. 40 funds load. Wrap and alignment still hold.',
            'Save and continue. WWIAX minimum investment opens the action dialog. Return to change the fund lineup. 40 funds remain aligned.',
            'Stop on Build a fund lineup. Submit was not clicked.'
          )) +
          (Fig 'evidence/904337-C1-sorted-by-fund-name.png' 'Walk C: sorted by fund name. Long category wraps and stays in its column.' 700) +
          (Fig 'evidence/904337-C2-after-delete-wtrix-39.png' 'Walk C: after deleting WTRIX, 39 funds, columns still aligned.' 700) +
          (Fig 'evidence/904337-C7-search-wtrix.png' 'Walk C: ticker search finds WTRIX.' 700) +
          (Fig 'evidence/904337-C8-wtrix-readded-aligned.png' 'Walk C: WTRIX added back. 40 funds. Name wraps under FUND NAME.' 700) +
          (Fig 'evidence/904337-C3-narrow-768-alignment.png' 'Walk C: 768 px wide. Names and categories still wrap under their headers.' 680) +
          (Fig 'evidence/904337-C5-toolbar-768-overlap.png' 'Walk C observation: at 768 px, 39 funds added overlaps Upload new file.' 680) +
          (Fig 'evidence/904337-C6-toolbar-980.png' 'Walk C: at 980 px the fund count and Upload new file stay separate. Columns align.' 700) +
          (Fig 'evidence/904337-C4-toolbar-1100.png' 'Walk C: at 1100 px the toolbar is clear and headers align.' 700) +
          (Fig 'evidence/904337-C9-back-to-lineup-setup.png' 'Walk C: Back returns to blank list vs saved favorite.' 640) +
          (Fig 'evidence/904337-C10-return-after-back-0-funds.png' 'Walk C: after Back before save, the lineup shows 0 funds.' 640) +
          (Fig 'evidence/904337-C11-reupload-after-back.png' 'Walk C: re-upload restores 40 funds with wrapping and alignment.' 700) +
          (Fig 'evidence/904337-C12-min-invest-dialog.png' 'Walk C: Save and continue stops on the minimum-investment message because WWIAX requires $1000.00.' 700) +
          (Fig 'evidence/904337-C13-final-40-funds-aligned.png' 'Walk C: after returning from that dialog, 40 funds remain aligned.' 700)
        }
      )
    }
    @{
      Id = 'rollpro'
      Title = 'ROLL TO PRO'
      Sections = @(
        @{
          Id = 'pro-guard'
          Title = 'Before you start (PRO - Swapnil only)'
          Html = (Callout 'warn' '**ROLL TO PRO - manual checkout.** Agent never opens PRO hosts. One IST tab. Do not paste a portal token into a file.') +
                 (Bullets @(
                   'QA result for this story is Pass.',
                   'Use a Custom fund-list plan so Build a fund lineup is the editable grid.',
                   'Stop before Submit on Review unless the release checkout requires a completed plan.',
                   'Upload the same fund lineup template, or add ZGFAX / ZGFIX and a few Vanguard funds with long names.'
                 ))
        }
        @{
          Id = 'pro-create'
          Title = 'Create the PRO investment (match command center 23)'
          Html = (Para 'Goal: a plan with **Custom** fund list so Build a fund lineup can be edited.') +
                 (Tbl @('Field','Select / enter') @(
                   @('Name (business)', 'PRO 904337 C23 <unique proposal>'),
                   @('Proposal ID', 'Unique - never reuse'),
                   @('Product', '**Ascensus**'),
                   @('Plan Type', '**401(k)**'),
                   @('Installation Type', '**Startup**'),
                   @('Channel', '**Advisor Sold**'),
                   @('Fiduciary Service Type', '**None**'),
                   @('Managed Account', '**None**'),
                   @('Compensation Type', '**Fee Based**'),
                   @('Fund List (if shown)', 'Ascensus Fee Based')
                 ) '32%,68%') +
                 (Para 'After create, open the IST advisor link. Confirm fund list experience is Custom.')
        }
        @{
          Id = 'pro-matrix'
          Title = 'Expected behaviour'
          Html = (Tbl @('Case','What you do','Expected','QA','PRO') @(
            @('1 - Long names', 'Upload the template or add ZGFAX and ZGFIX', 'Names wrap inside FUND NAME. Header stays over the values.', $pass, $nr),
            @('2 - Wrapped headers', 'Look at MSTAR RATING, MIN. INVEST., SHARE CLASS', 'Header text may wrap. Values stay under that header.', $pass, $nr),
            @('3 - Long category', 'Check Global Large-Stock Growth and similar', 'Category wraps inside MSTAR CATEGORY.', $pass, $nr),
            @('4 - Page and scroll', 'Change page, page size, and scroll right', 'Headers stay aligned with the columns.', $pass, $nr),
            @('5 - Grid change', 'Sort, delete one fund, add it back', 'Alignment still holds.', $pass, $nr)
          ) '16%,26%,32%,13%,13%')
        }
        @{
          Id = 'pro-steps'
          Title = 'Exact PRO steps'
          Html = (Numbered @(
            'Open the PRO IST link -> Landing -> **Let''s do it**.',
            'Choose **Start with a blank fund list** -> **Save and continue**.',
            'On **Build a fund lineup**, upload Fund lineup template.xlsx, or add ZGFAX, ZGFIX, VTIAX, and VTINX.',
            'Confirm long fund names wrap onto more than one line inside the FUND NAME column.',
            'Confirm each value sits under its header: ticker under TICKER, name under FUND NAME, category under MSTAR CATEGORY, rating under MSTAR RATING, minimum under MIN. INVEST., share class under SHARE CLASS.',
            'Scroll right and confirm YTD, 1-YR, 5-YR, and 12B-1 CURRENT stay over their values.',
            'If the grid has more than 10 funds, open page 2 and check the same alignment.',
            'Optional: sort by FUND NAME, delete one fund, add it back. Columns should stay aligned.',
            'Capture a screenshot of the corrected table.',
            'Do not click Submit on Review unless the release requires it.',
            '**Pass if:** wrapped text stays in its column and headers line up with the values.',
            '**Fail if:** a long name stays on one line and pushes later values away from their headers.'
          ))
        }
        @{
          Id = 'pro-checklist'
          Title = 'PRO sign-off checklist'
          Html = (RollToProChecklist '904337' @(
            @{ Id = 'case1'; Label = 'Long fund names wrap inside FUND NAME' }
            @{ Id = 'case2'; Label = 'Wrapped headers stay aligned with values' }
            @{ Id = 'case3'; Label = 'Long categories wrap inside MSTAR CATEGORY' }
            @{ Id = 'case4'; Label = 'Page change and horizontal scroll keep alignment' }
            @{ Id = 'case5'; Label = 'Sort, delete, and add keep alignment' }
            @{ Id = 'shot'; Label = 'Screenshot of the corrected table captured' }
            @{ Id = 'nosubmit'; Label = 'Submit not clicked unless release requires Complete' }
            @{ Id = 'close'; Label = 'Ready to close QA task 904404 after PRO check' }
          ))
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
          Html = (Callout 'warn' '**O-1.** At 768 px width, **39 funds added** overlaps **Upload new file**. Column alignment still holds. At 980 px and 1100 px the labels stay separate. This is outside the header-alignment acceptance criteria.') +
                 (Fig 'evidence/904337-C5-toolbar-768-overlap.png' 'O-1: toolbar overlap at 768 px.' 640) +
                 (Para '**O-2.** Back from Build a fund lineup before Save and continue returns an empty lineup (0 funds). After uploading the template again, wrapping and alignment still hold. Saved continue is blocked by the WWIAX minimum-investment dialog; returning from that dialog keeps the 40 funds.') +
                 (Para 'The first upload attached the file twice because both the change event and the drop event were applied. Removing the extra copy left one file, and Upload succeeded. A later upload used the change event only and attached one file.')
        }
        @{
          Id = 'files'
          Title = 'Files'
          Html = (Bullets @(
            'Report: `904337-Fund-Lineup-Column-Headers-QA-Report.html` and `.docx`.',
            'Paste comment: `904404-tfs-comment.html`.',
            'Evidence screenshots are in `evidence/`.'
          ))
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
