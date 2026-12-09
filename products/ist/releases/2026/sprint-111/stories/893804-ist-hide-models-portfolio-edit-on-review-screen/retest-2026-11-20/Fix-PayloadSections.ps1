# One-off: replaces the partial payload sections 3.3 to 3.7 in PAYLOADS-AND-STEPS.md with full JSON.
$ErrorActionPreference = 'Stop'
$d = Split-Path -Parent $PSScriptRoot
$md = Get-Content "$d\PAYLOADS-AND-STEPS.md" -Raw -Encoding UTF8

function Full($key, $id, $plan, $inst, $assets) {
    $pt = if ($plan) { '"' + $plan + '"' } else { 'null' }
    $t = @(
        '```json',
        '{',
        "  `"businessName`": `"QA 893804 $key $id`",",
        "  `"salesProposalId`": `"$id`",",
        '  "productName": "ML",',
        "  `"planType`": $pt,",
        "  `"installationType`": `"$inst`",",
        "  `"estimatedAssets`": $assets,",
        '  "channel": "Advisor Sold",',
        '  "advisorCompensationModel": "Fee Based",',
        '  "fiduciaryServiceType": "3(21)",',
        '  "fiduciaryServiceProvider": "Merrill Lynch",',
        '  "managedAccountProvider": null,',
        '  "advisorFirstName": "Swapnil",',
        '  "advisorLastName": "Patil",',
        '  "advisorEmailAddress": "swapnil.patil@ascensus.com"',
        '}',
        '```'
    )
    return ($t -join "`r`n")
}

$secs = @(
    @('S2', '261120100002', $null, 'Startup', 2000000, '### 3.3 S2', '### 3.4 S3'),
    @('S3', '261120100003', '401(k)', 'Transfer', 500000, '### 3.4 S3', '### 3.5 S4'),
    @('S4', '261120100004', '401(k)', 'Transfer', 2000000, '### 3.5 S4', '### 3.6 S5'),
    @('S5', '261120100005', '401(k)', 'Transfer', 2000000, '### 3.6 S5', '### 3.7 B1'),
    @('B1', '261120100006', '401(k)', 'Transfer', 1000000, '### 3.7 B1', '### 3.8 C23')
)
foreach ($s in $secs) {
    $start = $md.IndexOf($s[5]); $end = $md.IndexOf($s[6])
    if ($start -lt 0 -or $end -lt 0) { throw "marker missing for $($s[0])" }
    $headEnd = $md.IndexOf("`n", $start)
    $head = $md.Substring($start, $headEnd - $start).TrimEnd()
    $new = $head + "`r`n`r`n" + (Full $s[0] $s[1] $s[2] $s[3] $s[4]) + "`r`n`r`n"
    $md = $md.Substring(0, $start) + $new + $md.Substring($end)
}
Set-Content "$d\PAYLOADS-AND-STEPS.md" $md -Encoding UTF8
Set-Location $d
.\Build-PayloadsHtml.ps1
Get-ChildItem "$d\payloads" | Select-Object Name, Length
