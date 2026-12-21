$root = $PSScriptRoot
$j = Get-Content (Join-Path $root "upload-chunks.json") -Raw | ConvertFrom-Json
$fi = 0
$index = @()
foreach ($item in $j) {
    $ci = 0
    foreach ($c in $item.chunks) {
        $p = Join-Path $root ("chunk_{0}_{1}.txt" -f $fi, $ci)
        Set-Content -Path $p -Value $c -NoNewline -Encoding ascii
        $ci++
    }
    $namePath = Join-Path $root ("file_{0}.name" -f $fi)
    Set-Content -Path $namePath -Value $item.file -NoNewline -Encoding ascii
    $index += [pscustomobject]@{ index = $fi; file = $item.file; chunks = $ci }
    $fi++
}
$index | Format-Table -AutoSize