<#
.SYNOPSIS
  Story 882650. Builds the compare images used by the report (evidence\compare\*.png).
  Reads only local files in this folder. Never calls TFS or any app.
.NOTES
  PROD pages (3-PRODUCTION-*) hold real production data. They are never embedded as-is.
  MaskFilled() paints the filled-in values blue and keeps the checkboxes visible, and the
  unmasked PROD renders are deleted after the masked ones exist.
  Page renders come from tools\Render-Pdf.ps1 (Windows.Data.Pdf).
#>
param([switch]$ForceMask)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Add-Type -AssemblyName System.Drawing
Add-Type -ReferencedAssemblies System.Drawing -TypeDefinition (Get-Content (Join-Path $root '..\..\..\..\..\tools\QaImageTools.cs.txt') -Raw)
$LIB = Join-Path $root 'pdf-library'
$OUT = Join-Path $root 'evidence\compare'
New-Item -ItemType Directory -Force $OUT | Out-Null
function Hx($h) { [System.Drawing.ColorTranslator]::FromHtml($h) }

$FORMS = @{
  IK  = @{ dir = 'IK-Individual-k';      b = '1-REFERENCE-BEFORE_old-template-Rev-8-2023';  a = '2-REFERENCE-AFTER_new-template-Rev-9-2026'; p = '3-PRODUCTION-2026-12-03_old-template-merged'; q2 = '5-QA-RETEST2-IK-02_plan550172_email-signed';  q1 = '4-QA-RUN1-IK-01_plan550158_email-signed';  pp = 2 }
  GRP = @{ dir = 'GRP-Essentials-Group'; b = '1-REFERENCE-BEFORE_old-template-Rev-1-2020';  a = '2-REFERENCE-AFTER_new-template-Rev-9-2026'; p = '3-PRODUCTION-2026-12-03_old-template-merged'; q2 = '5-QA-RETEST2-GRP-02_plan550174_email-signed'; q1 = '4-QA-RUN1-GRP-01_plan550163_cliff-signed';  pp = 4 }
  RJ  = @{ dir = 'RJ-Raymond-James';     b = '1-REFERENCE-BEFORE_old-template-Rev-7-2023';  a = '2-REFERENCE-AFTER_new-template-Rev-9-2026'; p = '3-PRODUCTION-2026-12-03_old-template-merged'; q2 = '5-QA-RETEST2-RJ-02_plan550175_email-signed'; q1 = '4-QA-RUN1-RJ-01_plan550164_email-signed';  pp = 2 }
}
function PRen($form, $name, $page) { Join-Path $LIB "$($FORMS[$form].dir)\renders\$name-p$page.png" }
function PMsk($form, $page) { Join-Path $LIB "$($FORMS[$form].dir)\renders\$($FORMS[$form].p)-masked-p$page.png" }

# 1. masked PROD pages
foreach ($k in $FORMS.Keys) {
  for ($p = 1; $p -le $FORMS[$k].pp; $p++) {
    $o = PMsk $k $p
    if (-not (Test-Path $o) -or $ForceMask) { [QaImg]::MaskFilled((PRen $k $FORMS[$k].p $p), (PRen $k $FORMS[$k].b $p), $o, 230, 70) }
  }
}

$bar = @{ before = Hx '#475569'; after = Hx '#1d4ed8'; prod = Hx '#0f766e'; fail = Hx '#b91c1c'; pass = Hx '#15803d'; obs = Hx '#b45309' }
function Row($label, $img, $regions, $kind) {
  $r = New-Object QaImg+Row
  $r.Label = $label; $r.ImagePath = $img; $r.Regions = [int[][]]$regions; $r.Bar = $bar[$kind]; $r.Frame = $bar[$kind]; $r
}
function Strip($name, $title, $rows) {
  $list = New-Object 'System.Collections.Generic.List[QaImg+Row]'
  foreach ($x in $rows) { $list.Add($x) }
  try { [QaImg]::Strip((Join-Path $OUT "$name.png"), $title, $list, 1100) } catch { Write-Host "FAILED $name : $($_.Exception.Message)"; foreach ($x in $list) { Write-Host $x.ImagePath ($x.Regions | % { $_ -join '-' }) } }
}
# one strip: 4 rows BEFORE / AFTER / PROD / QA. $r = @{ b=@(pageN, regions..); a=..; p=..; q=..; qkind='fail'; qlabel=''; plabel='' }
function Make($name, $title, $form, $r) {
  $f = $FORMS[$form]
  $rows = @(
    (Row 'BEFORE  old template, blank (reference)'       (PRen $form $f.b $r.b[0]) $r.b[1] 'before'),
    (Row 'AFTER  new template from dev, blank (reference)' (PRen $form $f.a $r.a[0]) $r.a[1] 'after'),
    (Row ("PROD 2026-12-03  old template, merged. " + $r.plabel) (PMsk $form $r.p[0]) $r.p[1] 'prod'),
    (Row ("QA retest 2  " + $r.qlabel) (PRen $form $f.q2 $r.q[0]) $r.q[1] $r.qkind))
  Strip $name $title $rows
}

# ----- IK -----
Make 'strip-IK-option2' 'IK  Section B: Option 2 line (checkbox and %)' 'IK' @{
  b = @(1, @(,@(432,472))); a = @(1, @(,@(432,472))); p = @(1, @(,@(432,472))); q = @(1, @(,@(432,472)))
  plabel = 'Option 2 CHECKED, % filled'; qlabel = 'IK-02 plan 550172: % filled but Option 2 UNCHECKED = FAIL'; qkind = 'fail' }
Make 'strip-IK-sectionA' 'IK  Advisor Elections, A. Payment Information' 'IK' @{
  b = @(1, @(,@(640,800))); a = @(1, @(,@(640,800))); p = @(1, @(,@(640,800))); q = @(1, @(,@(640,800)))
  plabel = 'All 8 fields filled (values masked)'; qlabel = 'IK-02: all fields merged = PASS'; qkind = 'pass' }
Make 'strip-IK-signature' 'IK  Page 2: Advisor Name and Employer Name lines' 'IK' @{
  b = @(2, @(@(238,262),@(572,612))); a = @(2, @(@(238,262),@(572,612))); p = @(2, @(@(238,262),@(572,612))); q = @(2, @(@(238,262),@(572,612)))
  plabel = 'names filled (masked)'; qlabel = 'IK-02: names merged = PASS'; qkind = 'pass' }

# ----- RJ -----
Make 'strip-RJ-plan' 'Raymond James  Page 1: Plan Name and Plan ID' 'RJ' @{
  b = @(1, @(,@(80,110))); a = @(1, @(,@(80,110))); p = @(1, @(,@(80,110))); q = @(1, @(,@(80,110)))
  plabel = 'Plan Name and Plan ID filled (masked)'; qlabel = 'RJ-02 plan 550175: both BLANK = FAIL'; qkind = 'fail' }
Make 'strip-RJ-option2' 'Raymond James  Section B: Option 2 line (checkbox and %)' 'RJ' @{
  b = @(1, @(,@(328,376))); a = @(1, @(,@(274,322))); p = @(1, @(,@(328,376))); q = @(1, @(,@(274,322)))
  plabel = 'Option 2 CHECKED, % filled'; qlabel = 'RJ-02: Option 2 and % BLANK = FAIL'; qkind = 'fail' }
Make 'strip-RJ-sectionA' 'Raymond James  Advisor Elections, A. Payment Information' 'RJ' @{
  b = @(1, @(,@(594,768))); a = @(1, @(,@(470,640))); p = @(1, @(,@(594,768))); q = @(1, @(,@(470,640))); #
  plabel = 'All fields filled (values masked)'; qlabel = 'RJ-02: Section A all BLANK = FAIL'; qkind = 'fail' }
Make 'strip-RJ-3-38' 'Raymond James  Section B: 3(38) Investment Manager' 'RJ' @{
  b = @(1, @(,@(780,850))); a = @(1, @(,@(654,724))); p = @(1, @(,@(780,850))); q = @(1, @(,@(654,724)))
  plabel = '3(38) CHECKED'; qlabel = 'RJ-02: 3(38) CHECKED (static) = PASS'; qkind = 'pass' }
Make 'strip-RJ-signature' 'Raymond James  Page 2: Advisor Name and Employer Name lines' 'RJ' @{
  b = @(2, @(@(418,452),@(592,628))); a = @(2, @(@(404,440),@(580,614))); p = @(2, @(@(418,452),@(592,628))); q = @(2, @(@(404,440),@(580,614)))
  plabel = 'names filled (masked)'; qlabel = 'RJ-02: both name lines BLANK = FAIL'; qkind = 'fail' }

# ----- GRP -----
Make 'strip-GRP-plan' 'Essentials Group  Page 1: Plan Name and Plan ID' 'GRP' @{
  b = @(1, @(,@(80,110))); a = @(1, @(,@(80,110))); p = @(1, @(,@(80,110))); q = @(1, @(,@(80,110)))
  plabel = 'Plan Name and Plan ID filled (masked)'; qlabel = 'GRP-02 plan 550174: both BLANK = FAIL'; qkind = 'fail' }
Make 'strip-GRP-option2' 'Essentials Group  Section B: Option 2 line (checkbox and %)' 'GRP' @{
  b = @(1, @(,@(582,790))); a = @(1, @(,@(510,730))); p = @(1, @(,@(582,790))); q = @(1, @(,@(510,730)))
  plabel = 'Option 2 CHECKED, % filled, Pro Rata CHECKED'; qlabel = 'GRP-02: Option 2 and % BLANK = FAIL'; qkind = 'fail' }
Make 'strip-GRP-sectionA' 'Essentials Group  Advisor Elections, A. Payment Information' 'GRP' @{
  b = @(2, @(,@(474,652))); a = @(1, @(,@(684,884))); p = @(2, @(,@(474,652))); q = @(1, @(,@(684,884)))
  plabel = 'All fields filled (values masked)'; qlabel = 'GRP-02: Section A all BLANK = FAIL'; qkind = 'fail' }
Make 'strip-GRP-signature' 'Essentials Group  Signature page: Advisor Name and Employer Name lines' 'GRP' @{
  b = @(4, @(@(478,516),@(648,686))); a = @(3, @(@(468,506),@(636,674))); p = @(4, @(@(478,516),@(648,686))); q = @(3, @(@(468,506),@(636,674)))
  plabel = 'names filled (masked)'; qlabel = 'GRP-02: both name lines BLANK = FAIL'; qkind = 'fail' }

# ----- full-page pairs: BEFORE vs AFTER (all pages), PROD (masked) vs QA retest 2 -----
foreach ($k in $FORMS.Keys) {
  $f = $FORMS[$k]; $n = [Math]::Max($f.pp, 3); if ($k -ne 'GRP') { $n = 2 }
  for ($p = 1; $p -le $n; $p++) {
    $bi = PRen $k $f.b $p; $ai = PRen $k $f.a $p
    $bI = if (Test-Path $bi) { $bi } else { $null }; $aI = if (Test-Path $ai) { $ai } else { $null }
    [QaImg]::Pair((Join-Path $OUT "pair-$k-before-vs-after-p$p.png"), "$k  page $p   BEFORE (old) vs AFTER (new)", [string[]]@('BEFORE  reference/before', 'AFTER  reference/after'), [string[]]@($bI, $aI), [System.Drawing.Color[]]@($bar.before, $bar.after), 900)
  }
  $np = $f.pp
  for ($p = 1; $p -le $np; $p++) {
    $pi = PMsk $k $p; $qi = PRen $k $f.q2 $p
    $qI = if (Test-Path $qi) { $qi } else { $null }
    [QaImg]::Pair((Join-Path $OUT "pair-$k-prod-vs-qa-p$p.png"), "$k  page $p   PROD 2026-12-03 (masked) vs QA retest 2", [string[]]@('PROD 2026-12-03  merged (values masked)', 'QA retest 2  email-signed PDF'), [string[]]@($pi, $qI), [System.Drawing.Color[]]@($bar.prod, $bar.fail), 900)
  }
}

# unmasked PROD renders are not kept
Get-ChildItem $LIB -Recurse -Filter '3-PRODUCTION-*-p?.png' | Where-Object { $_.Name -notlike '*-masked-*' } | Remove-Item -Force
"images done: " + (Get-ChildItem $OUT -Filter *.png).Count






