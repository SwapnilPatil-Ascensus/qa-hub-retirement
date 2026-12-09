$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = '902002-Favorites-Second-Runthrough-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'
$qa = 'https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage'
$studio = 'http://localhost:5088'
$dash = 'https://secure-qa.ascensus.com/onboarding/partner'
$dashPro = 'https://secure.ascensus.com/onboarding/partner'

$pass = @{ t = 'Pass'; s = 'pass' }
$nr = @{ t = 'Not run'; s = 'nr' }
$obs = @{ t = 'Observation'; s = 'warn' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }

$id902307 = '5ece3e3b-dcc8-4c05-bbc4-5e9e428e3d0b'
$id902595 = 'e6e1576e-65fd-4106-a9bf-13b7dbbc71f3'

$header = (H3 'What I need to do') +
  (Bullets @(
    '**Verdict: In Production (closed).** QA Pass on 902307 + 902595. Rolled to PRO 2026-12-09 (Aashay release list). Submit was not clicked in QA.',
    'Full walk evidence is in **How we tested** (Walk A edit-skip, Walk B no-changes, Walk C exception fund).',
    '**ROLL TO PRO** tab stays for reference / checklist. Paste TFS comments if not already posted.',
    'Target-date `*Invalid Option*` (Year Increment) stays out of scope — not a 902002 failure.'
  )) +
  (H3 'Local files') +
  (Para 'Screenshots, HTML, Word, and paste comments stay in this story folder. Portal tokens are not stored.') +
  (Tbl @('File','Open') @(
    @('Word report', (L '902002-Favorites-Second-Runthrough-QA-Report.docx' '902002-Favorites-Second-Runthrough-QA-Report.docx')),
    @('902307 paste comment', (L '902307-tfs-comment.html' '902307-tfs-comment.html')),
    @('902595 paste comment', (L '902595-tfs-comment.html' '902595-tfs-comment.html')),
    @('Teams draft for Jodi', (L 'TEAMS-JODI-902002.md' 'TEAMS-JODI-902002.md')),
    @('902307 — second open landing', (L '01-second-open-landing-only.png' 'evidence/01-second-open-landing-only.png')),
    @('902307 — skip to fund lineup', (L '01b-second-open-skips-to-fund-lineup.png' 'evidence/01b-second-open-skips-to-fund-lineup.png')),
    @('902307 — target date OK', (L '02-target-date-series-ok.png' 'evidence/02-target-date-series-ok.png')),
    @('902307 — target date Invalid Option (not story)', (L '03-target-date-invalid-option-year-increment.png' 'evidence/03-target-date-invalid-option-year-increment.png')),
    @('902307 — Review (no Submit)', (L '04-review-stop-before-submit.png' 'evidence/04-review-stop-before-submit.png')),
    @('902595 — Review after no-changes', (L '902595-A1-review-after-no-changes.png' 'evidence/902595-A1-review-after-no-changes.png')),
    @('902595 — reopen still offers favorites', (L '902595-A2-reopen-favorite-choice-still-shown.png' 'evidence/902595-A2-reopen-favorite-choice-still-shown.png')),
    @('902595 — after exception, skip to lineup', (L '902595-C1-after-exception-skips-favorite-to-fund-lineup.png' 'evidence/902595-C1-after-exception-skips-favorite-to-fund-lineup.png')),
    @('902595 — exception fund XXXXX page 2', (L '902595-C2-page2-exception-fund-XXXXX.png' 'evidence/902595-C2-page2-exception-fund-XXXXX.png'))
  )) +
  (H3 'Related work') +
  (Tbl @('Item','State','Link') @(
    @('Story 902002', 'Committed', (L '902002' "$tfs/902002")),
    @('902004 Development (Erik skip rules)', 'Done', (L '902004' "$tfs/902004")),
    @('902007 Promotion to Dev2 and QA', 'Done', (L '902007' "$tfs/902007")),
    @('902307 QA Review — edit path skip', 'In Progress → ready to close', (L '902307' "$tfs/902307")),
    @('902594 Dev — non-elig favorites', 'Done', (L '902594' "$tfs/902594")),
    @('902596 Promote — non-elig', 'Done', (L '902596' "$tfs/902596")),
    @('902595 QA — Favorites with Non elig funds', 'In Progress → ready to close', (L '902595' "$tfs/902595")),
    @('888056 Favorites exception funds (prior)', 'Done', (L '888056' "$tfs/888056")),
    @('IST Studio', 'Local', (L $studio $studio)),
    @('Partner Dashboard QA', 'QA', (L 'Partner Dashboard' $dash))
  )) +
  (H3 'Investments used (no token)') +
  (Tbl @('Walk','Date','CC','Proposal','Investment','Business','QA address') @(
    @('902307 edit-path skip','2026-12-07','23','261207141103',$id902307,'QA 902002 C23 261207141103', (L 'Open in QA' "$qa`?investmentId=$id902307&userRole=Advisor")),
    @('902595 no-changes + exception','2026-12-08','23','261208145056',$id902595,'QA 902595 C23 261208145056', (L 'Open in QA' "$qa`?investmentId=$id902595&userRole=Advisor"))
  )) +
  (Para 'Payloads: `payloads/cc23-retest.json` (902307), `payloads/cc23-902595-nonelig.json` (902595). Create fresh CC 23 links from IST Studio when re-validating.') +
  (H3 'Acceptance / behaviour matrix') +
  (Tbl @('Trigger on first save path','Reopen: favorite vs blank?','Proven by') @(
    @('Favorite → **I''d like to make edits** → past fund lineup', '**Skipped** (not offered)', '902307 · TC-902002-001'),
    @('Favorite → **Use this favorite with no changes** → continue, no Submit', '**Still offered**', '902595 · TC-902002-004 / TC-902595-A'),
    @('Same as no-changes, then **exception / non-eligible fund** added', '**Skipped** (not allowed)', '902595 · TC-902595-C'),
    @('First open of a new investment that allows favorites', '**Offered**', '902307 · TC-902002-003; 902595 first open')
  ) '34%,28%,38%') +
  (H3 'What we tested (combined)') +
  (Tbl @('What we tested','Result','Observation') @(
    @('First open: favorite path then fund lineup edits (902307)', $pass, 'Favorite application available before edits.'),
    @('Second open after edits: landing → Let''s do it → skip favorites', $pass, 'Route istfundlineupopenarc; 10 funds kept.'),
    @('Third open: same skip again (902307)', $pass, 'Confirmed after Review stop.'),
    @('Continue through target date / FFR to Review (902307)', $pass, 'Submit not clicked.'),
    @('Use favorite with no changes → Review, no Submit (902595)', $pass, 'AC4 control; was Not run on 12/07.'),
    @('Reopen after no-changes: favorites still offered (902595 A/B)', $pass, 'Blank list + Use saved favorite + invt12.'),
    @('Add non-eligible fund → reopen skips favorites (902595 C)', $pass, 'XXXXX on page 2; 11 funds; prior lineup kept.'),
    @('Target date Year Increment 3→5 shows *Invalid Option*', $obs, 'Not part of 902002. Separate finding D-1.'),
    @('Fund already deleted after Back from target date', $nr, 'Reported earlier; not reproduced on 902307 pass.')
  ) '42%,12%,46%') +
  (Fig 'evidence/01b-second-open-skips-to-fund-lineup.png' '902307: after edits, reopen skips favorite screens → fund lineup (10 funds).' 700) +
  (Fig 'evidence/902595-A2-reopen-favorite-choice-still-shown.png' '902595: after no-changes, reopen still shows blank vs Use a saved favorite.' 640) +
  (Fig 'evidence/902595-C1-after-exception-skips-favorite-to-fund-lineup.png' '902595: after exception fund, reopen skips favorites → Build a fund lineup (11 funds).' 700)

$model = @{
  Title = '902002 — Favorites second runthrough + non-elig'
  Subtitle = 'IST · Sprint 112 · Tasks 902307 + 902595 · Closed 2026-12-09 · In Production · QA evidence retained'
  DocxHeader = '902002 Favorites skip + non-elig'
  DocxHeaderRight = 'In Production (was QA)'
  Badges = @(
    @{ t = 'In Production'; c = 'obs' }
    @{ t = 'Closed 2026-12-09'; c = 'pass' }
    @{ t = 'CC 23 Custom'; c = 'info' }
    @{ t = '902307 + 902595 Pass'; c = 'pass' }
    @{ t = 'How we tested complete'; c = 'pass' }
    @{ t = 'Target date out of scope'; c = 'warn' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Portal tokens are not in this report. Paste <code>902307-tfs-comment.html</code> and <code>902595-tfs-comment.html</code> onto their tasks.</p>'
  Tabs = @(
    @{
      Id = 'result'
      Title = 'Result'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Closed — In Production (2026-12-09).** QA Pass on all story cases. Favourites second-runthrough: (1) after **edits**, reopen skips Use Saved Favorite / blank list and keeps the lineup; (2) after **Use with no changes**, reopen still offers favorites; (3) after an **exception / non-eligible fund**, reopen skips favorites again. Target-date `*Invalid Option*` remains out of scope.') +
                 (Para 'TFS Acceptance Criteria fields on the PBI are empty. Expected behaviour = story description + Erik rules on 902004 + Paul/Jodi cases on 902595.') +
                 (Tbl @('Area','12/07','12/08','12/09 close') @(
                   @('902307 edit-path skip', 'Pass', 'Pass', 'In Production'),
                   @('TC-902002-004 no-changes', 'Not run', '**Pass**', 'In Production'),
                   @('Exception / non-elig reopen', '—', '**Pass**', 'In Production'),
                   @('Target-date Invalid Option', 'Obs D-1', 'Out of scope', 'Out of scope'),
                   @('Overall story', 'Pass w/ obs', '**Pass**', '**Closed / In PRO**')
                 ) '22%,18%,28%,32%')
        }
        @{
          Id = 'glance'
          Title = 'Verdict at a glance'
          Html = (Tbl @('Walk / area','Skip favorites?','Lineup kept?','Submit?','Overall') @(
                    @('902307 — edits then reopen', 'Yes (skip)', 'Yes (10 funds)', 'Not clicked', $pass),
                    @('902595 — no-changes then reopen', 'No (still offered)', 'N/A (choice screen)', 'Not clicked', $pass),
                    @('902595 — exception then reopen', 'Yes (skip)', 'Yes (11 funds + XXXXX)', 'Not clicked', $pass),
                    @('Target date Year Increment (non-story)', 'N/A', 'N/A', 'N/A', $obs)
                 ) '28%,20%,22%,14%,16%')
        }
        @{
          Id = 'cases'
          Title = 'Cases'
          Html = (Tbl @('Id','Title','Result') @(
                    @('TC-902002-001','Second open after edits skips Use Saved Favorite', $pass),
                    @('TC-902002-002','Fund lineup edits preserved (10 funds)', $pass),
                    @('TC-902002-003','First open still offers favorite path', $pass),
                    @('TC-902002-004','Use favorite with no changes → reopen still offers favorites', $pass),
                    @('TC-902002-005','Review reached; Submit not clicked', $pass),
                    @('TC-902595-A','No-changes reopen still shows blank vs favorite', $pass),
                    @('TC-902595-B','Same investment before exception still allows favorites', $pass),
                    @('TC-902595-C','After exception fund, reopen skips favorite selection', $pass),
                    @('TC-902595-D','Edit-path skip regression (902307)', $pass)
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
          Title = 'Setup (both walks)'
          Html = (Bullets @(
                    'Environment: **QA only** (`retsupport-qax`, `internal-api-qa`, `secure-qa`). Never PRO.',
                    'IST Studio (`http://localhost:5088`) → Create link for **command center 23** (Custom favorites). Business name pattern `QA <story> C23 <proposal>`.',
                    'Favorite used: **invt12** (id 240) — BlackRock LifePath Index series.',
                    'One IST browser tab. Stop before **Submit** on Review.',
                    'Do not store portal `token=` values. Prefer Unqork `loadingpage?investmentId=…&userRole=Advisor` for reopen.'
                 )) +
                 (Para 'Studio / validation links:') +
                 (Tbl @('Tool','URL') @(
                   @('IST Studio', (L $studio $studio)),
                   @('Partner Dashboard QA', (L $dash $dash)),
                   @('Onboarding API Swagger QA', (L 'Swagger' 'https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html')),
                   @('QA Hub Stories Home', (L 'http://localhost:5090/' 'http://localhost:5090/'))
                 ))
        }
        @{
          Id = 'walk307'
          Title = 'Walk A — 902307 edit-path skip (2026-12-07)'
          Html = (Tbl @('Field','Value') @(
                    @('Investment', $id902307),
                    @('Proposal', '261207141103'),
                    @('Business', 'QA 902002 C23 261207141103'),
                    @('Open in QA (no token)', (L 'Open in QA' "$qa`?investmentId=$id902307&userRole=Advisor"))
                 )) +
                 (Numbered @(
                   'Open investment → Landing → **Let''s do it**.',
                   '**Use a saved favorite** → invt12 → **I''d like to make edits**.',
                   'Save through fund lineup (edits applied) and continue toward Review; **do not Submit**.',
                   'Close / reopen same investment → Landing only → **Let''s do it**.',
                   '**Expect:** no blank / Use saved favorite screens; land on **Build a fund lineup** with prior funds (10).',
                   'Optional third reopen — same skip. Continue to Review; stop.'
                 )) +
                 (Fig 'evidence/01-second-open-landing-only.png' 'Reopen lands on Let''s get started only.' 640) +
                 (Fig 'evidence/01b-second-open-skips-to-fund-lineup.png' 'After Let''s do it: fund lineup, favorites skipped.' 700) +
                 (Fig 'evidence/04-review-stop-before-submit.png' 'Review the plan — Submit not clicked.' 640)
        }
        @{
          Id = 'walk595'
          Title = 'Walk B — 902595 no-changes + exception (2026-12-08)'
          Html = (Tbl @('Field','Value') @(
                    @('Investment', $id902595),
                    @('Proposal', '261208145056'),
                    @('Business', 'QA 902595 C23 261208145056'),
                    @('Open in QA (no token)', (L 'Open in QA' "$qa`?investmentId=$id902595&userRole=Advisor"))
                 )) +
                 (H3 'Case A/B — no-changes control') +
                 (Numbered @(
                   'Fresh CC 23 link from Studio.',
                   'Landing → Let''s do it → **Use a saved favorite** → invt12 → **Use this favorite with no changes**.',
                   'Save and continue to Review; **do not Submit**.',
                   'Close / reopen → Landing → Let''s do it.',
                   '**Expect:** still see **Start with a blank fund list** / **Use a saved favorite** (Case A/B Pass).'
                 )) +
                 (Fig 'evidence/902595-A1-review-after-no-changes.png' 'Review after Use with no changes (no Submit).' 640) +
                 (Fig 'evidence/902595-A2-reopen-favorite-choice-still-shown.png' 'Reopen still offers favorite vs blank.' 640) +
                 (H3 'Case C — exception / non-eligible fund') +
                 (Numbered @(
                   'Add exception fund on the same investment. Task text: Partner Dashboard → DIGITAL IST PLANS → View → Add non-eligible funds. QA equivalent used this pass: PUT `/onboarding/api/investments/{id}/noneligiblefunds` with ticker `XXXXX`, fundName `QA Exception Fund X`, fundStatusException `Active` (ticker must not already be on the eligible lineup).',
                   'Reopen investment → Landing → Let''s do it.',
                   '**Expect:** favorite selection **skipped**; land on **Build a fund lineup**. Prior funds remain; exception appears (here page 2 of 2 — XXXXX / QA Exception Fund X; 11 funds total).'
                 )) +
                 (Fig 'evidence/902595-C1-after-exception-skips-favorite-to-fund-lineup.png' 'After exception: skip favorites → fund lineup (11 funds).' 700) +
                 (Fig 'evidence/902595-C2-page2-exception-fund-XXXXX.png' 'Page 2: exception ticker XXXXX / QA Exception Fund X.' 640) +
                 (Para 'Case D (edit-path skip) = Walk A / 902307 — Pass, not re-walked on 12/08.')
        }
      )
    }
    @{
      Id = 'evidence'
      Title = 'Evidence'
      Sections = @(
        @{
          Id = 'pics307'
          Title = '902307 pictures'
          Html = (Fig 'evidence/01-second-open-landing-only.png' 'Second/third open: landing only.' 640) +
                 (Fig 'evidence/01b-second-open-skips-to-fund-lineup.png' 'Skip proof: Build a fund lineup, 10 funds added.' 700) +
                 (Fig 'evidence/02-target-date-series-ok.png' 'Target date series healthy at Year Increment 3.' 640) +
                 (Fig 'evidence/04-review-stop-before-submit.png' 'Review the plan. Submit not clicked.' 640)
        }
        @{
          Id = 'pics595'
          Title = '902595 pictures'
          Html = (Fig 'evidence/902595-A1-review-after-no-changes.png' 'Case A: Review after Use with no changes.' 640) +
                 (Fig 'evidence/902595-A2-reopen-favorite-choice-still-shown.png' 'Case A/B: reopen still offers favorites.' 640) +
                 (Fig 'evidence/902595-C1-after-exception-skips-favorite-to-fund-lineup.png' 'Case C: skip to fund lineup after exception.' 700) +
                 (Fig 'evidence/902595-C2-page2-exception-fund-XXXXX.png' 'Case C: exception fund on page 2.' 640)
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
          Html = (Callout 'warn' '**ROLL TO PRO — manual checkout.** Agent never opens PRO hosts (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`, PRO SQL). You create the PRO link, walk the cases, and stop before **Submit** unless release checkout explicitly requires a completed plan.') +
                 (Bullets @(
                   'One IST tab only (Incognito / separate window if QA session is still open).',
                   'Do **not** paste portal `token=` into any file or chat paste that gets filed.',
                   'Need a **saved favorite** on the PRO advisor you use (same shape as QA `invt12` — Custom / Ascensus Fee Based lineup). If the PRO advisor has no favorite, create/save one first on a throwaway walk, or use an advisor that already has favorites.',
                   'PRO Partner Dashboard (not QA): `https://secure.ascensus.com/onboarding/partner` → **DIGITAL IST PLANS**.',
                   'QA already Pass for all cases below. This tab is the production re-validation checklist.'
                 ))
        }
        @{
          Id = 'pro-create'
          Title = 'Create the PRO investment (match command center 23)'
          Html = (Para 'Goal: a plan that allows **favorites** with **Custom** fund list / models (same as QA CC **23**).') +
                 (H3 'Partner Dashboard — Create New IST Record For Plan') +
                 (Tbl @('Field','Select / enter') @(
                   @('Name (business)', 'PRO 902002 C23 <unique proposal>  (or your naming habit)'),
                   @('Proposal ID', 'Unique — never reuse'),
                   @('Product', '**Ascensus**'),
                   @('Plan Type', '**401(k)**'),
                   @('Installation Type', '**Startup** (Transfer also maps to CC 23; Startup is simplest)'),
                   @('Channel', '**Advisor Sold**'),
                   @('Fiduciary Service Type', '**None**'),
                   @('Managed Account', '**None**'),
                   @('Compensation Type', '**Fee Based**'),
                   @('Fund List (if shown)', 'Prefer **Ascensus Fee Based** / leave blank only if create still matches CC 23'),
                   @('Custodial Structure', 'Optional — leave default / blank unless required')
                 ) '32%,68%') +
                 (Para 'After create: open **View** → copy / open the IST advisor link. Confirm experiences are Custom (fund list + models) and favorites appear on first open. If the plan lands Error or Fixed/NotAllowed for favorites, the combination did not match CC 23 — recreate.') +
                 (Callout 'info' '**Why CC 23?** Favorites + Custom lineup are required for every case on this story. Mercer Fixed (e.g. CC 288) does **not** exercise Use Saved Favorite the same way.')
        }
        @{
          Id = 'pro-matrix'
          Title = 'Expected behaviour (same in QA and PRO)'
          Html = (Tbl @('Case','What you do','Expected on reopen','QA result','PRO') @(
                    @('1 — Edit path (902307)', 'Favorite → **I''d like to make edits** → save past fund lineup → no Submit → reopen → Let''s do it', 'Favorite vs blank **skipped**; fund lineup keeps your edits', $pass, $nr),
                    @('2 — No-changes (902595 A/B)', 'Favorite → **Use this favorite with no changes** → to Review → no Submit → reopen → Let''s do it', 'Favorite vs blank **still offered**', $pass, $nr),
                    @('3 — Exception fund (902595 C)', 'After Case 2 (or same investment): Dashboard **Add non-eligible funds** → reopen → Let''s do it', 'Favorite screens **skipped**; land on fund lineup; exception fund in lineup', $pass, $nr)
                 ) '16%,30%,28%,13%,13%') +
                 (Para 'Notes: Case 2 proves the control (do **not** skip after no-changes). Case 3 is Jodi''s follow-up — exception / non-eligible makes favorites **not allowed** on reopen.')
        }
        @{
          Id = 'pro-case1'
          Title = 'PRO Case 1 — Edit path skip (exact steps)'
          Html = (Numbered @(
                   'Open the PRO IST link → Landing → **Let''s do it**.',
                   'Choose **Use a saved favorite** → pick a PRO favorite → **I''d like to make edits**.',
                   'On fund lineup, keep or lightly edit funds → **Save and continue** through later steps until you are past lineup (models / defaults OK). Stop before **Submit** on Review (or leave after lineup if you only need the skip proof).',
                   'Close the tab / return later with the same IST link → Landing → **Let''s do it**.',
                   '**Pass if:** you do **not** see Start with a blank fund list / Use a saved favorite; you land on **Build a fund lineup** (or equivalent) with prior funds still there.'
                 ))
        }
        @{
          Id = 'pro-case2'
          Title = 'PRO Case 2 — No-changes still offers favorites (exact steps)'
          Html = (Callout 'info' 'Use a **new** PRO investment (or a second create). Do not reuse the Case 1 investment after edits — the skip flag may already be set.') +
                 (Numbered @(
                   'Create another CC-23-style PRO plan (same criteria as above).',
                   'Landing → Let''s do it → **Use a saved favorite** → **Use this favorite with no changes**.',
                   'Save and continue to **Review the plan**. Do **not** click Submit.',
                   'Close / reopen the same link → Landing → Let''s do it.',
                   '**Pass if:** you **still** see **Start with a blank fund list** and **Use a saved favorite**.'
                 ))
        }
        @{
          Id = 'pro-case3'
          Title = 'PRO Case 3 — Exception fund skips favorites (exact steps)'
          Html = (Para 'Continue on the **Case 2** investment (after you confirmed favorites were still offered).') +
                 (Numbered @(
                   'In PRO Partner Dashboard → **DIGITAL IST PLANS** → search your business / proposal → **View**.',
                   '**Add non-eligible funds** (exception fund). Pick a ticker that is **not** already on the eligible Ascensus Fee Based lineup. Status Active or Frozen as the dialog allows. Save.',
                   'Re-open the same IST advisor link → Landing → **Let''s do it**.',
                   '**Pass if:** blank / Use saved favorite screens are **skipped**; you land on **Build a fund lineup**; prior funds remain; the exception ticker is present (may be on page 2 if page size is 10).',
                   '**Fail / anomaly examples:** favorites still offered after exception; lineup wiped; exception never appears; hard error modal. Capture screenshot and ping Jodi before closing tasks.'
                 )) +
                 (Callout 'warn' 'Do not store the PRO portal token. Prefer describing business name + proposal id in notes. Agent will not automate this walk.')
        }
        @{
          Id = 'pro-checklist'
          Title = 'PRO sign-off checklist'
          Html = (RollToProChecklist '902002' @(
                    @{ Id = 'case1'; Label = 'Case 1 — edit-path skip Pass in PRO' }
                    @{ Id = 'case2'; Label = 'Case 2 — no-changes still offers favorites Pass in PRO' }
                    @{ Id = 'case3'; Label = 'Case 3 — exception fund skips favorites Pass in PRO' }
                    @{ Id = 'nosubmit'; Label = 'Submit not clicked (unless release requires Complete)' }
                    @{ Id = 'jodi'; Label = 'Jodi OK / no show-stopper → close 902307 + 902595' }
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
          Title = 'Observations (not story failures)'
          Html = (Callout 'warn' '**D-1 (out of scope for 902002).** On Create target date series, changing Year Increment from 3 to 5 shows `*Invalid Option*` in TARGET DATE DEFAULT FUNDS (tickers still present). Changing dropdowns again or Back → plan default → Save can rebuild the grid.') +
                 (Fig 'evidence/03-target-date-invalid-option-year-increment.png' 'Non-story: Year Increment 5 / Invalid Option state.' 640) +
                 (Para 'Swapnil also saw a fund-already-deleted / tail-data style message after Back from target date. **Not reproduced** on the 902307 retest.') +
                 (Para 'Exception fund for 902595 was added via QA API (same backend as Dashboard Add non-eligible). Dashboard UI path remains valid for PRO / manual recheck.')
        }
        @{
          Id = 'archive'
          Title = 'Current vs archive'
          Html = (Bullets @(
                   '**Keep current:** this HTML/Word report (incl. ROLL TO PRO tab), both paste comments, all evidence screenshots, payloads, task notes.',
                   '**No archive move needed** — prior AC4 Not run is superseded in this report.',
                   '`releases/_inbox/902002` / `902595` stay read-only TFS pulls.'
                 )) +
                 (Para 'Paste-ready: `902307-tfs-comment.html`, `902595-tfs-comment.html` (nothing posted to TFS by the agent). Teams draft for Jodi: `TEAMS-JODI-902002.md`.')
        }
      )
    }
  )
}

Write-QaReport -Model $model -Dir $dir -Name $name -Docx
