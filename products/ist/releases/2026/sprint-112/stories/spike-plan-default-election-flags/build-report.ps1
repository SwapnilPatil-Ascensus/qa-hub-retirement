# Research spike report — Plan Default election flags. Local only. No TFS writes.
param([switch]$NoDocx)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
. 'C:\Development\workspace\qa-hub\templates\QaReport.ps1'

$dir = $PSScriptRoot
$name = 'SPIKE-Plan-Default-Election-Flags-QA-Report'
$tfs = 'http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit'

$pass = @{ t = 'Yes / valid'; s = 'pass' }
$obs  = @{ t = 'Confirm'; s = 'obs' }
$info = @{ t = 'Info'; s = 'info' }
$done = @{ t = 'Done'; s = 'pass' }
$open = @{ t = 'New'; s = 'warn' }
function L([string]$text, [string]$url) { @{ t = (Link $text $url); raw = $true } }
function Tid([int]$id) { L "$id" "$tfs/$id" }

$header = (H3 'What this is') +
  (Para 'Sprint **112** research spike for IST **Plan Default** flags. TFS read-only. No Unqork walk and no Submit. Built so Aashay can review the Unqork decision matrix.') +
  (H3 'Local files') +
  (Tbl @('File','Open') @(
    @('Markdown for review', (L 'RESEARCH.md' 'RESEARCH.md')),
    @('Teams paste', (L 'TEAMS-AASHAY.md' 'TEAMS-AASHAY.md')),
    @('Word report', (L "$name.docx" "$name.docx")),
    @('This HTML', (L "$name.html" "$name.html"))
  )) +
  (H3 'Reviewer') +
  (Tbl @('Role','Person') @(
    @('Author', 'Swapnil Patil'),
    @('Review', 'Aashay Bhargava'),
    @('Date', '2026-12-14')
  ) '30%,70%')

$model = @{
  Title = 'SPIKE — Plan Default election flags (research)'
  Subtitle = 'IST · Sprint 112 · Research spike · 2026-12-14 · TFS read-only · No app walk'
  DocxHeader = 'SPIKE Plan Default election flags'
  DocxHeaderRight = 'QA Only (Non-PROD)'
  Badges = @(
    @{ t = 'Research spike'; c = 'info' }
    @{ t = 'Empty/empty = valid'; c = 'pass' }
    @{ t = 'Error when Deleted=true'; c = 'pass' }
    @{ t = 'Needs Aashay confirm'; c = 'obs' }
  )
  Header = $header
  Footer = '<p style="font-size:9pt;color:#64748b">Local research record. Not posted to TFS. Share <code>RESEARCH.md</code> or this HTML with Aashay. No portal tokens.</p>'
  Tabs = @(
    @{
      Id = 'summary'
      Title = 'Summary'
      Sections = @(
        @{
          Id = 'verdict'
          Title = 'Verdict'
          Html = (Callout 'pass' '**Empty / empty is valid.** Flags are not written until a delete. Treat as happy path → <code>errorDisplayTargetDateSeries = no</code>.') +
                 (Callout 'obs' '**Confirm with Aashay:** on delete, should <code>planDefaultElectionEditable</code> always be <code>"true"</code>, or can it stay blank while <code>Deleted = true</code>?') +
                 (Callout 'info' 'Error banner + error-box on <code>planDefaultElectionDropdown</code> belongs to <b>Deleted = true</b> (stories 814331, 844167, 888041 / 898387).')
        }
        @{
          Id = 'question'
          Title = 'Original question (Unqork matrix)'
          Html = (Para 'Column headers look like Unqork **contains** decision inputs:') +
                 (Tbl @('planDefaultElectionDeleted','planDefaultElectionEditable','errorDisplayTargetDateSeries') @(
                   @(@{ t = 'false'; s = 'info' }, @{ t = 'false'; s = 'info' }, @{ t = 'no'; s = 'pass' }),
                   @(@{ t = 'false'; s = 'info' }, @{ t = 'true'; s = 'info' }, @{ t = 'no'; s = 'pass' }),
                   @(@{ t = 'true'; s = 'fail' }, @{ t = '(empty)'; s = 'obs' }, @{ t = 'yes + error-box on dropdown'; s = 'fail' }),
                   @(@{ t = '(empty)'; s = 'obs' }, @{ t = '(empty)'; s = 'obs' }, @{ t = '? → research says no'; s = 'pass' })
                 ) '28%,28%,44%')
        }
        @{
          Id = 'recommended'
          Title = 'Recommended reading of the matrix'
          Html = (Tbl @('Deleted','Editable','errorDisplay','Meaning') @(
            @(@{ t = 'false'; s = 'info' }, @{ t = 'false'; s = 'info' }, @{ t = 'no'; s = 'pass' }, 'Flags present and clean'),
            @(@{ t = 'false'; s = 'info' }, @{ t = 'true'; s = 'info' }, @{ t = 'no'; s = 'pass' }, 'Editable without delete — no banner'),
            @(@{ t = 'true'; s = 'fail' }, @{ t = 'empty or true'; s = 'obs' }, @{ t = 'yes'; s = 'fail' }, 'Default fund gone — show error + editable dropdown'),
            @(@{ t = 'empty'; s = 'pass' }, @{ t = 'empty'; s = 'pass' }, @{ t = 'no'; s = 'pass' }, 'Flags never set — normal first-run / no-delete')
          ) '18%,18%,14%,50%')
        }
        @{
          Id = 'asks'
          Title = 'Asks for Aashay'
          Html = (Numbered @(
            'Confirm **empty / empty → errorDisplay = no**.',
            'On delete: must editable always be `"true"`, or is blank editable + deleted true still intentional in Unqork?',
            'Is `errorDisplayTargetDateSeries` only for Custom Target Date series, or other Plan Default paths too?'
          ))
        }
      )
    }
    @{
      Id = 'evidence'
      Title = 'TFS evidence'
      Sections = @(
        @{
          Id = 'core'
          Title = 'Core findings (with links)'
          Html = (Tbl @('Finding','Source','Detail') @(
            @(
              @{ t = 'Flags not added at favorite create'; s = 'pass' },
              (Tid 871569),
              'AC: Deleted / Editable pairs kept when ticker deleted; not present at create (see also 871591).'
            ),
            @(
              @{ t = 'Editable initializes true on delete'; s = 'pass' },
              (Tid 818603),
              'When Plan Default election ticker deleted → Deleted flag + Editable = "true".'
            ),
            @(
              @{ t = 'Dropdown editable when Deleted=true'; s = 'pass' },
              (Tid 814331),
              'Error message + editable dropdown on deleted flags (Plan Default / Forfeiture / AFCA). Figma linked on item.'
            ),
            @(
              @{ t = 'Missing error on delete (fixed)'; s = 'obs' },
              (Tid 844167),
              'Bug: no red highlight / missing “This fund is no longer available.”'
            ),
            @(
              @{ t = 'errorDisplayTargetDateSeries named'; s = 'pass' },
              (Tid 898387),
              'Dev fix under 888041 — favorite / deleted fund / Target Date; DWF error display flags.'
            ),
            @(
              @{ t = 'Favorite TD deleted-fund story'; s = 'pass' },
              (Tid 888041),
              'Expected error on Create target date series when fund removed from lineup.'
            )
          ) '28%,12%,60%')
        }
        @{
          Id = 'catalog'
          Title = 'Plan Default / election catalog'
          Html = (Tbl @('Id','Title','State','Why') @(
            @((Tid 814331), 'Dropdown editable when Deleted = true', $done, 'Row 3 UX'),
            @((Tid 818603), 'Add editable flags', $done, 'Deleted + Editable pair'),
            @((Tid 822348), 'Deleted true on any deletion', $done, 'Flag correctness bug'),
            @((Tid 828055), 'Deleting election clears ageBasedDefaults', $done, 'Delete side effect'),
            @((Tid 833625), 'Custom TD series handle delete', $done, 'Age-band delete'),
            @((Tid 841778), 'Plan Default Custom TD (task)', $done, 'Promotion / TD'),
            @((Tid 843656), 'Custom TD — no validation if blank', $done, 'Empty election'),
            @((Tid 844167), 'Error message when election deleted', $done, 'Error copy'),
            @((Tid 855246), 'planDefaultElection Dropdown UI', $done, 'Dropdown UX'),
            @((Tid 852031), 'Fixed MA — validation message', $done, 'Validation'),
            @((Tid 852037), 'Fixed CSS IF — validation placement', $done, 'Validation'),
            @((Tid 871569), 'Favorites adjustments', $done, 'Flags on favorites'),
            @((Tid 871591), 'QA Testing favorites flags', $done, 'Not at create'),
            @((Tid 888041), 'Favorite TD deleted fund error', $done, 'TD error story'),
            @((Tid 898387), 'Dev fix QA Review (888041)', $done, 'errorDisplayTargetDateSeries'),
            @((Tid 893922), 'QA Review 888041', $done, 'Coverage'),
            @((Tid 899434), 'Follow-up 888041', $done, 'Coverage'),
            @((Tid 890148), 'Hybrid QDIA headers Review', $done, 'Plan Default Review'),
            @((Tid 899275), 'Target date series fund lineup', $open, 'Open / newer'),
            @((Tid 768833), 'Cannot test election as blank (Fixed MA)', $done, 'Blank hard to force'),
            @((Tid 822577), 'Election ticker or model', $done, 'Election shape')
          ) '10%,38%,10%,42%')
        }
        @{
          Id = 'figma'
          Title = 'Figma'
          Html = (Para 'From 814331 — deleted-fund Plan Defaults sample:') +
                 (Para (Link 'IST FROM SPARK · node 15675-22671' 'https://www.figma.com/design/zm6zJ9ziHuHbXoF7hhnNx2/IST---FROM-SPARK?node-id=15675-22671'))
        }
      )
    }
    @{
      Id = 'limits'
      Title = 'Limits & next'
      Sections = @(
        @{
          Id = 'notfound'
          Title = 'What was not found'
          Html = (Bullets @(
            'No TFS item had the exact 4-row Unqork **contains** matrix pasted as a table.',
            'No live submission JSON inspected in this spike.',
            'No IST Studio / Unqork walk; Submit not applicable.'
          ))
        }
        @{
          Id = 'next'
          Title = 'Suggested next (after confirm)'
          Html = (Numbered @(
            'Aashay confirms matrix (especially empty/empty and editable-on-delete).',
            'Optional: one QA favorite walk that deletes the Plan Default fund and captures flags from GET / favorites/full (no tokens in files).',
            'Optional: add a Plan Default flag checklist page under IST Road-to-PRO / Learn.'
          ))
        }
      )
    }
  )
}

if ($NoDocx) { Write-QaReport -Model $model -Dir $dir -Name $name }
else { Write-QaReport -Model $model -Dir $dir -Name $name -Docx }
Write-Host "Report written under $dir"
