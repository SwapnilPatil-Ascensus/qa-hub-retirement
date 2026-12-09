<#
  Build-AccessPage.ps1
  Reads hub-data\access-status.json and writes:
    - onboarding-access.html        (served by the hub at /onboarding-access)
    - docs\ONBOARDING-ACCESS.md     (same table for people and agents)
  Never stores secrets. Only account names, URLs without query strings, and statuses.
  Run again after every change to access-status.json.
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src  = Join-Path $root 'hub-data\access-status.json'
$data = Get-Content $src -Raw -Encoding UTF8 | ConvertFrom-Json

$label = @{
  'verified'     = 'Working'
  'reachable'    = 'Reachable'
  'login-needed' = 'Login needed'
  'no-access'    = 'No access'
  'unreachable'  = 'Not loading'
  'pending'      = 'Not tested'
  'local-off'    = 'Local (off)'
}
$color = @{
  'verified'     = '#0a7d32'
  'reachable'    = '#1b6fb5'
  'login-needed' = '#b36b00'
  'no-access'    = '#b3261e'
  'unreachable'  = '#b3261e'
  'pending'      = '#5f6368'
  'local-off'    = '#5f6368'
}
function Enc([string]$s) { [System.Net.WebUtility]::HtmlEncode($s) }

$items = @($data.items)
$counts = @{}
foreach ($k in $label.Keys) { $counts[$k] = @($items | Where-Object { $_.status -eq $k }).Count }

# ---------- tickets / requests (derived) ----------
$tickets = @(
  [pscustomobject]@{ item = 'Unqork DEV2 Sales Portal (and Unqork DEV SSO)'; what = 'Assign the Unqork DEV SAML app to swpatil (Google error app_not_configured_for_user)'; where = 'Ask Franklin Zabala / Irina Stensky / Max Shakirov'; state = 'Needed' }
  [pscustomobject]@{ item = 'Kibana / ELK'; what = 'Access to logging.ascensus.com (HTTP 401 Unauthorized)'; where = 'FreshService or Onboarding team'; state = 'Needed' }
  [pscustomobject]@{ item = 'RabbitMQ (QA)'; what = 'Account for rabbitmq-qa2 (swpatil got Not_Authorized)'; where = 'Onboarding team'; state = 'Needed' }
  [pscustomobject]@{ item = 'Hangfire jobs (QA)'; what = 'Dashboard access (page says Authentication is required, no login form)'; where = 'Onboarding team'; state = 'Needed' }
  [pscustomobject]@{ item = 'SQL Server PRO (read-only)'; what = 'Read-only access for production checkout database checks'; where = 'Team White / DBA'; state = 'Needed' }
  [pscustomobject]@{ item = 'PRO Swagger (internal API)'; what = 'Network and application access to the production Swagger'; where = 'Team White / network team'; state = 'Needed' }
  [pscustomobject]@{ item = 'Other production systems'; what = 'BOSS, Cliff, ARK, Chorus, Octopus and logs in production (confirm the exact list first)'; where = 'FreshService, one request per system'; state = 'Needed' }
  [pscustomobject]@{ item = 'ARK Web (DEV)'; what = 'Confirm whether DEV is in scope (page does not load); QA works'; where = 'FreshService catalog 460'; state = 'Check' }
)

# ---------- HTML ----------
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>QA Hub - Onboarding and Access</title>')
[void]$sb.AppendLine('<meta name="viewport" content="width=device-width, initial-scale=1">')
[void]$sb.AppendLine(@'
<style>
 body{font-family:Verdana,Segoe UI,Arial,sans-serif;font-size:16px;line-height:1.55;margin:0;background:#f6f8fb;color:#1c2430}
 header{background:#12355b;color:#fff;padding:18px 28px}
 header h1{margin:0 0 4px;font-size:26px} header p{margin:0;opacity:.9}
 header a{color:#cfe6ff}
 main{padding:20px 28px;max-width:1500px}
 .cards{display:flex;flex-wrap:wrap;gap:10px;margin:8px 0 18px}
 .card{background:#fff;border:1px solid #d5dbe5;border-radius:8px;padding:8px 14px;min-width:110px}
 .card b{font-size:22px;display:block}
 h2{margin:26px 0 8px;font-size:20px;border-bottom:2px solid #d5dbe5;padding-bottom:4px}
 table{border-collapse:collapse;width:100%;background:#fff;font-size:14px}
 th,td{border:1px solid #d5dbe5;padding:7px 9px;text-align:left;vertical-align:top}
 th{background:#e8eef6;position:sticky;top:0}
 .pill{display:inline-block;color:#fff;border-radius:12px;padding:2px 10px;font-size:13px;white-space:nowrap}
 a{color:#0b5cad;word-break:break-all}
 .rule{background:#fff8e1;border:1px solid #f0d27a;border-radius:8px;padding:10px 14px;margin:12px 0}
 ol li,ul li{margin:4px 0}
 input#f{font-size:15px;padding:7px 10px;width:340px;max-width:100%;border:1px solid #9aa7b8;border-radius:6px}
</style>
'@)
[void]$sb.AppendLine('</head><body>')
[void]$sb.AppendLine('<header><h1>Onboarding and Access: every application, who is signed in, what is missing</h1>')
[void]$sb.AppendLine(("<p>Owner: {0} | Windows account: {1} | Last updated: {2} | <a href=`"/`">Back to QA Hub</a> | <a href=`"/stories-home`">Stories home</a></p></header><main>" -f (Enc $data.owner), (Enc $data.windowsAccount), (Enc $data.lastUpdated)))
[void]$sb.AppendLine('<div class="rule"><b>Rules:</b> QA hosts only. Never put passwords, tokens, OTP codes or SSNs on this page. Sign-ins are done by you in the QA Hub internal browser; agents never type a password or OTP.</div>')

[void]$sb.AppendLine('<div class="cards">')
foreach ($k in 'verified','reachable','login-needed','no-access','unreachable','pending','local-off') {
  [void]$sb.AppendLine(('<div class="card"><b style="color:{0}">{1}</b>{2}</div>' -f $color[$k], $counts[$k], (Enc $label[$k])))
}
[void]$sb.AppendLine('</div>')

[void]$sb.AppendLine('<h2>New joiner checklist (in this order)</h2><ol>')
[void]$sb.AppendLine('<li>Connect to the company network or NPA / VPN (needed for TFS, TeamCity, Octopus, Cliff, SQL and every <code>internal-api-qa</code> page).</li>')
[void]$sb.AppendLine('<li>Sign in to Outlook, SharePoint Team White and FreshService with Microsoft SSO (Authenticator).</li>')
[void]$sb.AppendLine('<li>Check the Windows sign-in tools: TFS, TeamCity (use the Windows domain button), Octopus, Test BOSS, TestWeb, Cliff QA, ARK QA.</li>')
[void]$sb.AppendLine('<li>Sign in to Unqork with Unqork Employee Login (Google). If Google shows 403, request the Unqork SAML app (see the request list below).</li>')
[void]$sb.AppendLine('<li>Raise FreshService tickets for everything marked <b>No access</b> or <b>Login needed</b> (ticket numbers are in the Access column).</li>')
[void]$sb.AppendLine('<li>Ask a teammate for Figma, LogRocket and the Chorus BETA account clone.</li></ol>')

[void]$sb.AppendLine('<h2>Requests and tickets to raise</h2><table><tr><th>Item</th><th>What to ask for</th><th>Where</th><th>State</th></tr>')
foreach ($t in $tickets) { [void]$sb.AppendLine(('<tr><td>{0}</td><td>{1}</td><td>{2}</td><td>{3}</td></tr>' -f (Enc $t.item), (Enc $t.what), (Enc $t.where), (Enc $t.state))) }
[void]$sb.AppendLine('</table>')

[void]$sb.AppendLine('<h2>All applications</h2><p><input id="f" placeholder="Filter (name, status, account...)" oninput="flt()"></p>')
foreach ($g in ($items | Group-Object group)) {
  [void]$sb.AppendLine(('<h3>{0}</h3><table class="t"><tr><th>Application</th><th>Env</th><th>Link</th><th>Sign-in method</th><th>Status</th><th>Account seen</th><th>Access (ticket / contact)</th><th>Checked</th><th>Notes</th></tr>' -f (Enc $g.Name)))
  foreach ($i in $g.Group) {
    $link = if ($i.url -match '^https?://') { '<a href="{0}" target="_blank" rel="noopener">{0}</a>' -f (Enc $i.url) } else { Enc $i.url }
    [void]$sb.AppendLine(('<tr><td><b>{0}</b></td><td>{1}</td><td>{2}</td><td>{3}</td><td><span class="pill" style="background:{4}">{5}</span></td><td>{6}</td><td>{7}</td><td>{8}</td><td>{9}</td></tr>' -f (Enc $i.name), (Enc $i.env), $link, (Enc $i.auth), $color[$i.status], (Enc $label[$i.status]), (Enc $i.account), (Enc $i.access), (Enc $i.checked), (Enc $i.notes)))
  }
  [void]$sb.AppendLine('</table>')
}
[void]$sb.AppendLine(@'
<script>
function flt(){var q=document.getElementById('f').value.toLowerCase();
 document.querySelectorAll('table.t tr').forEach(function(r,i){ if(r.querySelector('th')) return; r.style.display = r.innerText.toLowerCase().indexOf(q)>=0 ? '' : 'none'; });}
</script></main></body></html>
'@)
$htmlPath = Join-Path $root 'onboarding-access.html'
[IO.File]::WriteAllText($htmlPath, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

# ---------- Markdown ----------
$md = New-Object System.Text.StringBuilder
[void]$md.AppendLine('# Onboarding and Access Status')
[void]$md.AppendLine('')
[void]$md.AppendLine(("Generated from ``hub-data/access-status.json`` by ``scripts/Build-AccessPage.ps1``. Owner: {0}. Windows account: ``{1}``. Last updated: {2}." -f $data.owner, $data.windowsAccount, $data.lastUpdated))
[void]$md.AppendLine('')
[void]$md.AppendLine('Live page: `http://qahub.localhost/onboarding-access` (or `http://localhost:5090/onboarding-access`). Never store passwords, tokens, OTPs or SSNs here.')
[void]$md.AppendLine('')
[void]$md.AppendLine('**Totals:** ' + ((@('verified','reachable','login-needed','no-access','unreachable','pending','local-off') | ForEach-Object { '{0} {1}' -f $counts[$_], $label[$_] }) -join ' | '))
[void]$md.AppendLine('')
[void]$md.AppendLine('## Requests and tickets to raise')
[void]$md.AppendLine('')
[void]$md.AppendLine('| Item | What to ask for | Where | State |')
[void]$md.AppendLine('| --- | --- | --- | --- |')
foreach ($t in $tickets) { [void]$md.AppendLine(('| {0} | {1} | {2} | {3} |' -f $t.item, $t.what, $t.where, $t.state)) }
foreach ($g in ($items | Group-Object group)) {
  [void]$md.AppendLine('')
  [void]$md.AppendLine('## ' + $g.Name)
  [void]$md.AppendLine('')
  [void]$md.AppendLine('| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |')
  [void]$md.AppendLine('| --- | --- | --- | --- | --- | --- | --- | --- | --- |')
  foreach ($i in $g.Group) {
    $row = '| {0} | {1} | {2} | {3} | **{4}** | {5} | {6} | {7} | {8} |' -f $i.name, $i.env, $i.url, $i.auth, $label[$i.status], $i.account, $i.access, $i.checked, $i.notes
    [void]$md.AppendLine(($row -replace '\|\s*\|', '| |'))
  }
}
$mdPath = Join-Path $root 'docs\ONBOARDING-ACCESS.md'
[IO.File]::WriteAllText($mdPath, $md.ToString(), (New-Object System.Text.UTF8Encoding($false)))

Write-Host "Wrote $htmlPath"
Write-Host "Wrote $mdPath"
Write-Host ("Totals: " + ((@('verified','reachable','login-needed','no-access','unreachable','pending','local-off') | ForEach-Object { '{0}={1}' -f $_, $counts[$_] }) -join ' '))
