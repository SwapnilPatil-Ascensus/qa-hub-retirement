# Lists Command Center rows by modelExperience (read only). Output: model-command-center-rows.txt next to this script.
$j = Get-Content 'C:\Development\workspace\qa-hub\products\ist\IstStudio\App_Data\command-center.json' -Raw | ConvertFrom-Json
$rows = @($j.rows)
if (-not $rows) { $rows = @($j) }
$out = New-Object System.Collections.Generic.List[string]
$out.Add("Total rows: $($rows.Count)")
foreach ($g in ($rows | Group-Object modelExperience)) { $out.Add("modelExperience '$($g.Name)': $($g.Count) rows") }
foreach ($m in 'Custom','Fixed','PickOne') {
  $out.Add("")
  $out.Add("=== modelExperience = $m")
  $groups = $rows | Where-Object { $_.modelExperience -eq $m } | Group-Object productName,channel,advisorCompensationModel,fiduciaryServiceType,fiduciaryServiceProvider,managedAccountProvider,planType
  foreach ($grp in $groups) {
    $f = $grp.Group[0]
    $ids = ($grp.Group | ForEach-Object { [int]$_.id } | Sort-Object) -join ','
    $out.Add(("ids {0} | product={1} | channel={2} | comp={3} | fidType={4} | fidProv={5} | MAP={6} | planType={7} | fundList={8} | planDefault={9} | modelDefaultType={10} | est={11}" -f $ids,$f.productName,$f.channel,$f.advisorCompensationModel,$f.fiduciaryServiceType,$f.fiduciaryServiceProvider,$f.managedAccountProvider,$f.planType,$f.fundListExperience,$f.planDefaultExperience,$f.modelDefaultType,$f.estimatedAssets))
  }
}
$path = Join-Path (Split-Path $MyInvocation.MyCommand.Path) 'model-command-center-rows.txt'
$out | Out-File $path -Encoding utf8
"wrote $path lines=$($out.Count)"
