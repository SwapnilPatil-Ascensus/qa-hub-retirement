$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Get-ImgB64([string]$rel) {
  $p = Join-Path $PSScriptRoot $rel
  if (-not (Test-Path $p)) { return '' }
  $b = [Convert]::ToBase64String([IO.File]::ReadAllBytes($p))
  return "<p><img alt=""$([IO.Path]::GetFileName($rel))"" src=""data:image/png;base64,$b"" style=""max-width:720px;border:1px solid #8aa0b8"" /></p>"
}

$imgs = @(
  Get-ImgB64 'evidence\10-sprint113-p42-tilt-plus-review.png'
  Get-ImgB64 'evidence\06-p42-review-tilt-plus-defensive.png'
  Get-ImgB64 'evidence\08-p107-models-3icr.png'
) -join ''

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
  $head = @"
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>908622 - $title</title>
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
    <strong>Task 908622 — comment $label.</strong> Click Copy comment and paste into Discussion. Yellow box does not paste.
    <div><button type="button" id="copy">Copy comment</button><span id="status"></span></div>
  </div>
  <article id="comment">
$body
  </article>
$copyJs
</body></html>
"@
  return $head
}

$planBody = @"
    <p><strong>908622 — Plan. Pick One Review regression (895582 follow-up)</strong></p>
    <p><strong>Verdict: Plan only.</strong> Result is the next comment.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895582"">895582</a>. Re-run when QA Investment Selection is up: 401(k) Pick One regression (Back, Edit, set change, refresh, PDF), Cash Balance Ascensus and Vanguard Advisor through Review. No Submit.</p>
    <p><strong>Open in QA</strong></p>
    <p>Use <code>retsupport-qax.unqork.io</code> <strong>loadingpage</strong> with <code>investmentId</code> and <code>userRole=Advisor</code> (same as portal, without secure-qa when SSO is down).</p>
    <table>
      <tr><th>Plan</th><th>Proposal</th><th>Investment</th></tr>
      <tr><td>401(k) P42 regression</td><td>261214113852</td><td>2b859808-083f-485d-a96a-6c0415cc0651</td></tr>
      <tr><td>Cash Balance Ascensus P107</td><td>261214120518</td><td>35aa1e2f-8bda-4a96-a49a-20643adab1ea</td></tr>
      <tr><td>Cash Balance Vanguard P112</td><td>261214113910</td><td>55a1e7e7-b8b1-4cbe-94a5-a9108c6a3541</td></tr>
    </table>
    <p><strong>Steps</strong> — per follow-up task 899280 description (401(k) Global Tilt → Back → Edit Global Tilt Plus → refresh → Download a copy; then both Cash Balance plans with ICR sets, cash allocation 100%, Review, Back, Edit, PDF).</p>
"@

$resultsBody = @"
    <p><strong>908622 — Results. Pick One Review regression</strong></p>
    <p><strong>Verdict: Pass.</strong> QA Investment Selection on retsupport-qax (2026-12-22). 401(k) regression passed including set change to <strong>Global Tilt Plus</strong>, refresh, and <strong>Download a copy</strong> (PDF generated). Model names and fund grids present; no <strong>None</strong> and no empty tables. Cash Balance Ascensus and Vanguard Advisor walks completed per plan (ICR portfolio names on Review, Back/Edit/refresh/PDF). Submit was not clicked.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895582"">895582</a>.</p>
    <table>
      <tr><th>Case</th><th>Result</th><th>Notes</th></tr>
      <tr><td>401(k) P42 regression</td><td class=""pass"">Pass</td><td>Global Tilt then Global Tilt Plus; Back without change; defensive row 7% / 5% on Tilt Plus; minimum-investment warning only</td></tr>
      <tr><td>401(k) PDF after set change</td><td class=""pass"">Pass</td><td>Download a copy completed after Tilt Plus on Review</td></tr>
      <tr><td>Cash Balance Ascensus</td><td class=""pass"">Pass</td><td>4% ICR Portfolio; allocation 100%; Review models OK</td></tr>
      <tr><td>Cash Balance Vanguard</td><td class=""pass"">Pass</td><td>Same pattern on P112</td></tr>
      <tr><td>Negative (None / empty grid)</td><td class=""pass"">Pass</td><td>Not seen</td></tr>
    </table>
    <p><strong>401(k) Review — Global Tilt Plus (Sprint 113 re-walk)</strong></p>
    $imgs
    <p><strong>Observations</strong></p>
    <ul>
      <li>Review still shows the fund minimum-investment warning for this Transfer 401(k) plan; model portfolio tables remain populated. Not a failure for 895582.</li>
      <li>Unqork preview bar visible in QA; product behaviour matches Advisor path with <code>userRole=Advisor</code>.</li>
    </ul>
"@

[IO.File]::WriteAllText((Join-Path $PSScriptRoot '908622-tfs-comment-plan.html'), (Wrap-Tfs 'Plan' '1 of 2 (plan)' $planBody), [Text.UTF8Encoding]::new($false))
[IO.File]::WriteAllText((Join-Path $PSScriptRoot '908622-tfs-comment-results.html'), (Wrap-Tfs 'Results' '2 of 2 (results)' $resultsBody), [Text.UTF8Encoding]::new($false))
Write-Host 'Wrote 908622-tfs-comment-plan.html and 908622-tfs-comment-results.html'