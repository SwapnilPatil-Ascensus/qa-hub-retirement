<#
  Builds PAYLOADS-AND-STEPS.html from PAYLOADS-AND-STEPS.md and writes payloads\*.json from the md code blocks.
  Local only. Windows PowerShell 5.1. Run again after editing the md.
#>
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$mdPath = Join-Path $here 'PAYLOADS-AND-STEPS.md'
$lines = Get-Content $mdPath -Encoding UTF8

function Enc([string]$s) { [System.Net.WebUtility]::HtmlEncode($s) }
function Inline([string]$s) {
    $t = Enc $s
    $t = [regex]::Replace($t, '\*\*(.+?)\*\*', '<strong>$1</strong>')
    $t = [regex]::Replace($t, '`([^`]+)`', '<code>$1</code>')
    $t = [regex]::Replace($t, '(https?://[^\s<)]+[^\s<).,])', '<a href="$1" target="_blank" rel="noopener">$1</a>')
    return $t
}

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('<!doctype html><html lang="en"><head><meta charset="utf-8"><title>893804 payloads and steps</title>')
[void]$sb.AppendLine('<style>body{font-family:Segoe UI,Arial,sans-serif;max-width:1000px;margin:24px auto;padding:0 16px;color:#1b1b1b;line-height:1.45}h1{font-size:24px}h2{font-size:20px;border-bottom:1px solid #ccc;padding-bottom:4px;margin-top:32px}h3{font-size:16px;margin-top:22px}table{border-collapse:collapse;margin:10px 0;width:100%}th,td{border:1px solid #bbb;padding:6px 8px;text-align:left;vertical-align:top;font-size:14px}th{background:#eef2f5}pre{background:#f5f5f5;border:1px solid #ddd;padding:10px;overflow:auto;position:relative}code{background:#f0f0f0;padding:1px 4px;font-family:Consolas,monospace;font-size:13px}pre code{background:none;padding:0}button.copy{float:right;margin:-4px 0 4px 8px;font-size:12px;cursor:pointer}</style></head><body>')

$inCode = $false; $inTable = $false; $listType = ''
$codeBuf = New-Object System.Collections.ArrayList
$jsonFiles = @{}
$lastHeading = ''
function CloseList { if ($script:listType) { [void]$sb.AppendLine("</$($script:listType)>"); $script:listType = '' } }
function CloseTable { if ($script:inTable) { [void]$sb.AppendLine('</tbody></table>'); $script:inTable = $false } }

foreach ($ln in $lines) {
    if ($ln -match '^```') {
        if (-not $inCode) { CloseList; CloseTable; $inCode = $true; $codeBuf.Clear() | Out-Null }
        else {
            $inCode = $false
            $code = ($codeBuf -join "`n")
            [void]$sb.AppendLine('<pre><button class="copy" onclick="navigator.clipboard.writeText(this.parentElement.querySelector(''code'').innerText)">Copy</button><code>' + (Enc $code) + '</code></pre>')
            if ($code.TrimStart().StartsWith('{') -and $lastHeading -match '^3\.\d\s+(\w+)') {
                $jsonFiles[$Matches[1]] = $code
            }
        }
        continue
    }
    if ($inCode) { [void]$codeBuf.Add($ln); continue }
    if ($ln -match '^\|') {
        if ($ln -match '^\|\s*-') { continue }
        $cells = ($ln.Trim().Trim('|') -split '\|') | ForEach-Object { $_.Trim() }
        CloseList
        if (-not $inTable) {
            $inTable = $true
            [void]$sb.AppendLine('<table><thead><tr>' + (($cells | ForEach-Object { '<th>' + (Inline $_) + '</th>' }) -join '') + '</tr></thead><tbody>')
        } else {
            [void]$sb.AppendLine('<tr>' + (($cells | ForEach-Object { '<td>' + (Inline $_) + '</td>' }) -join '') + '</tr>')
        }
        continue
    } else { CloseTable }
    if ($ln -match '^(#{1,3})\s+(.*)$') {
        CloseList
        $lvl = $Matches[1].Length; $txt = $Matches[2]; $lastHeading = $txt
        [void]$sb.AppendLine("<h$lvl>" + (Inline $txt) + "</h$lvl>")
        continue
    }
    if ($ln -match '^- (.*)$') {
        if ($listType -ne 'ul') { CloseList; [void]$sb.AppendLine('<ul>'); $listType = 'ul' }
        [void]$sb.AppendLine('<li>' + (Inline $Matches[1]) + '</li>'); continue
    }
    if ($ln -match '^\d+\.\s+(.*)$') {
        if ($listType -ne 'ol') { CloseList; [void]$sb.AppendLine('<ol>'); $listType = 'ol' }
        [void]$sb.AppendLine('<li>' + (Inline $Matches[1]) + '</li>'); continue
    }
    if ($ln.Trim() -eq '') { CloseList; continue }
    CloseList
    [void]$sb.AppendLine('<p>' + (Inline $ln) + '</p>')
}
CloseList; CloseTable
[void]$sb.AppendLine('</body></html>')
$htmlPath = Join-Path $here 'PAYLOADS-AND-STEPS.html'
Set-Content $htmlPath $sb.ToString() -Encoding UTF8

$pd = Join-Path $here 'payloads'
New-Item -ItemType Directory -Force $pd | Out-Null
foreach ($k in $jsonFiles.Keys) { Set-Content (Join-Path $pd "$k.json") $jsonFiles[$k] -Encoding UTF8 }
"html: $htmlPath"
"json files: " + (($jsonFiles.Keys | Sort-Object) -join ', ')
