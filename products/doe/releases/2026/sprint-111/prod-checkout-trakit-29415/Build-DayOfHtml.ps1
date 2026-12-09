<#
Builds prod-checkout-day-of.html from the markdown files in this folder.
Windows PowerShell 5.1. No network. Run: .\Build-DayOfHtml.ps1
Tabs: Today | Group 1 | Group 2.2 | Optional | Results and cleanup | Full docs
- Values in `backticks` become click-to-copy.
- "- [ ]" lines become checkboxes that remember their state in the browser.
- Empty table cells become editable and remember what you typed (results log).
- Expected-mail panels are built from Erik's sample mails with today's values filled in.
- PRO links are read from the knowledge base's DOE Product Links copy.
Nothing is sent anywhere. State stays in this browser (localStorage) on this machine.
Edit the markdown, never the HTML.
#>
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$files = @('README.md','01-plan.md','02-test-data.md','03-run-sheets.md','04-email-check-and-results-log.md','05-video-plan.md','06-questions.md','07-research-and-data-convention.md','08-cleanup-email.md')
$ids = @{}
foreach ($f in $files) { $ids[$f] = [IO.Path]::GetFileNameWithoutExtension($f) }
$enc = New-Object System.Text.UTF8Encoding($false)
$script:cb = 0
$script:ec = 0
$script:noEdit = $false

$linksFile = 'C:\Development\workspace\qa-automation-kb\qa-automation-kb\retirement\team-ravens\02-doe-product\DOE-Product-Links-source.md'
$sampleDir = Join-Path $here '..\..\sprint-110\stories\867081-sponsor-complete-email\evidence\sample-emails\_extracted'

function Html([string]$s) { [System.Net.WebUtility]::HtmlEncode($s) }

function Inline([string]$s) {
    $codes = New-Object System.Collections.ArrayList
    $s = [regex]::Replace($s, '`([^`]+)`', [System.Text.RegularExpressions.MatchEvaluator]{
        param($m) [void]$codes.Add($m.Groups[1].Value); '@@C' + ($codes.Count - 1) + '@@' })
    $s = Html $s
    $s = [regex]::Replace($s, '\*\*(.+?)\*\*', '<strong>$1</strong>')
    $s = [regex]::Replace($s, '\[([^\]]+)\]\(([^)]+)\)', [System.Text.RegularExpressions.MatchEvaluator]{
        param($m)
        $t = $m.Groups[1].Value; $h = $m.Groups[2].Value
        if ($ids.ContainsKey($h)) { '<a href="#' + $ids[$h] + '">' + $t + '</a>' }
        elseif ($h -match '^https?://') { '<a href="' + $h + '" target="_blank" rel="noopener">' + $t + '</a>' }
        else { $t } })
    $s = [regex]::Replace($s, '@@C(\d+)@@', [System.Text.RegularExpressions.MatchEvaluator]{
        param($m) '<code class="c" title="Click to copy">' + (Html $codes[[int]$m.Groups[1].Value]) + '</code>' })
    $s
}

function Convert-Md([string[]]$lines) {
    $o = New-Object System.Text.StringBuilder
    $list = $null
    $i = 0
    while ($i -lt $lines.Count) {
        $l = $lines[$i]
        if ($l -match '^\s*\|') {
            if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>'); $list = $null }
            $rows = @()
            while ($i -lt $lines.Count -and $lines[$i] -match '^\s*\|') {
                $r = $lines[$i].Trim().Trim('|')
                $rows += ,@($r.Split('|') | ForEach-Object { $_.Trim() })
                $i++
            }
            [void]$o.AppendLine('<div class="tw"><table>')
            $first = $true
            foreach ($r in $rows) {
                if (@($r | Where-Object { $_ -notmatch '^:?-{2,}:?$' }).Count -eq 0) { continue }
                [void]$o.Append('<tr>')
                foreach ($c in $r) {
                    if ($first) { [void]$o.Append('<th>' + (Inline $c) + '</th>') }
                    elseif ($c -eq '' -and $script:noEdit) { [void]$o.Append('<td></td>') }
                    elseif ($c -eq '') { $script:ec++; [void]$o.Append('<td class="ed" contenteditable="true" data-k="e' + $script:ec + '"></td>') }
                    else { [void]$o.Append('<td>' + (Inline $c) + '</td>') }
                }
                [void]$o.AppendLine('</tr>')
                $first = $false
            }
            [void]$o.AppendLine('</table></div>')
            continue
        }
        if ($l -match '^\s*- \[( |x)\] (.*)$') {
            if ($list -ne 'ul') { if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>') }; [void]$o.AppendLine('<ul class="chk">'); $list = 'ul' }
            if ($script:noEdit) {
                [void]$o.AppendLine('<li>&#9744; ' + (Inline $Matches[2]) + '</li>')
            } else {
                $script:cb++
                [void]$o.AppendLine('<li><label><input type="checkbox" data-k="c' + $script:cb + '"> ' + (Inline $Matches[2]) + '</label></li>')
            }
        }
        elseif ($l -match '^\s*- (.*)$') {
            if ($list -ne 'ul2') { if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>') }; [void]$o.AppendLine('<ul>'); $list = 'ul2' }
            [void]$o.AppendLine('<li>' + (Inline $Matches[1]) + '</li>')
        }
        elseif ($l -match '^\s*\d+\. (.*)$') {
            if ($list -ne 'ol') { if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>') }; [void]$o.AppendLine('<ol>'); $list = 'ol' }
            [void]$o.AppendLine('<li>' + (Inline $Matches[1]) + '</li>')
        }
        else {
            if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>'); $list = $null }
            if ($l -match '^(#{1,4}) (.*)$') {
                $n = $Matches[1].Length
                [void]$o.AppendLine("<h$n>" + (Inline $Matches[2]) + "</h$n>")
            }
            elseif ($l -match '^>') {
                $q = @()
                while ($i -lt $lines.Count -and $lines[$i] -match '^>') { $q += ($lines[$i] -replace '^>\s?', ''); $i++ }
                [void]$o.AppendLine('<blockquote>' + (Convert-Md $q) + '</blockquote>')
                continue
            }
            elseif ($l -match '^</?(div|pre)\b') { [void]$o.AppendLine($l) }
            elseif ($l.Trim() -ne '') { [void]$o.AppendLine('<p>' + (Inline $l) + '</p>') }
        }
        $i++
    }
    if ($list) { [void]$o.AppendLine('</' + $list.Substring(0,2) + '>') }
    $o.ToString()
}

function MdText([string]$text) { Convert-Md ($text -split "`r?`n") }

# Lines of one section of a markdown file: from the heading to the next heading of the same or higher level.
function Get-Section([string]$file, [int]$level, [string]$prefix) {
    $all = [IO.File]::ReadAllLines((Join-Path $here $file), [Text.Encoding]::UTF8)
    $start = -1
    $head = ('#' * $level) + ' ' + $prefix
    for ($k = 0; $k -lt $all.Count; $k++) { if ($all[$k].StartsWith($head)) { $start = $k; break } }
    if ($start -lt 0) { throw "Section not found: $file '$head'" }
    $end = $all.Count
    for ($k = $start + 1; $k -lt $all.Count; $k++) {
        if ($all[$k] -match '^(#{1,6}) ') { if ($Matches[1].Length -le $level) { $end = $k; break } }
    }
    ,@($all[$start..($end - 1)])
}
function Sec([string]$file, [int]$level, [string]$prefix, [int]$demote = 0) {
    $lines = Get-Section $file $level $prefix
    if ($demote -gt 0) { $lines = @($lines | ForEach-Object { if ($_ -match '^(#{1,5}) ') { ('#' * ($Matches[1].Length + $demote)) + $_.Substring($Matches[1].Length) } else { $_ } }) }
    Convert-Md $lines
}

# ---------- PRO links, read from the knowledge base copy of the DOE Product Links page ----------
$linkText = [IO.File]::ReadAllText($linksFile, [Text.Encoding]::UTF8)
$proIdx = $linkText.IndexOf('##### PRO: Group 1 - IK')
if ($proIdx -lt 0) { throw 'PRO Group 1 table not found in the product links copy' }
$proBlock = $linkText.Substring($proIdx)
$nextIdx = $proBlock.IndexOf('### API Information')
if ($nextIdx -gt 0) { $proBlock = $proBlock.Substring(0, $nextIdx) }
$pro = @{}
foreach ($m in [regex]::Matches($proBlock, '(?m)^\|\s*([^|]+?)\s*\|.*?\]\((https://[^)\s]+)\)')) { $pro[$m.Groups[1].Value] = $m.Groups[2].Value }
$sp = [regex]::Match($linkText, '\*\*PRO -\*\* \[(https://[^\]]+)\]')
if (-not $sp.Success) { throw 'PRO Sales Portal link not found' }
$pro['Sales Portal'] = $sp.Groups[1].Value
foreach ($need in @('Ameriprise','J.P.Morgan','Pershing','Sales Portal','Ascensus (Balance Forward)')) {
    if (-not $pro.ContainsKey($need)) { throw "PRO link missing: $need" }
    if ($pro[$need] -notmatch '^https://retsupport\.unqork\.io/') { throw "PRO link has an unexpected host: $need" }
}

function LinkRow([string]$plan, [string]$what, [string]$key, [string]$title) {
    $u = $pro[$key]
    '| ' + $plan + ' | ' + $what + ' | [Open in PRO](' + $u + ') | ' + $title + ' | `' + $u + '` |'
}
$linkHead = @'
| Plan | What | Link | Landing title you should see | Copy |
| --- | --- | --- | --- | --- |
'@
$linkHead = $linkHead + "`n"
$linksAll = $linkHead + (@(
    (LinkRow 'P1' 'Group 1, Ameriprise Balance Forward, Transfer' 'Ameriprise' 'Get started with an Ameriprise Individual(k)'),
    (LinkRow 'P2' 'Group 2.2 Sales Portal (Ascensus Balance Forward, Startup)' 'Sales Portal' 'Sales Portal. Employee sign-in (Google) may be asked'),
    (LinkRow 'P3 (optional)' 'Group 1, J.P. Morgan Balance Forward, Transfer' 'J.P.Morgan' 'J.P. Morgan name and logo'),
    (LinkRow 'P4 (optional)' 'Group 1, Pershing Balance Forward, Transfer' 'Pershing' 'Pershing name and logo')
) -join "`n")
# ---------- Expected-mail mock, from Erik's sample files ----------
function Read-Sample([string]$name) {
    $p = Join-Path $sampleDir $name
    if (-not (Test-Path -LiteralPath $p)) { throw "Sample mail not found: $p" }
    [IO.File]::ReadAllText((Resolve-Path -LiteralPath $p).Path, [Text.Encoding]::UTF8)
}
function Mark([string]$t) { '<mark style="background:#ffe066;padding:0 2px">' + $t + '</mark>' }
function New-MockMail([string]$subject, [string]$body, [string]$note) {
    $srcdoc = [System.Net.WebUtility]::HtmlEncode($body)
    $s = New-Object System.Text.StringBuilder
    [void]$s.AppendLine('<div class="mail">')
    [void]$s.AppendLine('<div class="mh"><div class="subj">' + (Html $subject) + '</div>')
    [void]$s.AppendLine('<div class="meta"><span class="av">A</span> <strong>Ascensus</strong> &lt;no-reply@ascensus.com&gt;<br>To: Swapnil Patil &nbsp;&middot;&nbsp; Fri 11/20/2026, after DocuSign finishes</div></div>')
    [void]$s.AppendLine('<iframe sandbox="" loading="lazy" srcdoc="' + $srcdoc + '"></iframe>')
    [void]$s.AppendLine('</div>')
    [void]$s.AppendLine('<p class="note">' + $note + '</p>')
    $s.ToString()
}
$cn = Mark '&lt;6-digit client number&gt;'
# Template B, Group 1, Ameriprise
$b = Read-Sample '[EXTERNAL] Welcome to your Individual(k) plan.html'
$b = [regex]::Replace($b, 'Minnie.s Muffins IK Plan: \d+', (Mark 'QA SWP 1120 Ameriprise Transfer IK Plan:') + ' ' + $cn)
$b = $b.Replace('Dear Minnie Mouse,', (Mark 'Dear Swapnil Patil,'))
$b = $b.Replace('deposit instructions to JP Morgan', 'deposit instructions to ' + (Mark 'Ameriprise'))
$b = [regex]::Replace($b, '<strong>\d{6}\.</strong>', '<strong>' + $cn + '.</strong>')
$b = $b.Replace('Fax 218-855-6010', (Mark 'Fax 218-855-6010'))
$mockB = New-MockMail '[EXTERNAL] Welcome to your Individual(k) plan' $b 'Built from Erik''s sample mail (J.P. Morgan sample) with today''s Ameriprise values. Yellow is what to compare. The real mail shows the real client number. Not a screenshot of production.'
# Template A, Group 2.2
$a = Read-Sample '[EXTERNAL] Welcome to your Ascensus Individual(k) Plan.html'
$a = [regex]::Replace($a, '\d{6} Minnie.s Muffins', $cn + ' ' + (Mark 'QA SWP 1120 Ascensus G22 Startup'))
$a = $a.Replace('Donald Duck,', (Mark 'Swapnil Patil,'))
$a = $a.Replace('Next Steps for your Individual(k) plan', (Mark 'Next Steps for your Individual(k) plan'))
$a = $a.Replace('your investment provider', (Mark 'your investment provider'))
$a = [regex]::Replace($a, '<strong>\d{6}\.</strong>', '<strong>' + $cn + '.</strong>')
$mockA = New-MockMail '[EXTERNAL] Welcome to your Ascensus Individual(k) Plan' $a 'Built from Erik''s Group 2.2 sample mail with today''s values. Yellow is what to compare. There is no Fax line, on purpose. Not a screenshot of production.'

function Shots([object[]]$items) {
    $s = New-Object System.Text.StringBuilder
    [void]$s.AppendLine('<div class="shots">')
    foreach ($it in $items) {
        [void]$s.AppendLine('<figure><a href="reference/' + $it[0] + '" target="_blank"><img src="reference/' + $it[0] + '" alt="' + (Html $it[1]) + '" loading="lazy"></a><figcaption>' + (Html $it[1]) + '</figcaption></figure>')
    }
    [void]$s.AppendLine('</div>')
    $s.ToString()
}
$shotsB = Shots @(
    @('B-ameriprise-1-top.png', 'Top: logo, subject, "Dear Swapnil Patil," and the plan line. QA plan 536668 (Ameriprise). Today the plan line reads QA SWP 1120 Ameriprise Transfer IK Plan: <client number>'),
    @('B-ameriprise-2-sentence.png', 'Contribution Form sentence. It says "deposit instructions to Ameriprise"'),
    @('B-ameriprise-3-footer.png', 'Client number, QR code, phone and the Fax line')
)
$shotsA = Shots @(
    @('A-g22-1-top.png', 'Top: logo, subject, "<client number> <business>" on one line, then "Swapnil Patil,". QA plan 536878 (Group 2.2)'),
    @('A-g22-2-next-steps.png', 'Next Steps block with Regular Delivery (Box 599) and Overnight Delivery (575 Pinetown Rd., Unit 599)'),
    @('A-g22-3-contribution.png', 'Contribution Form sentence says "your investment provider"'),
    @('A-g22-4-footer.png', 'QR code, phone and email. No Fax line')
)

# ---------- Tab content ----------
$noteWarn = '<p class="warn"><strong>Plan only.</strong> Nothing here was run in production. You run PRO. I never open PRO, never type a code, never click a link in a mail. Click a value to copy it.</p>'

$tabToday = @()
$tabToday += $noteWarn
$tabToday += MdText @'
# Today: Trakit 29415, Friday 11/20/2026, 11:00 AM EST

Stories **867081** (Welcome email) and **875477** (`recordkeepingEffectiveDate`). You run PRO. I read your Outlook and tell you pass or fail.

## Who runs which group (updated 10:36 AM)

- **Group 1 (P1, Ameriprise):** Anita Moturi runs it in PRO. Her emails must be `swapnil.patil@ascensus.com`.
- **Group 2.2 (P2, Sales Portal):** Swapnil runs it in PRO.
- Either of you can say `Group 1 done`. The agent checks the mail either way.

## What you say, what I do

| You say | I do | You get back |
| --- | --- | --- |
| `Group 1 done` | Reload Outlook. Find the P1 mails by business name `QA SWP 1120 Ameriprise Transfer` and by time. Open the Welcome mail. Compare it with **template B** (Group 1 tab). Read the client number | Pass or fail per check. The client number. The message for Milind, ready to paste. Mail times |
| `Group 2.2 done` | Same, for `QA SWP 1120 Ascensus G22 Startup`. Compare with **template A** (Group 2.2 tab) | Pass or fail per check. The client number. Mail times |
| `Production testing is done` | Both of the above if not done yet. Fill the verdict table. Fill the cleanup email with the client numbers | Verdict per story. The cleanup email, ready to send. A draft of your TFS comment if you ask |
| `Mail not here` | Reload, check Junk, search the business name, wait five minutes. Then say late, not fail | What I saw and when |

That is all I need from you. Tell me if you changed any value (business name, partner), because I find the mails by business name.

## What I need from you

- **Outlook stays signed in** in the Cursor browser. It was signed in at 10:02 AM and the inbox loaded. If it asks for the Authenticator, you approve. I never type a code.
- Say `Group 1 done` **after the sponsor finishes DocuSign**. The Welcome mail is sent after that, not before.
- **Milind** gets the client number from me, but you send it (I have no Teams). He can only check ARK after the deployment is verified.
- **Cleanup email** goes after Milind has looked. You press send.

## Mails in your inbox right now (baseline at 10:02 AM)

The newest Welcome mail is the QA one from Thu 11/19, 4:51 PM. QA mails and PRO mails have the **same subjects**. Anything with `QA SWP 1120` in the business name and a time after today's release is a production mail. Anything older is QA.

## Production links

Open only from here. Host must be `retsupport.unqork.io`. No `-qa`, no `-qax`. Stop if the landing title does not match.

'@
$tabToday += (MdText $linksAll)
$tabToday += MdText @'
Source: the DOE Product Links page copy in the knowledge base (PRO rows). I did not open these links, and I have not re-read the SharePoint page for the PRO rows. QA rows were reconfirmed on 2026-11-11. If a link does not load, ask Erik or Aashay for the PRO link.

## Before you start (tick as you go)

'@
$tabToday += Sec '03-run-sheets.md' 2 '0. Before every run' 0 | ForEach-Object { $_ -replace '<h2>0\. Before every run</h2>', '' }
$tabToday += MdText @'

## Order of work

1. After 11:00 AM, once Aashay says the release is in and verified: start **P1**. The advisor part is about 10 minutes.
2. While the P1 mails arrive, start **P2** in a second browser window. The phone code for P2 needs you, so finish P1's sponsor step first.
3. Sponsor part and DocuSign for both. Never click Finish Later or Decline.
4. Say `Group 1 done`, then `Group 2.2 done`.
5. I give you the client number for Milind. You send it.
6. Cleanup email to Operations after Milind looked.

## Still open (from the plan)

- Who reads `recordkeepingEffectiveDate` in PRO. I cannot. Milind checks ARK Document Effective Date.
- Does PRO accept CRD `009211` and SSN area `999`. Untested. Try twice at most, then ask Erik.
- Does inactivating the plan in PRO also cover the Salesforce record, ARK plan, DocuSign envelope, and invoice. Ask Rebecca Wichner.
- Who owns rollback. The Trakit page is empty. Palak and Aashay decide. I do not.
- The plan covers Ameriprise (Group 1) and Group 2.2 only. **Ascensus Group 1** (also template B, "your investment provider") is not in the plan. J.P. Morgan and Pershing are optional.
'@

$tabG1 = @()
$tabG1 += $noteWarn
$tabG1 += MdText @'
# Group 1: P1, Ameriprise Balance Forward, Transfer

Covers **867081** (template B) and **875477** (`recordkeepingEffectiveDate`). When you finish DocuSign, say `Group 1 done`.

## Production link

'@
$tabG1 += MdText ($linkHead + (LinkRow 'P1' 'Group 1, Ameriprise Balance Forward, Transfer' 'Ameriprise' 'Get started with an Ameriprise Individual(k)'))
$tabG1 += MdText @'

## Expected data (what you type, and what the mail must show)

'@
$tabG1 += Sec '02-test-data.md' 3 'P1 - Group 1, Ameriprise, Transfer' 0 | ForEach-Object { $_ -replace '<h3>P1 - Group 1, Ameriprise, Transfer</h3>', '' }
$tabG1 += MdText @'

## Expected Welcome mail: template B

Subject `Welcome to your Individual(k) plan`. This is the mail for story 867081. It is **not** the Set-up mail and not the advisor notice.

| Check | Expect for P1 |
| --- | --- |
| Count and time | **One** Welcome mail, **after** DocuSign finishes |
| From, To | `no-reply@ascensus.com`, `swapnil.patil@ascensus.com` |
| Greeting | `Dear Swapnil Patil,` |
| Plan line | `QA SWP 1120 Ameriprise Transfer IK Plan:` then the 6-digit client number |
| Contribution sentence | "...deposit instructions to **Ameriprise**." Not JP Morgan, not Pershing, not "your investment provider" |
| Fax | `Fax 218-855-6010` is **present** |
| Next Steps | **Absent.** No Fort Washington delivery addresses |
| Phone, email | `877-221-0238`, `individual_k@ascensus.com` |
| Images | Four: Ascensus logo, green peak, QR code (`BalFwdQR.png`), gray pinnacle. No broken image icons |
| Links | "Balance Forward Plan web page" and the QR code open `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/` |
| Footer | "Everyone deserves to feel financially secure." and "Copyright ©2025 Ascensus, LLC" |
| Client number | Same number in the Welcome mail and in the Confirmation mail |

'@
$tabG1 += $mockB
$tabG1 += '<h3>How it looked in Outlook in QA (plan 536668)</h3>' + $shotsB
$tabG1 += MdText @'

## Other mails P1 sends (not the story mail)

| Mail | Subject | Story mail |
| --- | --- | --- |
| Sponsor setup | `Set-up your Individual(k) plan` | No. After the advisor part. Open it and click Get started |
| Advisor notice | `Individual(k) onboarding link sent to QA SWP 1120 Ameriprise Transfer` | No |
| Confirmation | `Confirmation: QA SWP 1120 Ameriprise Transfer Individual(k) onboarding complete` | No |
| DocuSign copy | `Completed: Your documents are ready for download.` | No |
| Prior plan info | `Ascensus Request for Prior Plan Information - <plan>` | No. Transfer only. Note who it went to |

## When you say `Group 1 done`, I send you

1. The verdict for each check above.
2. The client number, to give to Milind.
3. This message, filled in. Click it to copy.

<div class="msg cp" title="Click to copy">Milind, Group 1 Ameriprise transfer test plan from the 11/20 release: client number &lt;client number&gt;, business QA SWP 1120 Ameriprise Transfer, sponsor signed at &lt;time&gt;. Please check ARK Plan &gt; Rules &gt; Compliance &gt; Document Effective Date, and recordkeepingEffectiveDate if you can read it. Expected date 11/20/2026.</div>

I cannot read `recordkeepingEffectiveDate`. Until Milind answers, story 875477 stays `Not run`, not a pass. Expected: `"recordkeepingEffectiveDate": "11/20/2026"` and `"installationType": "Transfer"`. If it says `11/21/2026` and the run was after 7:00 PM Eastern, that is the UTC rollover. Log it as a question, not a fail.

## Run sheet P1

'@
$tabG1 += Sec '03-run-sheets.md' 2 'P1 - Group 1, Ameriprise, Transfer' 1 | ForEach-Object { $_ -replace '<h3>P1 - Group 1, Ameriprise, Transfer</h3>', '' }

$tabG2 = @()
$tabG2 += $noteWarn
$tabG2 += MdText @'
# Group 2.2: P2, Sales Portal, Ascensus Balance Forward, Startup

Covers **867081** (template A). When you finish DocuSign, say `Group 2.2 done`. There is no ARK check for 875477 on this plan.

## Production link

'@
$tabG2 += MdText ($linkHead + (LinkRow 'P2' 'Group 2.2 Sales Portal (Ascensus Balance Forward, Startup)' 'Sales Portal' 'Sales Portal. Employee sign-in (Google) may be asked'))
$tabG2 += MdText @'

## Expected data (what you type, and what the mail must show)

'@
$tabG2 += Sec '02-test-data.md' 3 'P2 - Group 2.2' 0 | ForEach-Object { $_ -replace '<h3>P2 - Group 2\.2[^<]*</h3>', '' }
$tabG2 += MdText @'

## Expected Welcome mail: template A

Subject `Welcome to your Ascensus Individual(k) Plan` (note the capital P and "Ascensus"). This is the mail for story 867081.

| Check | Expect for P2 |
| --- | --- |
| Count and time | **One** Welcome mail, **after** DocuSign finishes |
| From, To | `no-reply@ascensus.com`, `swapnil.patil@ascensus.com` |
| Greeting | `<client number> QA SWP 1120 Ascensus G22 Startup` on **one line**, then `Swapnil Patil,` |
| Next Steps | **Present.** Regular Delivery: Ascensus, LLC, Attn: Individual(k), Box 599, Fort Washington, PA 19034. Overnight Delivery: 575 Pinetown Rd., Unit 599, Fort Washington, PA 19034 |
| Contribution sentence | "...send your contribution dollars with deposit instructions to **your investment provider**." No partner name |
| Fax | **Absent.** Phone `877-221-0238` and `individual_k@ascensus.com` only |
| Images | Four: Ascensus logo, green peak, QR code (`BalFwdQR.png`), gray pinnacle. No broken image icons |
| Links | "Balance Forward Plan web page" and the QR code open `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/` |
| Footer | "Everyone deserves to feel financially secure." and "Copyright ©2025 Ascensus, LLC" |
| Client number | Same number in the Welcome mail and in the Confirmation mail |

'@
$tabG2 += $mockA
$tabG2 += '<h3>How it looked in Outlook in QA (plan 536878)</h3>' + $shotsA
$tabG2 += MdText @'

## Other mails P2 sends (not the story mail)

| Mail | Subject | Story mail |
| --- | --- | --- |
| Sponsor setup | `Set up your Individual(k) plan` | No. Arrives after you click Generate welcome email in the Sales Portal. About a minute in QA |
| Confirmation | `Confirmation: QA SWP 1120 Ascensus G22 Startup Individual(k) onboarding complete` | No |
| DocuSign copy | `Completed: Your documents are ready for download.` | No |

## When you say `Group 2.2 done`, I send you

1. The verdict for each check above.
2. The client number, for the cleanup email.
3. Mail times.

## Run sheet P2

'@
$tabG2 += Sec '03-run-sheets.md' 2 'P2 - Group 2.2' 1 | ForEach-Object { $_ -replace '<h3>P2 - Group 2\.2[^<]*</h3>', '' }

$tabOpt = @()
$tabOpt += $noteWarn
$tabOpt += MdText @'
# Optional: P3 J.P. Morgan and P4 Pershing

Run only if time allows and Operations can clean them up. Both are template B and name their partner. Each needs its own `recordkeepingEffectiveDate` read by Milind or Aashay. Say `P3 done` or `P4 done`.

| Plan | Welcome mail must say |
| --- | --- |
| P3 J.P. Morgan | Plan line `QA SWP 1120 JPM Transfer IK Plan: <client number>`. Sentence names **JP Morgan** |
| P4 Pershing | Plan line `QA SWP 1120 Pershing Transfer IK Plan: <client number>`. Sentence names **Pershing** |

Everything else is as template B in the Group 1 tab.

## Production links

'@
$tabOpt += MdText ($linkHead + (@(
    (LinkRow 'P3' 'Group 1, J.P. Morgan Balance Forward, Transfer' 'J.P.Morgan' 'J.P. Morgan name and logo'),
    (LinkRow 'P4' 'Group 1, Pershing Balance Forward, Transfer' 'Pershing' 'Pershing name and logo')) -join "`n"))
$tabOpt += MdText "`n"
$tabOpt += Sec '02-test-data.md' 3 'P3 (optional)' 0
$tabOpt += Sec '02-test-data.md' 3 'P4 (optional)' 0
$tabOpt += Sec '03-run-sheets.md' 2 'P3 and P4 (optional)' 0

$tabRes = @()
$tabRes += $noteWarn
$tabRes += MdText @'
# Results and cleanup

Yellow cells are yours to type in. They stay in this browser. I fill the verdicts in the repo copy too. No codes, links with tokens, or passwords here.

'@
$tabRes += Sec '04-email-check-and-results-log.md' 2 '3. Verdict table' 0
$tabRes += Sec '04-email-check-and-results-log.md' 2 '4. Results log' 0
$tabRes += MdText "`n"
$tabRes += Sec '08-cleanup-email.md' 2 'Draft for today' 0

$tabFull = @()
$tabFull += MdText @'
# Full documents

Reference copy of every file in this folder. Nothing to fill in here. Results go in the Results tab, ticks go in the Today tab.
'@
$script:noEdit = $true
$nav = New-Object System.Text.StringBuilder
foreach ($f in $files) {
    $lines = [IO.File]::ReadAllLines((Join-Path $here $f), [Text.Encoding]::UTF8)
    $title = ($lines | Where-Object { $_ -match '^# ' } | Select-Object -First 1) -replace '^# ', ''
    $id = $ids[$f]
    [void]$nav.Append('<a href="#' + $id + '">' + (Html $title) + '</a>')
    $tabFull += '<section id="' + $id + '">' + (Convert-Md $lines) + '</section>'
}
$script:noEdit = $false
$tabFull = @('<div class="subnav">' + $nav.ToString() + '</div>') + $tabFull

$tabs = @(
    @{ id = 'today'; name = 'Today'; html = ($tabToday -join "`n") },
    @{ id = 'g1'; name = 'Group 1 (P1 Ameriprise)'; html = ($tabG1 -join "`n") },
    @{ id = 'g22'; name = 'Group 2.2 (P2)'; html = ($tabG2 -join "`n") },
    @{ id = 'opt'; name = 'Optional P3, P4'; html = ($tabOpt -join "`n") },
    @{ id = 'res'; name = 'Results and cleanup'; html = ($tabRes -join "`n") },
    @{ id = 'full'; name = 'Full docs'; html = ($tabFull -join "`n") }
)
$tabBar = New-Object System.Text.StringBuilder
$tabBody = New-Object System.Text.StringBuilder
foreach ($t in $tabs) {
    [void]$tabBar.Append('<button type="button" class="tb" data-tab="' + $t.id + '">' + (Html $t.name) + '</button>')
    [void]$tabBody.AppendLine('<div class="tab" id="tab-' + $t.id + '">' + $t.html + '</div>')
}

$css = @'
body{font-family:Segoe UI,Arial,sans-serif;margin:0;color:#1a1a1a;background:#f6f7f9;line-height:1.45}
header.bar{position:sticky;top:0;background:#12324a;padding:0 14px;display:flex;flex-wrap:wrap;gap:4px;align-items:flex-end;z-index:5}
header.bar .ttl{color:#fff;font-weight:600;font-size:13px;padding:10px 14px 10px 0;margin-right:6px;border-right:1px solid #3d5f7a}
button.tb{background:#244a67;color:#dfeaf3;border:0;padding:9px 16px;font-size:14px;cursor:pointer;border-radius:6px 6px 0 0}
button.tb:hover{background:#2f5d80}
button.tb.on{background:#fff;color:#12324a;font-weight:600}
#reset{margin-left:auto;font-size:12px;margin-bottom:6px}
main{max-width:1180px;margin:0 auto;padding:0 16px 80px}
.tab{display:none;background:#fff;margin:16px 0;padding:6px 22px 22px;border-radius:8px;box-shadow:0 1px 3px rgba(0,0,0,.12)}
.tab.on{display:block}
section{margin:12px 0}
.subnav{display:flex;flex-wrap:wrap;gap:6px 14px;padding:8px 0;border-bottom:1px solid #cfd6dd}
h1{font-size:24px;border-bottom:3px solid #12324a;padding-bottom:6px}
h2{font-size:19px;margin-top:26px;color:#12324a}
h3{font-size:16px;margin-top:20px;color:#1f5f8b}
.tw{overflow-x:auto}
table{border-collapse:collapse;margin:8px 0;width:100%;font-size:14px}
th,td{border:1px solid #cfd6dd;padding:5px 8px;vertical-align:top;text-align:left}
th{background:#e6edf3}
td.ed{background:#fffbe6;min-width:70px}
code.c{background:#eef3f7;border:1px solid #cdd8e1;border-radius:3px;padding:0 4px;cursor:copy;font-family:Consolas,monospace;font-size:13px;word-break:break-word}
code.c:hover{background:#d6ecff}
code.c.done,.cp.done{background:#c8f0c8}
ul.chk{list-style:none;padding-left:4px}
li{margin:3px 0}
input[type=checkbox]{transform:scale(1.25);margin-right:6px}
label:has(input:checked){color:#6a6a6a;text-decoration:line-through}
#toast{position:fixed;bottom:18px;left:50%;transform:translateX(-50%);background:#222;color:#fff;padding:7px 16px;border-radius:6px;opacity:0;transition:opacity .2s;pointer-events:none}
#toast.on{opacity:.95}
.warn{background:#fff3cd;border:1px solid #e0c36a;padding:8px 12px;border-radius:6px}
blockquote{margin:8px 0;padding:6px 12px;border-left:4px solid #1f5f8b;background:#f1f6fa}
.msg{border:1px solid #cdd8e1;background:#f5f9fc;border-radius:6px;padding:10px 12px;margin:8px 0;cursor:copy}
.msg:hover{background:#e3f1ff}
.mail{border:1px solid #b9c3cc;border-radius:8px;background:#fff;max-width:760px;margin:10px 0 4px;overflow:hidden}
.mail .mh{padding:10px 14px;background:#f3f6f9;border-bottom:1px solid #d5dce2}
.mail .subj{font-size:17px;font-weight:600}
.mail .meta{font-size:13px;color:#444;margin-top:4px}
.mail .av{display:inline-block;width:22px;height:22px;border-radius:50%;background:#f4d58d;text-align:center;line-height:22px;font-size:12px;margin-right:4px}
.mail iframe{width:100%;height:780px;border:0;background:#fff}
.note{font-size:13px;color:#555;margin:2px 0 14px}
.shots{display:flex;flex-wrap:wrap;gap:12px}
.shots figure{margin:0;width:calc(50% - 8px);min-width:300px}
.shots img{width:100%;border:1px solid #cfd6dd;border-radius:4px}
.shots figcaption{font-size:12px;color:#444;margin-top:3px}
@media print{header.bar,#toast{display:none}.tab{display:block;box-shadow:none}}
'@

$js = @'
(function(){
var P='prodchk29415:';
function toast(t){var e=document.getElementById('toast');e.textContent=t;e.className='on';clearTimeout(window._t);window._t=setTimeout(function(){e.className='';},1100);}
function copy(t,el){
  function ok(){toast('Copied: '+(t.length>40?t.slice(0,40)+'...':t));el.classList.add('done');setTimeout(function(){el.classList.remove('done');},900);}
  if(navigator.clipboard&&window.isSecureContext){navigator.clipboard.writeText(t).then(ok,function(){fb();});}else{fb();}
  function fb(){var a=document.createElement('textarea');a.value=t;a.style.position='fixed';a.style.opacity='0';document.body.appendChild(a);a.select();try{document.execCommand('copy');ok();}catch(e){toast('Copy failed. Select the text and press Ctrl+C');}document.body.removeChild(a);}
}
document.addEventListener('click',function(e){
  var c=e.target.closest&&e.target.closest('code.c');if(c){copy(c.textContent,c);return;}
  var m=e.target.closest&&e.target.closest('.cp');if(m){copy(m.textContent,m);return;}
  var a=e.target.closest&&e.target.closest('a[href^="#"]');
  if(a){var id=a.getAttribute('href').slice(1);var t=document.getElementById(id);if(t){var tab=t.closest('.tab');if(tab){e.preventDefault();show(tab.id.replace('tab-',''));t.scrollIntoView();}}}
});
function show(id){
  document.querySelectorAll('.tab').forEach(function(t){t.classList.toggle('on',t.id==='tab-'+id);});
  document.querySelectorAll('button.tb').forEach(function(b){b.classList.toggle('on',b.getAttribute('data-tab')===id);});
  localStorage.setItem(P+'tab',id);window.scrollTo(0,0);
}
document.querySelectorAll('button.tb').forEach(function(b){b.addEventListener('click',function(){show(b.getAttribute('data-tab'));});});
show(localStorage.getItem(P+'tab')||'today');
document.querySelectorAll('input[type=checkbox][data-k]').forEach(function(b){
  var k=P+b.getAttribute('data-k');b.checked=localStorage.getItem(k)==='1';
  b.addEventListener('change',function(){localStorage.setItem(k,b.checked?'1':'0');});
});
document.querySelectorAll('td.ed').forEach(function(c){
  var k=P+c.getAttribute('data-k');var v=localStorage.getItem(k);if(v)c.textContent=v;
  c.addEventListener('input',function(){localStorage.setItem(k,c.textContent);});
});
document.getElementById('reset').addEventListener('click',function(){
  if(confirm('Clear every checkbox and every typed result on this page?')){Object.keys(localStorage).forEach(function(k){if(k.indexOf(P)===0)localStorage.removeItem(k);});location.reload();}
});
})();
'@

$html = @"
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>Prod checkout - Trakit 29415 - 2026-11-20</title>
<meta name="viewport" content="width=device-width,initial-scale=1">
<style>$css</style></head>
<body>
<header class="bar"><span class="ttl">PROD CHECKOUT &middot; Trakit 29415 &middot; 11/20</span>$($tabBar.ToString())<button id="reset" type="button">Reset checkboxes and notes</button></header>
<main>
<p class="note">Built from the repo files on $(Get-Date -Format 'yyyy-MM-dd HH:mm'). DOE Production Checkout Agent. Edit the markdown files, then run Build-DayOfHtml.ps1.</p>
$($tabBody.ToString())
</main>
<div id="toast"></div>
<script>$js</script>
</body></html>
"@
$out = Join-Path $here 'prod-checkout-day-of.html'
[IO.File]::WriteAllText($out, $html, $enc)
Write-Host "Wrote $out ($($script:cb) checkboxes, $($script:ec) editable cells, $($tabs.Count) tabs)"
