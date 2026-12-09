# Reads the non-CommandCenter sheets of Docs\Command Center - IST.xlsx and writes
# IstStudio\App_Data\command-center-reference.json (checklist rules, age-based models,
# model sets, satellite funds). The CommandCenter sheet itself is handled by tools\ExtractCc.
# Read only. Nothing is sent anywhere.
param([string]$Xlsx)
$ErrorActionPreference = 'Stop'
$istRoot = Split-Path $PSScriptRoot -Parent
if (-not $Xlsx) { $Xlsx = Join-Path $istRoot 'Docs\Command Center - IST.xlsx' }
$out = Join-Path $istRoot 'IstStudio\App_Data\command-center-reference.json'
if (-not (Test-Path $Xlsx)) { throw "Missing $Xlsx" }
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [IO.Compression.ZipFile]::OpenRead($Xlsx)
try {
  function Read-Xml($name) { $e = $z.GetEntry($name); $r = New-Object IO.StreamReader($e.Open()); try { [xml]$r.ReadToEnd() } finally { $r.Close() } }
  $sx = Read-Xml 'xl/sharedStrings.xml'
  $strs = @($sx.sst.si | ForEach-Object {
      if ($_.t -is [string]) { $_.t }
      elseif ($_.t -and $_.t.'#text') { $_.t.'#text' }
      elseif ($_.r) { (@($_.r | ForEach-Object { if ($_.t -is [string]) { $_.t } else { $_.t.'#text' } }) -join '') }
      else { '' } })
  $wb = Read-Xml 'xl/workbook.xml'
  $names = @{}; $i = 1; foreach ($s in $wb.workbook.sheets.sheet) { $names[$s.name] = $i; $i++ }

  function Col-Index([string]$ref) { $l = ($ref -replace '\d', ''); $n = 0; foreach ($ch in $l.ToCharArray()) { $n = $n * 26 + ([int]$ch - 64) }; $n - 1 }
  function Read-Sheet($n) {
    $s = Read-Xml "xl/worksheets/sheet$n.xml"
    $rows = @()
    foreach ($r in @($s.worksheet.sheetData.row)) {
      $cells = @{}
      foreach ($c in @($r.c)) {
        if ($null -eq $c.v -and $null -eq $c.is) { continue }
        $v = if ($c.t -eq 's') { $strs[[int]$c.v] } elseif ($c.t -eq 'inlineStr') { $c.is.t } else { [string]$c.v }
        $cells[(Col-Index $c.r)] = $v
      }
      $rows += , $cells
    }
    $rows
  }
  function Cell($row, $i) { if ($row.ContainsKey($i)) { [string]$row[$i] } else { '' } }

  # ---- Checklist_Procedures: a column or heading in A, a rule in B
  $check = Read-Sheet $names['Checklist_Procedures']
  $sections = @(); $cur = $null
  foreach ($r in $check) {
    $a = (Cell $r 0).Trim(); $b = (Cell $r 1).Trim()
    if (-not $a -and -not $b) { continue }
    if ($a -and -not $b -and $a -notmatch '^(No|Yes) should|^\d\)|^If |^Answer|^Yes |^No |^   ') {
      $cur = [ordered]@{ title = $a; items = @() }; $sections += $cur; continue
    }
    if (-not $cur) { $cur = [ordered]@{ title = 'Notes'; items = @() }; $sections += $cur }
    $cur.items += [ordered]@{ column = $a; rule = $b }
  }

  # ---- modelsAgeBased
  $age = Read-Sheet $names['modelsAgeBased']
  $ageRows = @(); foreach ($r in ($age | Select-Object -Skip 1)) { if (Cell $r 0) { $ageRows += [ordered]@{ fundListName = (Cell $r 0); modelID = (Cell $r 1); startYear = (Cell $r 2); endYear = (Cell $r 3); yearType = (Cell $r 4) } } }

  # ---- modelSets: summarise per fund list / model set / model
  $ms = Read-Sheet $names['modelSets']
  $sets = [ordered]@{}
  foreach ($r in ($ms | Select-Object -Skip 1)) {
    $fl = Cell $r 0; if (-not $fl) { continue }
    $key = $fl + '||' + (Cell $r 1)
    if (-not $sets.Contains($key)) { $sets[$key] = [ordered]@{ fundListName = $fl; modelSetName = (Cell $r 1); rebalance = (Cell $r 2); models = [ordered]@{} } }
    $mk = (Cell $r 3) + '|' + (Cell $r 4)
    $m = $sets[$key].models
    if (-not $m.Contains($mk)) { $m[$mk] = [ordered]@{ modelName = (Cell $r 3); modelID = (Cell $r 4); tickers = 0 } }
    $m[$mk].tickers++
  }
  $modelSets = @($sets.Values | ForEach-Object { [ordered]@{ fundListName = $_.fundListName; modelSetName = $_.modelSetName; rebalance = $_.rebalance; models = @($_.models.Values) } })

  # ---- satelliteFunds: group tickers per fund list
  $sat = Read-Sheet $names['satelliteFunds']
  $satMap = [ordered]@{}
  foreach ($r in ($sat | Select-Object -Skip 1)) { $fl = Cell $r 0; if (-not $fl) { continue }; if (-not $satMap.Contains($fl)) { $satMap[$fl] = @() }; $satMap[$fl] += (Cell $r 1) }
  $satRows = @($satMap.Keys | ForEach-Object { [ordered]@{ fundListName = $_; tickers = @($satMap[$_] | Select-Object -Unique) } })

  $result = [ordered]@{
    source = 'Docs/Command Center - IST.xlsx'
    extractedOn = (Get-Date).ToString('yyyy-MM-dd')
    note = 'Non-CommandCenter sheets. modelSets is summarised (ticker weights are not copied). The workbook says modelsAgeBased, modelSets and satelliteFunds instructions are still PENDING.'
    checklist = $sections
    modelsAgeBased = $ageRows
    modelSets = $modelSets
    satelliteFunds = $satRows
  }
  [IO.File]::WriteAllText($out, ($result | ConvertTo-Json -Depth 8), [Text.UTF8Encoding]::new($false))
  "Wrote $out"
  "checklist sections: $($sections.Count); age rows: $($ageRows.Count); model sets: $($modelSets.Count); satellite fund lists: $($satRows.Count)"
}
finally { $z.Dispose() }
