<#
.SYNOPSIS
  Builds story-report.html (tabs, screenshots, payloads, links) for one IST story folder. Local only. Windows PowerShell 5.1.
.DESCRIPTION
  Reads the standard files in the story folder, one tab per file that exists:
    README.md, 00-links-and-criteria.md, test-plan.md, test-cases.md, observations.md,
    questions-and-concerns.md, regression-checklist.md, figma-comparison.md, logrocket.md,
    evidence-index.md, and any extra *.md named in -ExtraTabs.
  Also builds a Payloads tab from payloads\*.json and an Evidence tab from evidence\**\*.png|jpg|pdf.
  Images are linked by relative path, so keep story-report.html in the story folder.
  Never put a portal token in any of these files.
.EXAMPLE
  .\scripts\Build-StoryHtml.ps1 -StoryFolder .\releases\2026\sprint-111\stories\891374-ist-css-confirm-review-table-headers
#>
param(
  [Parameter(Mandatory = $true)][string]$StoryFolder,
  [string]$Title = '',
  [string[]]$ExtraTabs = @()
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path $StoryFolder).Path
if (-not $Title) { $Title = Split-Path $root -Leaf }

function Enc([string]$s) { [System.Net.WebUtility]::HtmlEncode($s) }
function Inline([string]$s) {
  $t = Enc $s
  $t = [regex]::Replace($t, '\*\*(.+?)\*\*', '<strong>$1</strong>')
  $t = [regex]::Replace($t, '`([^`]+)`', '<code class="c" title="Click to copy">$1</code>')
  $t = [regex]::Replace($t, '(https?://[^\s<)]+[^\s<).,])', '<a href="$1" target="_blank" rel="noopener">$1</a>')
  return $t
}

function ConvertMd([string[]]$lines) {
  $sb = New-Object System.Text.StringBuilder
  $inCode = $false; $inTable = $false; $listType = ''
  $buf = New-Object System.Collections.ArrayList
  foreach ($ln in $lines) {
    if ($ln -match '^```') {
      if (-not $inCode) {
        if ($listType) { [void]$sb.AppendLine("</$listType>"); $listType = '' }
        if ($inTable) { [void]$sb.AppendLine('</tbody></table></div>'); $inTable = $false }
        $inCode = $true; $buf.Clear() | Out-Null
      } else {
        $inCode = $false
        [void]$sb.AppendLine('<pre><button type="button" class="cp">Copy</button><code>' + (Enc ($buf -join "`n")) + '</code></pre>')
      }
      continue
    }
    if ($inCode) { [void]$buf.Add($ln); continue }
    if ($ln -match '^\|') {
      if ($ln -match '^\|\s*:?-') { continue }
      $cells = ($ln.Trim().Trim('|') -split '\|') | ForEach-Object { $_.Trim() }
      if ($listType) { [void]$sb.AppendLine("</$listType>"); $listType = '' }
      if (-not $inTable) {
        $inTable = $true
        [void]$sb.AppendLine('<div class="tw"><table><thead><tr>' + (($cells | ForEach-Object { '<th>' + (Inline $_) + '</th>' }) -join '') + '</tr></thead><tbody>')
      } else {
        [void]$sb.AppendLine('<tr>' + (($cells | ForEach-Object { '<td>' + (Inline $_) + '</td>' }) -join '') + '</tr>')
      }
      continue
    } elseif ($inTable) { [void]$sb.AppendLine('</tbody></table></div>'); $inTable = $false }
    if ($ln -match '^(#{1,4})\s+(.*)$') {
      if ($listType) { [void]$sb.AppendLine("</$listType>"); $listType = '' }
      $lvl = $Matches[1].Length
      [void]$sb.AppendLine("<h$lvl>" + (Inline $Matches[2]) + "</h$lvl>"); continue
    }
    if ($ln -match '^\s*- \[( |x)\]\s+(.*)$') {
      if ($listType -ne 'ul') { if ($listType) { [void]$sb.AppendLine("</$listType>") }; [void]$sb.AppendLine('<ul class="chk">'); $listType = 'ul' }
      $chk = if ($Matches[1] -eq 'x') { ' checked' } else { '' }
      [void]$sb.AppendLine('<li><label><input type="checkbox"' + $chk + '> ' + (Inline $Matches[2]) + '</label></li>'); continue
    }
    if ($ln -match '^\s*- (.*)$') {
      if ($listType -ne 'ul') { if ($listType) { [void]$sb.AppendLine("</$listType>") }; [void]$sb.AppendLine('<ul>'); $listType = 'ul' }
      [void]$sb.AppendLine('<li>' + (Inline $Matches[1]) + '</li>'); continue
    }
    if ($ln -match '^\s*\d+\.\s+(.*)$') {
      if ($listType -ne 'ol') { if ($listType) { [void]$sb.AppendLine("</$listType>") }; [void]$sb.AppendLine('<ol>'); $listType = 'ol' }
      [void]$sb.AppendLine('<li>' + (Inline $Matches[1]) + '</li>'); continue
    }
    if ($ln.Trim() -eq '') { if ($listType) { [void]$sb.AppendLine("</$listType>"); $listType = '' }; continue }
    if ($listType) { [void]$sb.AppendLine("</$listType>"); $listType = '' }
    [void]$sb.AppendLine('<p>' + (Inline $ln) + '</p>')
  }
  if ($listType) { [void]$sb.AppendLine("</$listType>") }
  if ($inTable) { [void]$sb.AppendLine('</tbody></table></div>') }
  return $sb.ToString()
}

$defs = @(
  @{ id = 'readme';  title = 'Overview';              file = 'README.md' },
  @{ id = 'links';   title = 'Links and criteria';    file = '00-links-and-criteria.md' },
  @{ id = 'plan';    title = 'Test plan';             file = 'test-plan.md' },
  @{ id = 'cases';   title = 'Test cases';            file = 'test-cases.md' },
  @{ id = 'obs';     title = 'Observations';          file = 'observations.md' },
  @{ id = 'obs2';    title = 'Observations';          file = 'observations-and-recommendations.md' },
  @{ id = 'ques';    title = 'Questions and concerns'; file = 'questions-and-concerns.md' },
  @{ id = 'reg';     title = 'Regression';            file = 'regression-checklist.md' },
  @{ id = 'figma';   title = 'Figma comparison';      file = 'figma-comparison.md' },
  @{ id = 'lr';      title = 'LogRocket';             file = 'logrocket.md' },
  @{ id = 'evi';     title = 'Evidence index';        file = 'evidence-index.md' }
)
$n = 0
foreach ($x in $ExtraTabs) { $n++; $defs += @{ id = "x$n"; title = [IO.Path]::GetFileNameWithoutExtension($x); file = $x } }

$tabs = @()
foreach ($d in $defs) {
  $p = Join-Path $root $d.file
  if (Test-Path $p) {
    $tabs += [pscustomobject]@{ id = $d.id; title = $d.title; html = (ConvertMd (Get-Content $p -Encoding UTF8)) }
  }
}

# Payloads tab
$pdir = Join-Path $root 'payloads'
if (Test-Path $pdir) {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.AppendLine('<h1>Payloads</h1><p>POST these to <code class="c">https://internal-api-qa.ascensus.com/onboarding/api/investments</code>. Use a new unique 12-digit <code class="c">salesProposalId</code> each time (yyMMddHHmmss).</p>')
  foreach ($f in (Get-ChildItem $pdir -Filter *.json | Sort-Object Name)) {
    [void]$sb.AppendLine('<h3>' + (Enc $f.BaseName) + '</h3>')
    [void]$sb.AppendLine('<pre><button type="button" class="cp">Copy</button><code>' + (Enc (Get-Content $f.FullName -Raw -Encoding UTF8)) + '</code></pre>')
  }
  $tabs += [pscustomobject]@{ id = 'pay'; title = 'Payloads'; html = $sb.ToString() }
}

# Evidence tab
$edir = Join-Path $root 'evidence'
if (Test-Path $edir) {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.AppendLine('<h1>Evidence</h1><p class="note">Click an image to open it full size.</p>')
  $groups = Get-ChildItem $edir -Recurse -File | Where-Object { $_.Extension -match '^\.(png|jpg|jpeg|pdf)$' } | Group-Object { $_.DirectoryName } | Sort-Object Name
  foreach ($g in $groups) {
    $rel = $g.Name.Substring($root.Length).TrimStart('\') -replace '\\', '/'
    [void]$sb.AppendLine('<h2>' + (Enc $rel) + '</h2><div class="shots">')
    foreach ($f in ($g.Group | Sort-Object Name)) {
      $href = (($rel + '/' + $f.Name) -split '/' | ForEach-Object { [uri]::EscapeDataString($_) }) -join '/'
      if ($f.Extension -eq '.pdf') {
        [void]$sb.AppendLine('<figure><a href="' + $href + '" target="_blank">PDF: ' + (Enc $f.Name) + '</a></figure>')
      } else {
        [void]$sb.AppendLine('<figure><a href="' + $href + '" target="_blank"><img loading="lazy" src="' + $href + '" alt=""></a><figcaption>' + (Enc $f.Name) + '</figcaption></figure>')
      }
    }
    [void]$sb.AppendLine('</div>')
  }
  $tabs += [pscustomobject]@{ id = 'shots'; title = 'Screenshots'; html = $sb.ToString() }
}

$css = 'body{font-family:Segoe UI,Arial,sans-serif;margin:0;color:#1a1a1a;background:#f6f7f9;line-height:1.45}header.bar{position:sticky;top:0;background:#12324a;padding:0 14px;display:flex;flex-wrap:wrap;gap:4px;align-items:flex-end;z-index:5}header.bar .ttl{color:#fff;font-weight:600;font-size:13px;padding:10px 14px 10px 0;margin-right:6px;border-right:1px solid #3d5f7a}button.tb{background:#244a67;color:#dfeaf3;border:0;padding:9px 14px;font-size:14px;cursor:pointer;border-radius:6px 6px 0 0}button.tb:hover{background:#2f5d80}button.tb.on{background:#fff;color:#12324a;font-weight:600}main{max-width:1180px;margin:0 auto;padding:0 16px 80px}.tab{display:none;background:#fff;margin:16px 0;padding:6px 22px 22px;border-radius:8px;box-shadow:0 1px 3px rgba(0,0,0,.12)}.tab.on{display:block}h1{font-size:24px;border-bottom:3px solid #12324a;padding-bottom:6px}h2{font-size:19px;margin-top:26px;color:#12324a}h3{font-size:16px;margin-top:20px;color:#1f5f8b}.tw{overflow-x:auto}table{border-collapse:collapse;margin:8px 0;width:100%;font-size:14px}th,td{border:1px solid #cfd6dd;padding:5px 8px;vertical-align:top;text-align:left}th{background:#e6edf3}code.c{background:#eef3f7;border:1px solid #cdd8e1;border-radius:3px;padding:0 4px;cursor:copy;font-family:Consolas,monospace;font-size:13px;word-break:break-word}code.c:hover{background:#d6ecff}code.c.done,.cp.done{background:#c8f0c8}pre{background:#f5f7f9;border:1px solid #d5dce2;padding:10px;overflow:auto;border-radius:6px}pre code{font-family:Consolas,monospace;font-size:13px}button.cp{float:right;font-size:12px;cursor:pointer;margin-left:8px}ul.chk{list-style:none;padding-left:4px}input[type=checkbox]{transform:scale(1.25);margin-right:6px}label:has(input:checked){color:#6a6a6a;text-decoration:line-through}.note{font-size:13px;color:#555}.shots{display:flex;flex-wrap:wrap;gap:12px}.shots figure{margin:0;width:calc(50% - 8px);min-width:300px}.shots img{width:100%;border:1px solid #cfd6dd;border-radius:4px}.shots figcaption{font-size:12px;color:#444;margin-top:3px}#toast{position:fixed;bottom:18px;left:50%;transform:translateX(-50%);background:#222;color:#fff;padding:7px 16px;border-radius:6px;opacity:0;transition:opacity .2s;pointer-events:none}#toast.on{opacity:.95}@media print{header.bar,#toast{display:none}.tab{display:block;box-shadow:none}}'
$js = "var tabs=document.querySelectorAll('.tab'),btns=document.querySelectorAll('button.tb');function show(id){tabs.forEach(function(t){t.classList.toggle('on',t.id==='tab-'+id)});btns.forEach(function(b){b.classList.toggle('on',b.dataset.tab===id)});history.replaceState(null,'','#'+id)}btns.forEach(function(b){b.addEventListener('click',function(){show(b.dataset.tab)})});function toast(m){var t=document.getElementById('toast');t.textContent=m;t.classList.add('on');setTimeout(function(){t.classList.remove('on')},1100)}document.addEventListener('click',function(e){var c=e.target;if(c.classList.contains('c')){navigator.clipboard.writeText(c.textContent);c.classList.add('done');toast('Copied')}if(c.classList.contains('cp')){navigator.clipboard.writeText(c.parentElement.querySelector('code').innerText);c.classList.add('done');toast('Copied')}});show((location.hash||'#'+btns[0].dataset.tab).slice(1)||btns[0].dataset.tab);"

$out = New-Object System.Text.StringBuilder
[void]$out.AppendLine('<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>' + (Enc $Title) + '</title><meta name="viewport" content="width=device-width,initial-scale=1"><style>' + $css + '</style></head><body>')
[void]$out.AppendLine('<header class="bar"><span class="ttl">' + (Enc $Title) + '</span>' + (($tabs | ForEach-Object { '<button type="button" class="tb" data-tab="' + $_.id + '">' + (Enc $_.title) + '</button>' }) -join '') + '</header><main>')
[void]$out.AppendLine('<p class="note">Built ' + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ' from the files in this folder. Edit the markdown, then run scripts\Build-StoryHtml.ps1 again. No portal tokens are stored here.</p>')
foreach ($t in $tabs) { [void]$out.AppendLine('<div class="tab" id="tab-' + $t.id + '">' + $t.html + '</div>') }
[void]$out.AppendLine('</main><div id="toast"></div><script>' + $js + '</script></body></html>')
$dest = Join-Path $root 'story-report.html'
Set-Content $dest $out.ToString() -Encoding UTF8
"built $dest tabs: " + (($tabs | ForEach-Object { $_.title }) -join ', ')

