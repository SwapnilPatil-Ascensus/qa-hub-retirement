<#
.SYNOPSIS
  Shared report library for QA story reports (DOE, IST). Dot-source it, build a model, call Write-QaReport.
  One model gives two outputs:
    - interactive HTML  : story header on top, one tab per product/form, section menu inside each tab
    - print HTML        : flat, all tabs one after another, no script. Convert-QaHtmlToDocx turns it into .docx
  Local only. Never calls TFS or any app.

.EXAMPLE
  . C:\Development\workspace\qa-hub\templates\QaReport.ps1
  $model = @{ Title=...; Subtitle=...; Badges=@(@{t='...';c='fail'}); Header='<html>'; Tabs=@(@{Id='IK';Title='...';Sections=@(@{Id='s1';Title='...';Html='...'})}); Footer='<html>' }
  Write-QaReport -Model $model -Dir $storyDir -Name '882650-QA-Report'   # writes .html, and .docx if -Docx
#>

$script:Colors = @{
  pass = @{ bg = '#dcfce7'; fg = '#166534' }
  fail = @{ bg = '#fee2e2'; fg = '#991b1b' }
  obs  = @{ bg = '#fef3c7'; fg = '#92400e' }
  nr   = @{ bg = '#e5e7eb'; fg = '#374151' }
  info = @{ bg = '#dbeafe'; fg = '#1e3a8a' }
  new  = @{ bg = '#dcfce7'; fg = '#166534' }
  old  = @{ bg = '#e2e8f0'; fg = '#334155' }
  prod = @{ bg = '#ccfbf1'; fg = '#115e59' }
  warn = @{ bg = '#fef3c7'; fg = '#92400e' }
}
$script:Print = $false

function Esc([string]$s) { if ($null -eq $s) { return '' }; [System.Net.WebUtility]::HtmlEncode($s) }

# inline markup: **bold**  `code`  [[copy:text]] = click-to-copy chip
function Fmt([string]$s) {
  if ($null -eq $s) { return '' }
  $e = Esc $s
  $e = $e.Replace('{X}', [string][char]0x2612).Replace('{O}', [string][char]0x2610).Replace('-&gt;', [string][char]0x2192)
  $e = [regex]::Replace($e, '\*\*(.+?)\*\*', '<b>$1</b>')
  $e = [regex]::Replace($e, '\[\[copy:(.+?)\]\]', { param($m) Chip ([System.Net.WebUtility]::HtmlDecode($m.Groups[1].Value)) })
  $e = [regex]::Replace($e, '`(.+?)`', '<code>$1</code>')
  $e
}
function Chip([string]$t) {
  $x = Esc $t
  if ($script:Print) { return "<code>$x</code>" }
  "<span class=`"chip`" title=`"Click to copy`">$x</span>"
}
function Link([string]$text, [string]$url) { "<a href=`"$(Esc $url)`">$(Fmt $text)</a>" }

# cell: string, or @{ t='text'; s='pass|fail|obs|nr|info'; raw=$true to skip Fmt }
function Cell($c, [bool]$header = $false) {
  if ($header) { return "<th bgcolor=`"#0f2942`" style=`"background:#0f2942;color:#ffffff;border:1px solid #94a3b8;padding:4px 6px;text-align:left;font-size:9.5pt`">$(Fmt ([string]$c))</th>" }
  $text = $c; $style = $null; $raw = $false; $span = 1
  if ($c -is [hashtable]) { $text = $c.t; $style = $c.s; $raw = [bool]$c.raw; if ($c.span) { $span = $c.span } }
  $inner = if ($raw) { [string]$text } else { (Fmt ([string]$text)) -replace "`n", '<br>' }
  $attr = ''
  $st = 'border:1px solid #cbd5e1;padding:4px 6px;vertical-align:top;font-size:9.5pt;'
  if ($style) { $k = $script:Colors[$style]; $attr = " bgcolor=`"$($k.bg)`""; $st += "background:$($k.bg);color:$($k.fg);font-weight:bold;" }
  if ($span -gt 1) { $attr += " colspan=`"$span`"" }
  "<td$attr style=`"$st`">$inner</td>"
}
function Tbl($headers, $rows, [string]$widths = '') {
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append('<table border="1" cellspacing="0" cellpadding="4" width="100%" style="border-collapse:collapse;border:1px solid #94a3b8;width:100%;margin:6px 0 12px 0">')
  if ($widths) { [void]$sb.Append('<colgroup>'); foreach ($w in $widths.Split(',')) { [void]$sb.Append("<col width=`"$w`">") }; [void]$sb.Append('</colgroup>') }
  if ($headers) { [void]$sb.Append('<tr>'); foreach ($h in $headers) { [void]$sb.Append((Cell $h $true)) }; [void]$sb.Append('</tr>') }
  foreach ($r in $rows) { [void]$sb.Append('<tr>'); foreach ($c in $r) { [void]$sb.Append((Cell $c)) }; [void]$sb.Append('</tr>') }
  [void]$sb.Append('</table>')
  $sb.ToString()
}
function Callout([string]$kind, [string]$html) {
  $html = $html.Replace('{X}', [string][char]0x2612).Replace('{O}', [string][char]0x2610)
  $html = [regex]::Replace([regex]::Replace($html, '\*\*(.+?)\*\*', '<b>$1</b>'), '`(.+?)`', '<code>$1</code>')
  $k = $script:Colors[$kind]; $bd = @{ pass = '#16a34a'; fail = '#dc2626'; obs = '#d97706'; warn = '#d97706'; info = '#2563eb'; nr = '#6b7280'; prod = '#0d9488'; old = '#64748b'; new = '#16a34a' }[$kind]
  "<table border=`"0`" cellspacing=`"0`" cellpadding=`"8`" width=`"100%`" style=`"width:100%;margin:6px 0 10px 0;border-left:6px solid $bd;background:$($k.bg)`"><tr><td bgcolor=`"$($k.bg)`" style=`"background:$($k.bg);border-left:6px solid $bd;font-size:10pt;color:#111827`">$html</td></tr></table>"
}
function Para([string]$t) { "<p style=`"margin:4px 0 8px 0;font-size:10pt`">$(Fmt $t)</p>" }
function H3([string]$t) { "<h3 style=`"color:#0f2942;font-size:12pt;margin:14px 0 4px 0`">$(Fmt $t)</h3>" }
function LiInner($item) {
  if ($item -is [hashtable]) {
    if ($item.raw) { return [string]$item.t }
    return (Fmt ([string]$item.t))
  }
  Fmt ([string]$item)
}
function Bullets($items) { '<ul style="margin:2px 0 8px 0;font-size:10pt">' + (($items | ForEach-Object { "<li style=`"margin-bottom:3px`">$(LiInner $_)</li>" }) -join '') + '</ul>' }
function Numbered($items) { '<ol style="margin:2px 0 8px 0;font-size:10pt">' + (($items | ForEach-Object { "<li style=`"margin-bottom:3px`">$(LiInner $_)</li>" }) -join '') + '</ol>' }
# ROLL TO PRO checklist: interactive HTML checkboxes + status, persisted in localStorage (browser only).
# $items = @(@{ Id='c1'; Label='Case 1 …' }, …). $storageKey = story id e.g. '902002'.
function RollToProChecklist([string]$storageKey, $items) {
  if ($script:Print) {
    $rows = foreach ($it in $items) { @((Fmt $it.Label), '☐ Not run') }
    return (Tbl @('Check','PRO status') $rows)
  }
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append("<div class=`"rtp`" data-rtp-key=`"$(Esc $storageKey)`"><p style=`"font-size:9.5pt;color:#475569;margin:0 0 8px 0`">Tick each row when done. Status is saved in this browser (localStorage) — reopen the HTML report to see what you marked.</p>")
  [void]$sb.Append('<table border="1" cellspacing="0" cellpadding="4" width="100%" style="border-collapse:collapse;border:1px solid #94a3b8;width:100%;margin:6px 0 12px 0"><tr><th bgcolor="#0f2942" style="background:#0f2942;color:#fff;border:1px solid #8aa0b8;padding:4px 6px;text-align:left;font-size:9.5pt;width:8%">Done</th><th bgcolor="#0f2942" style="background:#0f2942;color:#fff;border:1px solid #8aa0b8;padding:4px 6px;text-align:left;font-size:9.5pt">Check</th><th bgcolor="#0f2942" style="background:#0f2942;color:#fff;border:1px solid #8aa0b8;padding:4px 6px;text-align:left;font-size:9.5pt;width:22%">PRO status</th></tr>')
  foreach ($it in $items) {
    $id = [string]$it.Id
    $lab = Fmt ([string]$it.Label)
    [void]$sb.Append("<tr><td style=`"border:1px solid #cbd5e1;padding:6px;text-align:center;vertical-align:middle`"><input type=`"checkbox`" data-rtp=`"$id`" aria-label=`"Done: $lab`" style=`"width:18px;height:18px;cursor:pointer`"></td><td style=`"border:1px solid #cbd5e1;padding:6px;vertical-align:middle;font-size:9.5pt`">$lab</td><td style=`"border:1px solid #cbd5e1;padding:4px;vertical-align:middle`"><select data-rtp-status=`"$id`" style=`"font:inherit;width:100%;padding:4px;cursor:pointer`"><option value=`"Not run`">Not run</option><option value=`"In progress`">In progress</option><option value=`"Pass`">Pass</option><option value=`"Fail`">Fail</option><option value=`"Blocked`">Blocked</option></select></td></tr>")
  }
  [void]$sb.Append('</table><p style="font-size:9pt;color:#64748b;margin:0">Tip: set status to <b>Pass</b> (or Fail/Blocked) and leave the box checked when that PRO step is finished.</p></div>')
  $sb.ToString()
}
Add-Type -AssemblyName System.Drawing
function ImgH([string]$path, [int]$width) {
  try { $full = Join-Path (Get-Location).Path $path; if (-not (Test-Path $full)) { return '' }
    $im = [System.Drawing.Image]::FromFile($full); $h = [int][Math]::Round($width * $im.Height / $im.Width); $im.Dispose(); " height=`"$h`"" } catch { '' }
}
# figure: image with the caption UNDER it, and the file path
function Fig([string]$path, [string]$caption, [int]$width = 700) {
  $p = $path -replace '\\', '/'
  $cls = if ($script:Print) { '' } else { ' class="zoom"' }
  "<table border=`"0`" cellspacing=`"0`" cellpadding=`"2`" width=`"100%`" style=`"width:100%;margin:6px 0 12px 0`"><tr><td align=`"center`"><img$cls src=`"$(Esc $p)`" width=`"$width`"$(ImgH $p $width) style=`"border:1px solid #cbd5e1`"></td></tr><tr><td align=`"center`" style=`"font-size:9pt;color:#334155`"><i>$(Fmt $caption)</i><br><span style=`"font-size:8.5pt;color:#64748b`">File: <code>$(Esc $p)</code></span></td></tr></table>"
}
function FigGrid($figs, [int]$cols = 2, [int]$width = 360) {
  # figs = @(@{p='';c=''}, ...) laid out in a table, caption under every image
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append('<table border="0" cellspacing="6" cellpadding="2" width="100%" style="width:100%">')
  for ($i = 0; $i -lt $figs.Count; $i += $cols) {
    [void]$sb.Append('<tr>')
    for ($j = 0; $j -lt $cols; $j++) {
      if ($i + $j -lt $figs.Count) {
        $f = $figs[$i + $j]; $p = $f.p -replace '\\', '/'
        $cls = if ($script:Print) { '' } else { ' class="zoom"' }
        [void]$sb.Append("<td valign=`"top`" width=`"$([int](100 / $cols))%`" style=`"border:1px solid #cbd5e1;padding:4px;vertical-align:top`"><img$cls src=`"$(Esc $p)`" width=`"$width`"$(ImgH $p $width)><br><span style=`"font-size:9pt;color:#334155`"><i>$(Fmt $f.c)</i></span><br><span style=`"font-size:8pt;color:#64748b`">File: <code>$(Esc $p)</code></span></td>")
      } else { [void]$sb.Append('<td></td>') }
    }
    [void]$sb.Append('</tr>')
  }
  [void]$sb.Append('</table>')
  $sb.ToString()
}

$script:Css = @'
body { font-family: "Segoe UI", Calibri, Arial, sans-serif; color:#111827; margin:0; background:#f3f4f6; font-size:10pt; line-height:1.4 }
.wrap { max-width: 1280px; margin: 0 auto; padding: 14px 18px 40px }
.hero { background:#0f2942; color:#fff; padding:14px 18px; border-radius:8px; margin-bottom:12px }
.hero h1 { margin:0 0 4px 0; font-size:20px }
.hero .sub { color:#cbd5e1; font-size:12.5px }
.badge { display:inline-block; padding:3px 10px; border-radius:12px; font-size:11.5px; font-weight:700; margin:6px 6px 0 0; color:#fff }
.b-fail{background:#dc2626}.b-pass{background:#15803d}.b-obs{background:#d97706}.b-info{background:#2563eb}.b-nr{background:#6b7280}.b-warn{background:#d97706}
.rtp input[type=checkbox]{accent-color:#15803d}
.rtp select{border:1px solid #94a3b8;border-radius:4px;background:#fff}
.card { background:#fff; border:1px solid #d1d5db; border-radius:8px; padding:12px 16px; margin-bottom:14px }
.card h2, .sec h2 { font-size:16px; color:#0f2942; border-bottom:2px solid #e5e7eb; padding-bottom:4px; margin:0 0 8px 0 }
.tabs { position:sticky; top:0; z-index:50; background:#f3f4f6; padding:6px 0; display:flex; gap:6px }
.tabbtn { cursor:pointer; padding:9px 18px; border:1px solid #94a3b8; border-bottom:3px solid transparent; background:#e2e8f0; color:#0f2942; border-radius:8px 8px 0 0; font-weight:700; font-size:13.5px }
.tabbtn.active { background:#fff; border-bottom:3px solid #1d4ed8; color:#1d4ed8 }
.tab { display:none; background:#fff; border:1px solid #d1d5db; border-radius:0 8px 8px 8px; padding:12px 16px }
.tab.active { display:block }
.menu { position:sticky; top:46px; z-index:40; background:#eef2ff; border:1px solid #c7d2fe; border-radius:6px; padding:8px 10px; margin-bottom:12px; font-size:12px; display:flex; flex-wrap:wrap; align-items:center; gap:6px 10px; max-width:100%; box-sizing:border-box }
.menu b { flex:0 0 auto; margin-right:2px }
.menu a { margin:0; white-space:normal; line-height:1.35; max-width:100% }
.sec { margin-bottom:22px; scroll-margin-top: 100px }
.sec h2 { overflow-wrap:anywhere }
a { color:#1d4ed8; font-weight:600; text-decoration:none } a:hover { text-decoration:underline }
code { background:#f1f5f9; border:1px solid #e2e8f0; border-radius:3px; padding:0 3px; font-family:Consolas, monospace; font-size:9.5pt }
.chip { display:inline-block; background:#eff6ff; border:1px solid #bfdbfe; color:#1e3a8a; border-radius:4px; padding:1px 6px; font-family:Consolas, monospace; font-size:9.5pt; cursor:pointer; white-space:nowrap; margin:1px 2px 1px 0; vertical-align:baseline; max-width:100%; overflow-wrap:anywhere }
.chip:hover { background:#dbeafe } .chip.copied { background:#dcfce7; border-color:#22c55e }
.chiprow { display:flex; flex-wrap:wrap; align-items:center; gap:4px 6px; line-height:1.55; max-width:100% }
.chiprow .chip { margin:0 }
.chiprow .sep { color:#64748b; font-size:9pt }
table { table-layout:auto; max-width:100% }
td, th { overflow-wrap:anywhere; word-break:break-word }
img { max-width:100%; height:auto } img.zoom { cursor: zoom-in }
#lb { display:none; position:fixed; inset:0; background:rgba(0,0,0,.88); z-index:9999; align-items:center; justify-content:center; padding:16px }
#lb img { max-width:97vw; max-height:95vh }
details.card summary { cursor:pointer; font-weight:700; color:#0f2942; font-size:15px }
@media print { .tabs, .menu { display:none } .tab { display:block !important; page-break-before:always } }
'@
$script:Js = @'
function activate(id){document.querySelectorAll('.tab').forEach(t=>t.classList.toggle('active',t.id==='tab-'+id));document.querySelectorAll('.tabbtn').forEach(b=>b.classList.toggle('active',b.dataset.tab===id));}
function fromHash(){var h=location.hash.slice(1);if(!h)return false;var el=document.getElementById(h);if(!el)return false;var t=el.closest('.tab');if(t){activate(t.id.slice(4));el.scrollIntoView();return true}return false}
document.querySelectorAll('.tabbtn').forEach(b=>b.addEventListener('click',()=>{activate(b.dataset.tab);history.replaceState(null,'','#tab-'+b.dataset.tab);window.scrollTo(0,document.querySelector('.tabs').offsetTop-4)}));
window.addEventListener('hashchange',fromHash);
if(!fromHash()){var first=document.querySelector('.tabbtn');if(first)activate(first.dataset.tab)}
document.querySelectorAll('.chip').forEach(c=>c.addEventListener('click',()=>{navigator.clipboard.writeText(c.textContent.trim());c.classList.add('copied');setTimeout(()=>c.classList.remove('copied'),1000)}));
document.querySelectorAll('.copyall').forEach(c=>c.addEventListener('click',()=>{navigator.clipboard.writeText(c.dataset.copy);c.classList.add('copied');setTimeout(()=>c.classList.remove('copied'),1000)}));
document.querySelectorAll('img.zoom').forEach(i=>i.addEventListener('click',()=>{document.getElementById('lbi').src=i.src;document.getElementById('lb').style.display='flex'}));
document.querySelectorAll('[data-rtp-key]').forEach(function(box){
  var key='qa-hub-roll-to-pro-'+box.getAttribute('data-rtp-key');
  var store={}; try{store=JSON.parse(localStorage.getItem(key)||'{}')}catch(e){}
  function paint(id){
    var row=store[id]||{};
    var cb=box.querySelector('input[data-rtp="'+id+'"]');
    var sel=box.querySelector('select[data-rtp-status="'+id+'"]');
    if(cb) cb.checked=!!row.done;
    if(sel&&row.status) sel.value=row.status;
  }
  function save(id){
    var cb=box.querySelector('input[data-rtp="'+id+'"]');
    var sel=box.querySelector('select[data-rtp-status="'+id+'"]');
    store[id]={done:!!(cb&&cb.checked),status:sel?sel.value:(cb&&cb.checked?'Pass':'Not run'),at:new Date().toISOString()};
    try{localStorage.setItem(key,JSON.stringify(store))}catch(e){}
  }
  box.querySelectorAll('input[data-rtp]').forEach(function(cb){
    var id=cb.getAttribute('data-rtp'); paint(id);
    cb.addEventListener('change',function(){ if(cb.checked){var sel=box.querySelector('select[data-rtp-status="'+id+'"]'); if(sel&&sel.value==='Not run') sel.value='Pass'; } save(id); });
  });
  box.querySelectorAll('select[data-rtp-status]').forEach(function(sel){
    var id=sel.getAttribute('data-rtp-status'); paint(id);
    sel.addEventListener('change',function(){ var cb=box.querySelector('input[data-rtp="'+id+'"]'); if(cb&&(sel.value==='Pass'||sel.value==='Fail'||sel.value==='Blocked')) cb.checked=true; if(sel.value==='Not run'&&cb) cb.checked=false; save(id); });
  });
});
'@

function Build-Page($Model, [bool]$Print) {
  $script:Print = $Print
  $sb = New-Object System.Text.StringBuilder
  $css = if ($Print) { 'body{font-family:Calibri,Arial,sans-serif;font-size:10pt;color:#111827} a{color:#1d4ed8} code{font-family:Consolas;font-size:9pt;background:#f1f5f9} h1,h2,h3{font-family:Calibri,Arial,sans-serif}' } else { $script:Css }
  [void]$sb.Append("<!DOCTYPE html><html lang=`"en`"><head><meta charset=`"utf-8`"><meta http-equiv=`"Content-Type`" content=`"text/html; charset=utf-8`"><meta name=`"viewport`" content=`"width=device-width, initial-scale=1`"><title>$(Esc $Model.Title)</title><style>$css</style></head><body><div class=`"wrap`">")
  # hero
  $badges = ($Model.Badges | ForEach-Object { if ($Print) { $k = $script:Colors[$_.c]; "<span style=`"background:$($k.bg);color:$($k.fg);font-weight:bold;border:1px solid $($k.fg);padding:2px 6px`">&nbsp;$(Esc $_.t)&nbsp;</span> " } else { "<span class=`"badge b-$($_.c)`">$(Esc $_.t)</span>" } }) -join ''
  if ($Print) {
    [void]$sb.Append("<table width=`"100%`" cellpadding=`"10`" cellspacing=`"0`" style=`"width:100%`"><tr><td bgcolor=`"#0f2942`" style=`"background:#0f2942;color:#ffffff`"><p style=`"font-size:18pt;font-weight:bold;color:#ffffff;margin:0`">$(Esc $Model.Title)</p><p style=`"font-size:10pt;color:#cbd5e1;margin:2px 0 6px 0`">$(Esc $Model.Subtitle)</p><p style=`"margin:0`">$badges</p></td></tr></table>")
  } else {
    [void]$sb.Append("<div class=`"hero`"><h1>$(Esc $Model.Title)</h1><div class=`"sub`">$(Esc $Model.Subtitle)</div><div>$badges</div></div>")
  }
  # common header
  if ($Print) { [void]$sb.Append($Model.Header) } else { [void]$sb.Append("<div class=`"card`">$($Model.Header)</div>") }
  # tabs
  if (-not $Print) {
    [void]$sb.Append('<div class="tabs">')
    foreach ($t in $Model.Tabs) { [void]$sb.Append("<div class=`"tabbtn`" data-tab=`"$($t.Id)`">$(Esc $t.Title)</div>") }
    [void]$sb.Append('</div>')
  }
  foreach ($t in $Model.Tabs) {
    if ($Print) { [void]$sb.Append("<h1 style=`"page-break-before:always;color:#ffffff;background:#1d4ed8;font-size:16pt;padding:4px 8px;margin:0 0 8px 0`">$(Esc $t.Title)</h1>") }
    else {
      [void]$sb.Append("<div class=`"tab`" id=`"tab-$($t.Id)`">")
      $menu = ($t.Sections | ForEach-Object { "<a href=`"#$($t.Id)-$($_.Id)`">$(Esc $_.Title)</a>" }) -join ''
      [void]$sb.Append("<div class=`"menu`"><b>Sections:</b> $menu</div>")
    }
    foreach ($s in $t.Sections) {
      if ($Print) { [void]$sb.Append("<h2 style=`"font-size:13.5pt;color:#0f2942;border-bottom:2px solid #94a3b8;margin:14px 0 4px 0`">$(Esc $s.Title)</h2>$($s.Html)") }
      else { [void]$sb.Append("<div class=`"sec`" id=`"$($t.Id)-$($s.Id)`"><h2>$(Esc $s.Title)</h2>$($s.Html)</div>") }
    }
    if (-not $Print) { [void]$sb.Append('</div>') }
  }
  # footer
  if ($Model.Footer) { if ($Print) { [void]$sb.Append($Model.Footer) } else { [void]$sb.Append($Model.Footer) } }
  [void]$sb.Append('</div>')
  if (-not $Print) { [void]$sb.Append("<div id=`"lb`" onclick=`"this.style.display='none'`"><img id=`"lbi`" src=`"`"></div><script>$($script:Js)</script>") }
  [void]$sb.Append('</body></html>')
  $out = $sb.ToString()
  if ($Print) { $out = [regex]::Replace($out, '<span class="chip\"[^>]*>(.*?)</span>', '<code>$1</code>'); $out = $out.Replace('<img class="zoom"', '<img') }
  $out
}

function Set-WordFooter($hf, [string]$leftText, [double]$rightPos) {
  $r = $hf.Range
  $r.Text = ""
  $r.Font.Name = 'Calibri'
  $r.Font.Size = 8.5
  $r.Font.Color = 6579300
  $r.ParagraphFormat.TabStops.ClearAll() | Out-Null
  $r.ParagraphFormat.TabStops.Add($rightPos, 2) | Out-Null
  $r.InsertAfter("$leftText`tPage ")
  $pos = $hf.Range.End - 1
  $rp = $hf.Range; $rp.SetRange($pos, $pos)
  $null = $hf.Range.Document.Fields.Add($rp, 33, "", $false)
  $pos = $hf.Range.End - 1
  $ra = $hf.Range; $ra.SetRange($pos, $pos)
  $ra.InsertAfter(" of ")
  $pos = $hf.Range.End - 1
  $rn = $hf.Range; $rn.SetRange($pos, $pos)
  $null = $hf.Range.Document.Fields.Add($rn, 26, "", $false)
  $hf.Range.Fields.Update() | Out-Null
}

function Convert-QaHtmlToDocx([string]$HtmlPath, [string]$DocxPath, [double]$MarginInches = 0.5, [string]$HeaderTitle = '', [string]$HeaderRight = 'QA Only (Non-PROD)') {
  $word = New-Object -ComObject Word.Application
  $word.Visible = $false; $word.DisplayAlerts = 0
  try {
    $doc = $word.Documents.Open($HtmlPath, $false, $true, $false)
    $doc.ActiveWindow.View.Type = 3
    $pt = $MarginInches * 72
    $dateStr = (Get-Date).ToString('yyyy-MM-dd')
    foreach ($sec in $doc.Sections) {
      $ps = $sec.PageSetup
      $ps.LeftMargin = $pt; $ps.RightMargin = $pt; $ps.TopMargin = 48; $ps.BottomMargin = 48
      $ps.HeaderDistance = 20; $ps.FooterDistance = 20
      $ps.DifferentFirstPageHeaderFooter = -1
      $ps.OddAndEvenPagesHeaderFooter = 0
      $rightPos = $ps.PageWidth - $ps.LeftMargin - $ps.RightMargin
      # Primary header (Pages 2+): story title left, QA environment note right
      $hdr = $sec.Headers.Item(1)
      $hdr.LinkToPrevious = $false
      $hr = $hdr.Range
      $hr.Text = ""
      $hr.Font.Name = 'Calibri'; $hr.Font.Size = 8.5; $hr.Font.Color = 6579300
      $hr.ParagraphFormat.TabStops.ClearAll() | Out-Null
      $hr.ParagraphFormat.TabStops.Add($rightPos, 2) | Out-Null
      $titleShort = if ($HeaderTitle.Length -gt 78) { $HeaderTitle.Substring(0, 75) + '...' } else { $HeaderTitle }
      $hr.Text = "$titleShort`t$HeaderRight"
      try {
        $b = $hr.ParagraphFormat.Borders.Item(-3) # wdBorderBottom
        $b.LineStyle = 1; $b.LineWidth = 4; $b.Color = 13421772
      } catch { }
      # Footers on FirstPage (Item 2) and Primary (Item 1): Generated date + Page X of Y
      $leftFoot = "QA Report · Generated $dateStr · Internal QA Use Only"
      $sec.Footers.Item(1).LinkToPrevious = $false
      Set-WordFooter $sec.Footers.Item(1) $leftFoot $rightPos
      Set-WordFooter $sec.Footers.Item(2) $leftFoot $rightPos
    }
    # make sure pictures live inside the file
    foreach ($s in @($doc.InlineShapes)) { try { if ($s.Type -eq 4 -or $s.Type -eq 3) { $s.LinkFormat.SavePictureWithDocument = $true; $s.LinkFormat.BreakLink() } } catch { } }
    foreach ($s in @($doc.Shapes)) { try { if ($s.Type -eq 11) { $s.LinkFormat.BreakLink() } } catch { } }
    $doc.Fields.Update() | Out-Null
    $doc.SaveAs2([ref]$DocxPath, [ref]16)
    $doc.Close([ref]0)
  } finally { try { $word.Quit([ref]0) } catch { try { $word.Quit() } catch { } }; [System.Runtime.InteropServices.Marshal]::ReleaseComObject($word) | Out-Null }
}

function Write-QaReport($Model, [string]$Dir, [string]$Name, [switch]$Docx) {
  $html = Build-Page $Model $false
  $out = Join-Path $Dir "$Name.html"
  [IO.File]::WriteAllText($out, $html, (New-Object System.Text.UTF8Encoding($true)))
  "wrote $out"
  if ($Docx) {
    $printHtml = Join-Path $Dir "$Name.print.tmp.html"
    [IO.File]::WriteAllText($printHtml, (Build-Page $Model $true), (New-Object System.Text.UTF8Encoding($true)))
    $docxPath = Join-Path $Dir "$Name.docx"
    $hdrTitle = if ($Model.DocxHeader) { [string]$Model.DocxHeader } else { [string]$Model.Title }
    $hdrRight = if ($Model.DocxHeaderRight) { [string]$Model.DocxHeaderRight } else { 'QA Only (Non-PROD)' }
    Convert-QaHtmlToDocx -HtmlPath $printHtml -DocxPath $docxPath -HeaderTitle $hdrTitle -HeaderRight $hdrRight
    Remove-Item $printHtml -Force
    "wrote $docxPath ($([int]((Get-Item $docxPath).Length/1KB)) KB)"
  }
}
