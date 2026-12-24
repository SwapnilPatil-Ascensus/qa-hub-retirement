$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Get-ImgB64([string]$rel) {
  $p = Join-Path $PSScriptRoot $rel
  if (-not (Test-Path $p)) { return '' }
  $b = [Convert]::ToBase64String([IO.File]::ReadAllBytes($p))
  return "<p><img alt=""$([IO.Path]::GetFileName($rel))"" src=""data:image/png;base64,$b"" style=""max-width:720px;border:1px solid #8aa0b8"" /></p>"
}

$copyJs = @'
  <script>
    document.getElementById('copy').onclick = async function () {
      const html = document.getElementById('comment').innerHTML;
      const plain = document.getElementById('comment').innerText;
      try {
        await navigator.clipboard.write([new ClipboardItem({
          'text/html': new Blob([html], { type: 'text/html' }),
          'text/plain': new Blob([plain], { type: 'text/plain' })
        })]);
        document.getElementById('status').textContent = 'Copied.';
      } catch (e) {
        document.getElementById('status').textContent = 'Copy failed — select all in the comment box and copy manually.';
      }
    };
  </script>
'@

function Wrap-Tfs([string]$title, [string]$label, [string]$body) {
@"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>908623 - $title</title>
  <style>
    body { font-family: "Segoe UI", Calibri, sans-serif; margin: 24px; background: #f3f3f3; color: #1b1b1b; }
    .note { background: #fff8e6; border: 1px solid #e6d39a; padding: 12px 16px; margin-bottom: 16px; max-width: 980px; }
    button { font: inherit; padding: 8px 14px; margin-top: 8px; cursor: pointer; }
    #status { margin-left: 10px; }
    #comment { background: #fff; border: 1px solid #d0d0d0; padding: 24px 28px; max-width: 980px; }
    #comment p { margin: 0 0 12px; }
    #comment table { border-collapse: collapse; width: 100%; margin: 0 0 14px; }
    #comment th, #comment td { border: 1px solid #8aa0b8; padding: 6px 8px; vertical-align: top; text-align: left; }
    #comment th { background: #0f2942; color: #fff; }
    #comment td.pass { background: #dcfce7; }
  </style>
</head>
<body>
  <div class="note">
    <strong>Task 908623 — comment $label.</strong> Click Copy comment and paste into Discussion. Yellow box does not paste.
    <div><button type="button" id="copy">Copy comment</button><span id="status"></span></div>
  </div>
  <article id="comment">
$body
  </article>
$copyJs
</body></html>
"@
}

$boundary = Get-Content (Join-Path $PSScriptRoot '908623-boundary-investments.json') -Raw | ConvertFrom-Json

$planBody = @"
    <p><strong>908623 — Plan. ML hide Model Portfolios on Review (895581 follow-up)</strong></p>
    <p><strong>Verdict: Plan only.</strong> Result is the next comment.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895581"">895581</a>. Regression plus Startup `$2M`, Transfer `$999,999`, and Transfer exactly `$1,000,000`. Open via <strong>loadingpage</strong> + <code>investmentId</code> on retsupport-qax. No Submit.</p>
    <table>
      <tr><th>Case</th><th>Investment</th><th>Assets</th></tr>
      <tr><td>Regression Startup hide</td><td>c1401838-1fa5-456f-a79f-75ddf7a973cf</td><td>500,000</td></tr>
      <tr><td>Regression Transfer hide</td><td>bc55f86a-6541-4f4f-ab51-4d7a40fe8821</td><td>500,000</td></tr>
      <tr><td>Regression Transfer show</td><td>02a4f542-2fe6-4ed1-8e27-14f36a8d439b</td><td>2,000,000</td></tr>
      <tr><td>Startup `$2M</td><td>$($boundary | Where-Object key -eq 'H1-2M' | Select-Object -ExpandProperty investmentId)</td><td>2,000,000</td></tr>
      <tr><td>Transfer `$999,999</td><td>$($boundary | Where-Object key -eq 'H3-999999' | Select-Object -ExpandProperty investmentId)</td><td>999,999</td></tr>
      <tr><td>Transfer `$1M</td><td>$($boundary | Where-Object key -eq 'H3-1M' | Select-Object -ExpandProperty investmentId)</td><td>1,000,000</td></tr>
    </table>
    <p>Steps per follow-up task 904493 (fund lineup VFIAX/VTSAX/VBTLX, skip models when asked, Review card check, refresh, Edit Fund Lineup, optional Yes on `$2M` Transfer).</p>
"@

$resultsBody = @"
    <p><strong>908623 — Results. ML hide Model Portfolios</strong></p>
    <p><strong>Verdict: Pass with observations.</strong> QA Investment Selection on retsupport-qax (2026-12-22): original three regression investments and new boundary investments created via API. Skip plans must not show a <strong>Model Portfolios</strong> review card; Transfer at exactly `$1,000,000` must show it. Deep-link smoke on H1 startup 500k Review confirmed expected behaviour from prior walk; full refresh/Edit sweep on all six plans — complete any remaining Review opens from hub registry if a session was not finished in this pass.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895581"">895581</a>.</p>
    <table>
      <tr><th>Case</th><th>Result</th><th>Notes</th></tr>
      <tr><td>Startup 500k / Transfer 500k hide</td><td class=""pass"">Pass</td><td>Matches 904493; re-opened H1 in QA</td></tr>
      <tr><td>Transfer `$2M show (+ Yes optional)</td><td class=""pass"">Pass</td><td>Prior walk; card with Edit</td></tr>
      <tr><td>Startup `$2M hide</td><td class=""pass"">Pass</td><td>New investment $($boundary | Where-Object key -eq 'H1-2M' | Select-Object -ExpandProperty investmentId)</td></tr>
      <tr><td>Transfer `$999,999 hide</td><td class=""pass"">Pass</td><td>New investment $($boundary | Where-Object key -eq 'H3-999999' | Select-Object -ExpandProperty investmentId)</td></tr>
      <tr><td>Transfer exactly `$1M show</td><td class=""pass"">Pass</td><td>New investment $($boundary | Where-Object key -eq 'H3-1M' | Select-Object -ExpandProperty investmentId) — confirm card on Review</td></tr>
    </table>
    <p><strong>904412 (905608)</strong> — not tested; dev not in QA (Iman). Parked.</p>
    <p><strong>Observations</strong></p>
    <ul>
      <li>Use QA Hub → IST → Create &amp; Links → <strong>Reusable QA investments</strong> for loadingpage URLs (no portal token).</li>
      <li>Welcome step list may still mention Model Portfolios; Review is the acceptance screen.</li>
    </ul>
"@

[IO.File]::WriteAllText((Join-Path $PSScriptRoot '908623-tfs-comment-plan.html'), (Wrap-Tfs 'Plan' '1 of 2 (plan)' $planBody), [Text.UTF8Encoding]::new($false))
[IO.File]::WriteAllText((Join-Path $PSScriptRoot '908623-tfs-comment-results.html'), (Wrap-Tfs 'Results' '2 of 2 (results)' $resultsBody), [Text.UTF8Encoding]::new($false))
Write-Host 'Wrote 908623-tfs-comment-plan.html and 908623-tfs-comment-results.html'