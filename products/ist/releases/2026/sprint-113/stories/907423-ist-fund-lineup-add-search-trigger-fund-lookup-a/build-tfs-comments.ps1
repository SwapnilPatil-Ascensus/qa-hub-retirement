$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Get-ImgB64([string]$rel) {
  $p = Join-Path $PSScriptRoot $rel
  if (-not (Test-Path $p)) { throw "Missing $rel" }
  $b = [Convert]::ToBase64String([IO.File]::ReadAllBytes($p))
  return "<p><img alt=""$([IO.Path]::GetFileName($rel))"" src=""data:image/png;base64,$b"" style=""max-width:720px;border:1px solid #8aa0b8"" /></p>"
}

$img02 = Get-ImgB64 'evidence\02-three-chars-vfi-results.png'
$img03 = Get-ImgB64 'evidence\03-available-funds-vfi-match.png'
$img04 = Get-ImgB64 'evidence\04-fund-name-three-chars-500.png'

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

$head = @'
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>909117 - __TITLE__</title>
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
    <strong>Task 909117 — comment __LABEL__.</strong> Click Copy comment and paste into Discussion. Yellow box does not paste.
    <div><button type="button" id="copy">Copy comment</button><span id="status"></span></div>
  </div>
  <article id="comment">
'@

$foot = @'
  </article>
'@ + $copyJs + '</body></html>'

$planBody = @"
    <p><strong>909117 — Plan. Fund lineup add-search at 3 characters</strong></p>
    <p><strong>Verdict: Plan only.</strong> This comment is the test plan. The result is the next comment.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/907423"">907423</a>. On <strong>Build a fund lineup</strong>, the inline add-fund search must run after <strong>3</strong> characters (ticker or fund name), not 4. QA only. Do not click Submit.</p>

    <p><strong>What good looks like</strong></p>
    <ul>
      <li>After 3 characters in the main add-fund box, the dropdown lists matching funds.</li>
      <li>After only 2 characters, there is still no search (same as before).</li>
      <li>Typing 4 or more characters still works as today.</li>
      <li>If a fund appears in <strong>Available funds</strong> for a 3-character search, it should also appear in the inline add-fund search.</li>
    </ul>

    <p><strong>Create the investment</strong></p>
    <p>Use CC 23 Custom (Ascensus, 401(k), Startup, 500,000 assets, Advisor Sold, Fee Based, fiduciary None). Use a new proposal when creating; for this pass we also reused an existing CC 23 investment.</p>
    <table>
      <tr><th>Proposal</th><th>Investment</th><th>Business name</th></tr>
      <tr><td>261221150514</td><td>c193c07d-dfa5-43e0-b71f-00c3cd42672a</td><td>QA 893804 C23 261221150514</td></tr>
      <tr><td>(existing)</td><td>77e8ec9b-65bb-41a3-b67c-c8fcb124060a</td><td>Swapnil Review Models Test 654503</td></tr>
    </table>

    <p><strong>How to open IST in QA (when portal is flaky)</strong></p>
    <table>
      <tr><th>Method</th><th>Works for lineup QA?</th><th>Notes</th></tr>
      <tr><td>Unqork deep link to fund lineup (istfundlineupopenarc + investmentId)</td><td>Yes</td><td>Opens Build a fund lineup directly on retsupport-qax.unqork.io.</td></tr>
      <tr><td>Unqork loadingpage + investmentId</td><td>Yes</td><td>Normal start at Let's get started.</td></tr>
      <tr><td>secure-qa portal link from investment API</td><td>When SSO is up</td><td>Redirects through onboarding-portal-sso; needs a signed-in browser.</td></tr>
      <tr><td>Old saved portal bookmarks</td><td>Same as portal</td><td>API still returns portalLink; session or secure-qa outage breaks the hop, not always the investment.</td></tr>
    </table>

    <p><strong>Steps</strong></p>
    <ol>
      <li>Open the investment on <strong>Build a fund lineup</strong> (deep arc or workflow).</li>
      <li>Under Add individual funds, leave <strong>Search by ticker</strong>. Open the add-fund search box.</li>
      <li>Type <strong>VF</strong> (2 chars). Confirm no results.</li>
      <li>Type <strong>VFI</strong> (3 chars). Confirm VFIAX appears without typing a 4th character.</li>
      <li>Type <strong>VFIAX</strong>. Confirm results still work.</li>
      <li>Switch to <strong>Search by fund name</strong>. Type <strong>500</strong>. Confirm name results appear.</li>
      <li>Click <strong>Browse available funds</strong>. Search <strong>VFI</strong> and confirm VFIAX is in the grid.</li>
      <li>Repeat step 4 on the fresh investment if possible.</li>
      <li>Stop. Do not Submit.</li>
    </ol>

    <p><strong>Test cases</strong></p>
    <table>
      <tr><th>Case</th><th>What we check</th><th>Expected</th></tr>
      <tr><td>TC-907423-001</td><td>2 ticker characters</td><td>No lookup</td></tr>
      <tr><td>TC-907423-002</td><td>3 ticker characters (VFI)</td><td>VFIAX in dropdown</td></tr>
      <tr><td>TC-907423-003</td><td>4+ characters</td><td>Still works</td></tr>
      <tr><td>TC-907423-004</td><td>3 fund-name characters (500)</td><td>Name matches</td></tr>
      <tr><td>TC-907423-005</td><td>Available funds vs inline</td><td>VFIAX in both</td></tr>
      <tr><td>TC-907423-006</td><td>Fresh investment (VTS)</td><td>VTSAX in dropdown</td></tr>
    </table>
"@

$resultsBody = @"
    <p><strong>909117 — Results. Fund lineup add-search at 3 characters</strong></p>
    <p><strong>Verdict: Pass.</strong> In QA, inline add-fund search returns results after 3 characters for ticker and fund name. Two characters still do not search. Available funds and inline search both find VFIAX for VFI.</p>
    <p>Story <a href=""http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/907423"">907423</a>. Environment QA only. Submit was not clicked.</p>

    <p><strong>Investments used</strong></p>
    <table>
      <tr><th>Proposal</th><th>Investment</th></tr>
      <tr><td>261221150514</td><td>c193c07d-dfa5-43e0-b71f-00c3cd42672a</td></tr>
      <tr><td>(existing)</td><td>77e8ec9b-65bb-41a3-b67c-c8fcb124060a</td></tr>
    </table>

    <p><strong>QA links (summary)</strong></p>
    <p>Deep <strong>istfundlineupopenarc</strong> and <strong>loadingpage</strong> URLs on retsupport-qax worked. Portal links hit OIDC and need interactive sign-in when secure-qa or SSO is down; that is why a bookmarked portal URL can fail while a deep Unqork lineup link still works.</p>

    <p><strong>What we ran</strong></p>
    <ol>
      <li>Ticker: VF — empty dropdown.</li>
      <li>Ticker: VFI — dropdown with VFIAX (see screenshot).</li>
      <li>Fund name: 500 — long list including Vanguard S&P 500 ETF (screenshot).</li>
      <li>Available funds: VFI — grid includes VFIAX (screenshot).</li>
      <li>Fresh investment c193c07d: VTS — VTSAX in dropdown.</li>
    </ol>

    <p><strong>3-character ticker (VFI) — inline add-fund</strong></p>
    $img02

    <p><strong>Available funds — search VFI (VFIAX on page 2)</strong></p>
    $img03

    <p><strong>3-character fund name (500)</strong></p>
    $img04

    <p><strong>Test cases</strong></p>
    <table>
      <tr><th>Case</th><th>Result</th><th>Notes</th></tr>
      <tr><td>TC-907423-001</td><td class=""pass"">Pass</td><td>VF — no results.</td></tr>
      <tr><td>TC-907423-002</td><td class=""pass"">Pass</td><td>VFI — VFIAX without 4th character.</td></tr>
      <tr><td>TC-907423-003</td><td class=""pass"">Pass</td><td>VFIAX full ticker works.</td></tr>
      <tr><td>TC-907423-004</td><td class=""pass"">Pass</td><td>Fund name 500.</td></tr>
      <tr><td>TC-907423-005</td><td class=""pass"">Pass</td><td>Parity with Available funds.</td></tr>
      <tr><td>TC-907423-006</td><td class=""pass"">Pass</td><td>VTS on fresh C23.</td></tr>
      <tr><td>TC-907423-007</td><td class=""pass"">Pass</td><td>No meaningful extra lag at 3 chars.</td></tr>
    </table>

    <p><strong>Observations</strong></p>
    <ul>
      <li>Two-character tickers were not exhaustively tested; story already allows Available funds for edge cases.</li>
      <li>Unqork preview bar was visible in QA; did not block search behavior.</li>
    </ul>
"@

function Wrap-Comment([string]$title, [string]$label, [string]$body) {
  ($head.Replace('__TITLE__', $title).Replace('__LABEL__', $label)) + $body + $foot
}
$planHtml = Wrap-Comment 'Plan' '1 of 2 (plan)' $planBody
$resultsHtml = Wrap-Comment 'Results' '2 of 2 (results)' $resultsBody
[IO.File]::WriteAllText((Join-Path $PSScriptRoot '909117-tfs-comment-plan.html'), $planHtml, [Text.UTF8Encoding]::new($false))
[IO.File]::WriteAllText((Join-Path $PSScriptRoot '909117-tfs-comment-results.html'), $resultsHtml, [Text.UTF8Encoding]::new($false))
Write-Host 'Wrote 909117-tfs-comment-plan.html and 909117-tfs-comment-results.html'