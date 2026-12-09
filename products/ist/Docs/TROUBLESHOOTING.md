# Troubleshooting

QA only. If the fix would be "try another environment" or "post the comment for me", do not. Stop and say what blocked you.

## Studio

| What you see | What it means | What to do |
| --- | --- | --- |
| Blank page, pill says Checking QA API | First load is still reading the 314-row index and the health call | Wait a few seconds and refresh once. A healthy page shows Create a link, row 23, and QA API reachable |
| QA API unreachable | Corporate network, VPN, or the QA host is down | Open the Swagger index in the browser. If that fails, the studio cannot create a link either |
| 401 or 403 from the API | The open access we had on 2026-11-13 is gone | Stop. Ask. Do not copy browser cookies into the studio |
| 400 on create | The payload is not a real command center row | Read the response body once. Change the row, not random product fields. `/commandcenter/options` is legal values, not legal combinations |
| Returned code is not the row you picked | QA matched a different row | Trust the GET. Say the mismatch. Do not walk it as if it were the row you wanted |
| Asset-band row will not create | The sheet has a text band. The API wants `estimatedAssets` as a number | Leave it. Do not invent the number |
| Port 5088 already in use | A studio is already running | Use the one that is running, or stop that process and start again |
| Create button does nothing | The page script failed or the health call hung | Check the browser console. `GET http://localhost:5088/api/health` should return JSON |

The host guard in `IstStudio/Program.cs` throws if the configured host is not `internal-api-qa.ascensus.com`. That is intentional.

## IST in the browser

| What you see | What it means | What to do |
| --- | --- | --- |
| Portal link opens straight into a later step | The link was already walked. Progress auto-saves | Make a new link if the case needs a first open |
| Ticker typed, lineup unchanged | The Unqork `ui-select` did not commit | Press Enter, or click the visible suggestion row |
| Save and continue blocked at 1 or 2 funds | Working rule: at least 3 investments | Add a third eligible ticker |
| First End Year dropdown is empty | Basis is not set yet | Choose Birth Year or Retirement Year first |
| A screen from the Custom path is missing | The flags may be Fixed, PickOne, NotAllowed, or NotApplicable | Read `commandCenterCode` and the experience flags on the GET before you call it a bug |
| Favorite you expected is not listed | Favorites are per investment and command center code | Load favorites for this investment. `invtOpt12` is not the code 23 list |
| Error on a removed fund appears only on the second open | The 888041 defect, if you are on an unfixed build | Record first open and second open separately. Do not "confirm" it by reusing a spent link and calling that the first open |
| Submit was clicked | That investment is finished | Do not keep using it for in-progress cases. Say that Submit happened |

LogRocket traffic to `r.lr-ingest.io` on `smallbusinessonboarding-qa` is normal for this QA page.

## Scripts and TFS

| What you see | What it means | What to do |
| --- | --- | --- |
| Get-MyIstStories returns items whose titles say QA Testing | Your assignment is often the task, and the story title is on the parent | Use `-All` and read the Parent column. Pass the story id, or the task id, to New-Release |
| A story you expected is missing | The filter is a guess, or the item is not assigned to you | Run with `-All`. If it is still missing, it is not assigned to the Windows account you are using |
| Get-Story takes about a minute | TFS plus comments or revision history | Let it finish. Re-run to refresh. Do not hand-edit `source/<id>/story.md` |
| 401 from TFS | Windows auth did not flow | Run the script in a normal PowerShell window on the domain machine. Do not put a password in the script |
| New-Release says the folder exists | It will refresh the TFS pull and keep your edited documents | Use `-Force` only when you mean to throw away the generated analysis and cases |

`Get-Story.ps1` and `Get-MyIstStories.ps1` do not update, comment, or transition work items. WIQL is a query.

## PowerShell

Do not build JSON with `\"` inside a double-quoted PowerShell string. Write the body to a file and send it with `curl.exe --data-binary @file`, or use `Invoke-RestMethod` and `ConvertTo-Json`. `curl` in PowerShell is an alias of `Invoke-WebRequest`. Call `curl.exe` when you want curl.

## Git

`IstStudio/App_Data/runs.json`, `Docs/_probe/`, `releases/_inbox/`, and `docs/walks/*-raw.json` are gitignored because they hold tokens or scratch pulls. If a screenshot shows `token=` in the address bar, crop it or drop it before you commit.
