<#
.SYNOPSIS
    Converts the Markdown manual test case library into a TFS / Azure DevOps test case import CSV.

.DESCRIPTION
    Reads every NN-*.md file in the parent folder, finds table rows whose first cell is a test case ID
    (TC-<AREA>-<NNN>) and writes one CSV row per test step, in the layout the TFS "Import test cases"
    feature expects:  ID, Work Item Type, Title, Test Step, Step Action, Step Expected,
    Area Path, Assigned To, State   (+ optional Priority).

    The library is validated first. Any problem (wrong column count, duplicate ID, unknown value,
    reference to a case that does not exist) stops the script with a file:line message, so a broken table
    never reaches TFS.

    Markdown row layout (9 cells):
    | ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
    Steps and Expected hold numbered items separated by <br>. An Expected item numbered N verifies step N.

.PARAMETER CasesPath
    Folder that holds the Markdown case files. Default: the parent folder of this script.

.PARAMETER OutFile
    Output CSV path. Default: doe-test-cases-tfs-import.csv next to this script.

.PARAMETER AreaPath
    TFS Area Path written on the first row of each case. Replace the default with the real path (open question).

.PARAMETER AssignedTo
    Display name written on the first row of each case. Leave empty to leave the field blank.

.PARAMETER IncludePriority
    Adds a Priority column (P1..P4 mapped to 1..4). Skip it if your TFS import wizard rejects extra columns.

.PARAMETER Summary
    Prints totals by file, priority, type and automation phase.

.PARAMETER ValidateOnly
    Validates the library and prints the summary without writing a CSV.

.EXAMPLE
    ./Build-TfsImportCsv.ps1 -AreaPath 'Retirement\DOE' -AssignedTo 'Jane Tester' -IncludePriority -Summary

.NOTES
    Works on Windows PowerShell 5.1 and PowerShell 7. No external modules.
#>
[CmdletBinding()]
param(
    [string]$CasesPath = '',
    [string]$OutFile = '',
    [string]$AreaPath = 'Retirement\DOE',
    [string]$AssignedTo = '',
    [switch]$IncludePriority,
    [switch]$Summary,
    [switch]$ValidateOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Resolve defaults here: $PSScriptRoot is not reliable inside param() defaults on Windows PowerShell 5.1.
$scriptFolder = Split-Path -Parent $MyInvocation.MyCommand.Path
if ([string]::IsNullOrWhiteSpace($CasesPath)) { $CasesPath = Split-Path -Parent $scriptFolder }
if ([string]::IsNullOrWhiteSpace($OutFile))   { $OutFile = Join-Path $scriptFolder 'doe-test-cases-tfs-import.csv' }

# ---- Allowed values (keep in sync with README.md in the parent folder) -------------------------------
$AllowedPriority = 'P1', 'P2', 'P3', 'P4'
$AllowedType     = 'Smoke', 'Func', 'Neg', 'Content', 'Reg', 'Int', 'A11y', 'Sec'
$AllowedAuto     = 'P1', 'P2', 'P3', 'P4', 'Man', 'Spike'
$AllowedSource   = 'Seen', 'Doc', 'Guess'
$CaseIdPattern   = '^TC-[A-Z0-9]{2,4}-\d{3}$'
$ExpectedCellCount = 9

function Split-Items {
    <# Splits a cell on <br> into trimmed items. #>
    param([string]$Cell)
    if ([string]::IsNullOrWhiteSpace($Cell)) { return @() }
    return @($Cell -split '<br\s*/?>' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })
}

function Get-ItemNumber {
    <# Returns the leading step number of an item ("2. text" -> 2) or $null. #>
    param([string]$Item)
    if ($Item -match '^\s*(\d+)[\.\)]\s*') { return [int]$Matches[1] }
    return $null
}

function Remove-ItemNumber {
    param([string]$Item)
    return ($Item -replace '^\s*\d+[\.\)]\s*', '').Trim()
}

function Read-CaseFile {
    <# Parses one Markdown file and returns case objects. #>
    param([System.IO.FileInfo]$File)

    $cases = New-Object System.Collections.Generic.List[object]
    $lineNumber = 0
    foreach ($line in Get-Content -LiteralPath $File.FullName -Encoding UTF8) {
        $lineNumber++
        if ($line -notmatch '^\|\s*TC-') { continue }

        $cells = @($line.Trim().Trim('|') -split '\s\|\s' | ForEach-Object { $_.Trim() })
        $where = "$($File.Name):$lineNumber"
        if ($cells.Count -ne $ExpectedCellCount) {
            throw "$where - expected $ExpectedCellCount cells but found $($cells.Count). Check for a stray pipe character or a missing cell."
        }

        $case = [pscustomobject]@{
            Id            = $cells[0]
            Title         = $cells[1]
            Priority      = $cells[2]
            Type          = $cells[3]
            Auto          = $cells[4]
            Source        = $cells[5]
            Preconditions = $cells[6]
            Steps         = $cells[7]
            Expected      = $cells[8]
            File          = $File.Name
            Location      = $where
        }
        $cases.Add($case)
    }
    return $cases
}

function Test-Library {
    <# Validates all cases; throws with a readable message on the first batch of problems. #>
    param([object[]]$Cases, [string[]]$AllText)

    $problems = New-Object System.Collections.Generic.List[string]
    $seen = @{}

    foreach ($c in $Cases) {
        if ($c.Id -notmatch $CaseIdPattern) { $problems.Add("$($c.Location) - bad ID '$($c.Id)'") }
        if ($seen.ContainsKey($c.Id))       { $problems.Add("$($c.Location) - duplicate ID $($c.Id) (first at $($seen[$c.Id]))") }
        else                                { $seen[$c.Id] = $c.Location }

        if ($AllowedPriority -notcontains $c.Priority) { $problems.Add("$($c.Location) - $($c.Id) has unknown priority '$($c.Priority)'") }
        if ($AllowedType     -notcontains $c.Type)     { $problems.Add("$($c.Location) - $($c.Id) has unknown type '$($c.Type)'") }
        if ($AllowedAuto     -notcontains $c.Auto)     { $problems.Add("$($c.Location) - $($c.Id) has unknown automation value '$($c.Auto)'") }
        if ($AllowedSource   -notcontains $c.Source)   { $problems.Add("$($c.Location) - $($c.Id) has unknown source '$($c.Source)'") }
        if ($c.Title.Length -gt 128)                   { $problems.Add("$($c.Location) - $($c.Id) title is longer than 128 characters") }
        if ($c.Title -match '[<>]|\|')                 { $problems.Add("$($c.Location) - $($c.Id) title contains an angle bracket or pipe") }
        if (@(Split-Items $c.Steps).Count -eq 0)       { $problems.Add("$($c.Location) - $($c.Id) has no steps") }
        if (@(Split-Items $c.Expected).Count -eq 0)    { $problems.Add("$($c.Location) - $($c.Id) has no expected result") }

        $stepCount = @(Split-Items $c.Steps).Count
        foreach ($item in (Split-Items $c.Expected)) {
            $n = Get-ItemNumber $item
            if ($null -ne $n -and ($n -lt 1 -or $n -gt $stepCount)) {
                $problems.Add("$($c.Location) - $($c.Id) expected item '$n.' refers to a step that does not exist (steps: $stepCount)")
            }
        }
    }

    # Cross references such as "see TC-INT-008" must point at real cases.
    foreach ($text in $AllText) {
        foreach ($m in [regex]::Matches($text, 'TC-[A-Z0-9]{2,4}-\d{3}')) {
            if (-not $seen.ContainsKey($m.Value)) { $problems.Add("reference to unknown case $($m.Value)") }
        }
    }

    if ($problems.Count -gt 0) {
        $unique = $problems | Select-Object -Unique
        throw ("Library validation failed with $($unique.Count) problem(s):`n - " + ($unique -join "`n - "))
    }
}

function ConvertTo-StepRows {
    <# Builds the per-step CSV rows for one case. #>
    param([object]$Case)

    $stepItems     = @(Split-Items $Case.Steps)
    $expectedItems = @(Split-Items $Case.Expected)

    # Index expected results by step number; unnumbered items go in order to the next free step.
    $expectedByStep = @{}
    $nextFree = 1
    foreach ($item in $expectedItems) {
        $n = Get-ItemNumber $item
        if ($null -eq $n) { $n = $nextFree }
        $text = Remove-ItemNumber $item
        if ($expectedByStep.ContainsKey($n)) { $expectedByStep[$n] = $expectedByStep[$n] + ' ' + $text }
        else                                 { $expectedByStep[$n] = $text }
        $nextFree = $n + 1
    }

    $rows = New-Object System.Collections.Generic.List[object]
    for ($i = 0; $i -lt $stepItems.Count; $i++) {
        $stepNumber = $i + 1
        $action = Remove-ItemNumber $stepItems[$i]
        if ($stepNumber -eq 1 -and $Case.Preconditions -notin @('-', [string][char]0x2013, '')) {
            $action = "(Precondition: $($Case.Preconditions)) $action"
        }
        $expected = ''
        if ($expectedByStep.ContainsKey($stepNumber)) { $expected = $expectedByStep[$stepNumber] }

        $first = ($i -eq 0)
        $row = [ordered]@{
            'ID'             = ''
            'Work Item Type' = $(if ($first) { 'Test Case' } else { '' })
            'Title'          = $(if ($first) { "$($Case.Id) - $($Case.Title)" } else { '' })
            'Test Step'      = $stepNumber
            'Step Action'    = $action
            'Step Expected'  = $expected
            'Area Path'      = $(if ($first) { $AreaPath } else { '' })
            'Assigned To'    = $(if ($first) { $AssignedTo } else { '' })
            'State'          = $(if ($first) { 'Design' } else { '' })
        }
        if ($IncludePriority) {
            $row['Priority'] = $(if ($first) { [int]($Case.Priority.Substring(1)) } else { '' })
        }
        $rows.Add([pscustomobject]$row)
    }

    # Expected items that point beyond the last step are rejected by validation, so nothing is lost here.
    return $rows
}

function Write-LibrarySummary {
    param([object[]]$Cases)

    Write-Host ''
    Write-Host "Test case library summary - $($Cases.Count) cases" -ForegroundColor Cyan
    Write-Host ''
    Write-Host 'By file:'
    $Cases | Group-Object File | Sort-Object Name | ForEach-Object { '  {0,-48} {1,4}' -f $_.Name, $_.Count } | Write-Host
    foreach ($dimension in 'Priority', 'Type', 'Auto', 'Source') {
        Write-Host ''
        Write-Host "By ${dimension}:"
        $Cases | Group-Object $dimension | Sort-Object Name | ForEach-Object { '  {0,-12} {1,4}' -f $_.Name, $_.Count } | Write-Host
    }
}

# ---- Main ------------------------------------------------------------------------------------------
$caseFiles = Get-ChildItem -LiteralPath $CasesPath -Filter '0*.md' -File | Sort-Object Name
if (-not $caseFiles) { throw "No case files (0*.md) found in $CasesPath" }

$allCases = New-Object System.Collections.Generic.List[object]
$allText  = New-Object System.Collections.Generic.List[string]
foreach ($file in $caseFiles) {
    foreach ($case in (Read-CaseFile -File $file)) { $allCases.Add($case) }
    # Cross-reference check covers every cell text in the library, not just table rows.
    $allText.Add((Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8))
}

Test-Library -Cases $allCases.ToArray() -AllText $allText.ToArray()
Write-Host "Library valid: $($allCases.Count) cases in $($caseFiles.Count) files." -ForegroundColor Green

if ($Summary -or $ValidateOnly) { Write-LibrarySummary -Cases $allCases.ToArray() }

if (-not $ValidateOnly) {
    $csvRows = New-Object System.Collections.Generic.List[object]
    foreach ($case in $allCases) {
        foreach ($row in (ConvertTo-StepRows -Case $case)) { $csvRows.Add($row) }
    }
    # UTF-8 with BOM keeps accented characters intact when the file is opened in Excel for the TFS add-in.
    $csvRows | Export-Csv -LiteralPath $OutFile -NoTypeInformation -Encoding UTF8
    Write-Host "Wrote $($csvRows.Count) step rows for $($allCases.Count) cases to $OutFile" -ForegroundColor Green
    if ($AreaPath -eq 'Retirement\DOE') {
        Write-Warning "AreaPath is the placeholder 'Retirement\DOE'. Replace it with the real TFS area path before importing."
    }
}
