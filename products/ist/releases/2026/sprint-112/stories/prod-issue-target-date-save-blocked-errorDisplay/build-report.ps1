# PRO Target Date save-block — QA research/repro report. Local only. No TFS writes. No PRO hosts.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = 'PROD-Target-Date-Save-Blocked-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'

$pass = @{ t = 'Pass / confirmed'; s = 'pass' }
$fail = @{ t = 'Fail / blocked'; s = 'fail' }
$obs  = @{ t = 'Observation'; s = 'obs' }
$nr   = @{ t = 'Not run'; s = 'nr' }
$info = @{ t = 'Info'; s = 'info' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }
function Tid([int]$id) { L "$id" "$tfs/$id" }

$header = (H3 'What this is') +
  (Callout 'warn' '**Production issue (Jodi).** Agent never opens PRO. QA reproduction + documentation only.') +
  (Para 'Advisor cannot **Save and continue** on **Create target date series**. UI looks complete; button does nothing. Aashay: <code>errorDisplayTargetDateSeries</code> is <code>""</code> instead of <code>"no"</code>.') +
  (H3 'PRO reference (do not open)') +
  (Tbl @('Field','Value') @(
    @('Investment', '[[copy:b850afa0-6ec1-4749-9d1e-4cb05c1b16d6]]'),
    @('Proposal', '[[copy:3694366]]'),
    @('Favorite name', 'Target + Index,Active'),
    @('Reporter', 'Jodi Morrison'),
    @('Chat', 'Diego Travieso · Erik Youdal · Aashay Bhargava')
  ) '28%,72%') +
  (H3 'QA investment (this machine)') +
  (Tbl @('Field','Value') @(
    @('Command center', '[[copy:23]]'),
    @('Proposal', '[[copy:261214180412]]'),
    @('Investment', '[[copy:14ecb0f1-55fc-43f1-8a35-d8d946ebf685]]'),
    @('Open', 'Portal link via Studio/scenario (token not stored). Loadingpage needs SSO in Cursor browser.')
  ) '28%,72%') +
  (H3 'DEV investment (tried 2026-12-14)') +
  (Tbl @('Field','Value') @(
    @('API', 'internal-api-dev.ascensus.com'),
    @('Unqork', 'retsupport-devx.unqork.io'),
    @('Command center', '[[copy:23]]'),
    @('Proposal', '[[copy:261214181641]]'),
    @('Investment', '[[copy:843b70e7-6db8-459a-81b0-7a2a10090755]]'),
    @('Result', 'Loadingpage after Employee Login: Investment ID is not active or could not be found. Portal OIDC blank in Cursor.')
  ) '28%,72%') +
  (H3 'Local files') +
  (Tbl @('File','Open') @(
    @('Manual repro steps', (L 'manual-repro-steps.md' 'manual-repro-steps.md')),
    @('Observations log', (L 'observations.md' 'observations.md')),
    @('Related spike (empty vs no)', (L '../spike-plan-default-election-flags/RESEARCH.md' '../spike-plan-default-election-flags/RESEARCH.md')),
    @('Word report', (L "$name.docx" "$name.docx"))
  ))

$model = @{
  Title = 'PROD — Target Date Save blocked (errorDisplayTargetDateSeries)'
  Subtitle = 'IST · Sprint 112 · Jodi PRO issue · 2026-12-14 · QA only · Submit not clicked'
  DocxHeader = 'PROD Target Date save blocked'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'PROD issue'; c = 'fail' }
    @{ t = 'Root cause lead: errorDisplay = ""'; c = 'obs' }
    @{ t = 'QA walk blocked on SSO'; c = 'warn' }
    @{ t = 'Dev: investment not found on Unqork'; c = 'warn' }
    @{ t = 'Manual steps ready'; c = 'info' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local QA record. Not posted to TFS. Never open PRO from the agent. No portal tokens in this folder.</p>'
  Tabs = @(
    @{
      Id = 'summary'
      Title = 'Summary'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Current verdict'
          Html = (Callout 'obs' '**Root cause lead confirmed in chat by Aashay:** <code>errorDisplayTargetDateSeries</code> is <code>""</code> instead of <code>"no"</code>. Silent save block matches Diego/Jodi.') +
                 (Callout 'warn' '**QA UI walk not finished.** Cursor browser stopped on Unqork OIDC SSO for investment <code>14ecb0f1-…</code>. Swapnil sign-in required to complete Walk A/B and capture live flag values.') +
                 (Callout 'warn' '**Dev attempt:** Created CC 23 on <code>internal-api-dev</code> (<code>843b70e7-…</code> / proposal <code>261214181641</code>). Dev Unqork loadingpage returned <b>Investment ID is not active or could not be found</b>. Portal OIDC blank. Did not reach Target Date on Dev.') +
                 (Callout 'info' 'Ties to Plan Default spike: Unqork “empty” on Deleted/Editable can leave errorDisplay blank — blank is <b>not</b> the same as <code>"no"</code>.')
        }
        @{
          Id = 'symptom'
          Title = 'Symptom matrix'
          Html = (Tbl @('Observation','Source','Status') @(
            @('Save and continue does nothing on Create target date series', 'Jodi / Diego / LogRocket', $fail),
            @('Back still works', 'Diego', $pass),
            @('No useful browser console messages', 'Diego', $obs),
            @('ageBandsDefault / age-based defaults missing or not saved', 'Jodi blob note', $obs),
            @('Favorite Target + Index,Active + edits / blank flags', 'Data Read Model screenshot', $obs),
            @('errorDisplayTargetDateSeries = "" not "no"', 'Aashay 5:17 PM', $fail)
          ) '46%,28%,26%')
        }
        @{
          Id = 'empty-vs-no'
          Title = 'Empty vs null vs "no" (important)'
          Html = (Tbl @('Value','Meaning for save gate') @(
            @(@{ t = '"no"'; s = 'pass' }, 'Validation allows Save and continue (expected healthy).'),
            @(@{ t = '"" (empty string)'; s = 'fail' }, '**PRO bug state (Aashay).** Gate fails; often **no visible error**.'),
            @(@{ t = 'null / missing'; s = 'obs' }, 'May coerce to empty in Unqork and hit the same gate — confirm on live submission.'),
            @(@{ t = '"yes"'; s = 'fail' }, 'Error path when deleted fund / invalid series — should show error UI.')
          ) '30%,70%') +
          (Para 'Related research: spike-plan-default-election-flags — empty/empty on Deleted/Editable is valid “flags not added”, but errorDisplay must still be initialized to **"no"** or save breaks.')
        }
      )
    }
    @{
      Id = 'teams'
      Title = 'Teams / PRO context'
      Sections = @(
        @{
          Id = 'jodi'
          Title = 'Jodi report (paraphrase)'
          Html = (Bullets @(
            'User cannot save on Target Date default screen.',
            'Plan default type appears saved as Target Date funds, but ageBandsDefault collection did not save into the blob.',
            'Advisor had accessed IST and saved lineup as favorite **Target + Index,Active**.',
            'Other flags look like blank list **and/or** make edits — hard to interpret from blob alone.'
          ))
        }
        @{
          Id = 'chat'
          Title = 'Chat timeline'
          Html = (Tbl @('Who','Point') @(
            @('Diego', 'Can user go back and save missing age-based defaults?'),
            @('Jodi', 'No — tried; screen does nothing (LogRocket).'),
            @('Erik', 'No Production Unqork access for logs.'),
            @('Diego', 'Same experience; Back works; Unqork validation blocks save; console not helpful.'),
            @('Aashay', '**errorDisplayTargetDateSeries is "" instead of "no"** — investigating.')
          ) '18%,82%')
        }
        @{
          Id = 'shots-teams'
          Title = 'Attached context screenshots'
          Html = (Fig 'evidence/from-teams/01-data-read-model-flags.png' 'PRO Data Read Model flags (favorite + blank/edits). Context only — PRO not opened by agent.' 720) +
                 (Fig 'evidence/from-teams/02-create-target-date-series-ui.png' 'PRO Create target date series UI (Schwab Target Index series). Looks complete; save still fails.' 720) +
                 (Fig 'evidence/from-teams/03-teams-diego-jodi-erik.png' 'Teams: Diego / Jodi / Erik — silent save; Back works.' 720) +
                 (Fig 'evidence/from-teams/04-teams-aashay-errorDisplay.png' 'Teams: Aashay — errorDisplayTargetDateSeries is empty string instead of no.' 720)
        }
      )
    }
    @{
      Id = 'steps'
      Title = 'How we tested'
      Sections = @(
        @{
          Id = 'setup'
          Title = 'Setup (QA)'
          Html = (Bullets @(
            'Environment: **QA** (<code>internal-api-qa</code> / <code>retsupport-qax</code>).',
            'Created scenario **C23** via API / scenario payload.',
            'Investment <code>14ecb0f1-55fc-43f1-8a35-d8d946ebf685</code> · proposal <code>261214180412</code>.',
            'Portal token kept in %TEMP% only — not in repo.',
            'Submit not clicked.'
          ))
        }
        @{
          Id = 'walk-blocked'
          Title = 'Walk A (QA) — blocked on SSO'
          Html = (Numbered @(
            'Opened secure-qa portal link for C23.',
            'Redirected to Unqork OIDC onboarding-portal-sso.',
            'Cursor browser stayed on SSO (blank/black). **Need Swapnil sign-in.**',
            'Did not continue into Lets get started / Target Date.'
          )) +
          (Callout 'warn' 'Resume after SSO: follow `manual-repro-steps.md` Walk A then Walk B. Capture `errorDisplayTargetDateSeries` before Save and continue.')
        }
        @{
          Id = 'dev-walk'
          Title = 'Walk Dev — investment not found'
          Html = (Bullets @(
            'POST C23 to <code>internal-api-dev</code> → investment <code>843b70e7-6db8-459a-81b0-7a2a10090755</code> · proposal <code>261214181641</code> (GET In Progress).',
            'Opened <code>retsupport-devx</code> loadingpage with that investmentId (Unqork Employee Login session present).',
            'Loading spinner → modal: <b>Investment ID is not active or could not be found.</b>',
            'Also tried QA investment id on Dev Unqork host — hung on loading.',
            'Dev portal token → OIDC blank in Cursor (same SSO blocker as QA).',
            'Never reached Landing or Create target date series on Dev.'
          )) +
          (Fig 'evidence/dev/01-dev-loading.png' 'Dev Unqork loadingpage — This may take a moment.' 720) +
          (Fig 'evidence/dev/02-dev-investment-not-found.png' 'Dev: Investment ID is not active or could not be found (Dev API investment 843b70e7-…).' 720) +
          (Callout 'obs' 'Ask eng whether Dev IST Unqork service points at the same <code>internal-api-dev</code> store used by Swagger/POST. Studio Dev links reuse QA investment ids — that path also did not open Landing here.')
        }
        @{
          Id = 'manual'
          Title = 'Manual steps (for Swapnil / next session)'
          Html = (Para 'Full checklist lives in manual-repro-steps.md in this folder.') +
                 (Numbered @(
                   'Prefer **QA**: sign in so IST opens for investment 14ecb0f1 (or create a fresh C23 if spent).',
                   'Blank fund list **or** favorite + I would like to make edits.',
                   'Lineup at least 3 funds -> Plan Default -> Target date series.',
                   'Fill Create target date series so it looks complete (like PRO Schwab shot).',
                   'Read submission: errorDisplayTargetDateSeries, Deleted/Editable, ageBands*.',
                   'Click Save and continue - note silent block vs advance.',
                   'Optional: set errorDisplay to no and retry (prove the gate).',
                   'Dev only if portal OIDC works and Unqork can resolve investment 843b70e7 (or a new Dev create).'
                 ))
        }
      )
    }
    @{
      Id = 'related'
      Title = 'Related TFS / spike'
      Sections = @(
        @{
          Id = 'links'
          Title = 'Related items'
          Html = (Tbl @('Item','Why') @(
            @((Tid 888041), 'Favorite + Target Date deleted fund error'),
            @((Tid 898387), 'Names errorDisplayTargetDateSeries / age-band error display'),
            @((Tid 843656), 'Custom TD - no validation message for blank election'),
            @((Tid 814331), 'Deleted flag -> editable dropdown + error'),
            @((Tid 871569), 'Flags not added at favorite create'),
            @( (L 'Spike RESEARCH.md' '../spike-plan-default-election-flags/RESEARCH.md'), 'Empty/empty vs errorDisplay initialization' )
          ) '40%,60%')
        }
        @{
          Id = 'ask'
          Title = 'Ask for Aashay / product'
          Html = (Numbered @(
            'Confirm save rule: only `errorDisplayTargetDateSeries` equal to `no` allows continue.',
            'On module init for Create target date series, should the flag always default to `no` when Deleted/Editable are missing?',
            'Can PRO investment be recovered by setting the flag to no and re-saving age bands (Ops/dev only - not QA agent)?'
          ))
        }
      )
    }
  )
}

if ($NoDocx) { Write-QaReport -Model $model -Dir $dir -Name $name }
else { Write-QaReport -Model $model -Dir $dir -Name $name -Docx }
Write-Host "Report written under $dir"
