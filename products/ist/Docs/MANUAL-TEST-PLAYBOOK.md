# Manual test playbook

QA only. Use this when you are in the browser and a script is not. Record the command center id, the investment id, the proposal id, and whether the open was the first. A result without those four is not a result we can trust later.

## Before you start

1. Corporate network.
2. `.\Start-IstStudio.ps1` and http://localhost:5088 shows **QA API reachable**.
3. Read the story's acceptance criteria. Number them in the release analysis if they are written as a paragraph.
4. Read the command center flags for the row you will use. The steps below are the Custom path, row 23. If a flag is Fixed, PickOne, NotAllowed, or NotApplicable, write the expected screen from the flag before you click. `Docs/IST-QA-REPORT.md` has the flag table.
5. One fresh link per first-open case. Reusing `cd52e18c` is a second open. That investment was already walked on 2026-11-13.

## Create the link

1. Command center row **23** unless the story names another product.
2. Plan type `401(k)`. Managed account `None`. Business name can stay `Swapnil Review Models`. The studio appends the proposal id.
3. Advisor email `swapnil.patil@ascensus.com`.
4. **Create QA link**.
5. Check the returned `commandCenterCode` is 23. If it is not, stop and say so. Do not walk the wrong shape.
6. Copy the investment id and the proposal id into the release `README.md` test-data table. Do not copy the portal link into a file you will commit.

## Open IST

1. Open the portal link. It redirects to Unqork. There is no password.
2. You should see **Let's get started!** The welcome line includes the business name, which includes the proposal id.
3. If the page is already past the landing step, this is not a first open. Make another link.

## Custom path

Stop on Review. Do not click Submit unless the story says to finish the investment.

| Step | Screen | Do this | Pass looks like |
| --- | --- | --- | --- |
| 1 | Let's get started | Let's do it | Moves to lineup setup |
| 2 | How would you like to set up your fund lineup | Start with a blank fund list, Save and continue. Favorite cases: pick the favorite instead | Save takes about 1 to 2 seconds, then the next screen |
| 3 | Use this saved favorite | Only if you picked a favorite. Make edits, or use with no changes | The story says which |
| 4 | Build a fund lineup | Search a ticker, press Enter, click the suggestion if it stays unselected. Add at least 3. `VFIAX`, `VTSAX`, `VBTLX` worked on code 23 | Counter matches the funds. Fewer than 3 blocks Save and continue: "You must select at least 3 investments." |
| 5 | Model portfolios | No, unless the story is about models. Save and continue | Next screen is the plan default |
| 6 | Plan default | Target date series, or one fund. Save and continue | Target date opens Create target date series. One fund skips it |
| 7 | Create target date series | Birth Year. First End Year 1940. Increment 3, 5, 10, or 15. No-date-of-birth default is one lineup fund. Set each band. Answer auto-transfer Yes or No | First End Year stays empty until the basis is set. The no-date-of-birth list is only lineup funds. Band rows are the grid |
| 8 | Forfeiture and AFCA | Pick a designated fund for each account the screen shows | Both are Custom on row 23, so both should be choosable. This screen was not walked on 2026-11-13. Treat a surprise as unverified, then compare it to the flags |
| 9 | Review the plan | Read the four areas. Download only if the story asks | Do not click Submit |

Back returns to the previous step. Refresh and reopening the same link resume the saved step. LogRocket records the QA session. That is expected. Do not paste production data into the page.

## Favorite and first-open cases

Story 888041 is the pattern. Read `releases` source if you pull it, or the discussion already captured under `Docs` notes in `STATE-OF-WORK.md`.

1. You need a saved favorite whose target-date series uses the same funds as its lineup. Confirm the favorite on the investment you just created (`GET /investments/{id}/favorites`, or the favorite list on the setup screen). Do not assume `invt12` is the right favorite for a different story.
2. New link. First open. Let's do it. Use the favorite. Make edits. Remove one lineup fund that the target-date bands still use. Keep target date as the default.
3. On Create target date series, first open, the expected error is: "A fund that was previously selected is no longer available. Please make a different selection." The removed fund's band should be an empty red dropdown. Save and continue should be blocked.
4. Known wrong behaviour, from the story, not from our walk: on the first open the error is missing and save is allowed. The second open of the same link shows the error. If you see that, it is a fail of the fix, and you must say which open it was.

## What to write down

For each case, in that story's `test-cases.md` under `releases/<year>/sprint-<n>/stories/<story>/`:

- Type: Positive, Negative, Boundary, Resume, Regression, or Data.
- Preconditions, steps, expected, **actual**.
- Result: Pass, Fail, Blocked, or Not run. Not run stays Not run.
- Evidence file name. Screenshot the screen with the step visible. Redact the token if a URL is in the shot.

Then fill the HTML comment in the story folder. You open it, click Copy comment, and post it.

## Negative checks worth doing on every story

- One fewer fund than the screen allows, then the minimum.
- Remove a value that an earlier step already saved, then go forward.
- Leave and reopen the same link.
- Repeat the story's key step on a brand-new link and on a second open.
- Browser Back and Refresh in the middle of a step.
- A ticker that is not on the eligible list. It must not land on the lineup.
- The command center row the story actually needs, not only row 23.

## After the session

- Update the release README verdict and the test-data table.
- If you learned a new screen fact, add it to the walk file or to `STATE-OF-WORK.md`. Do not upgrade a guess into a verified line.
- Close the studio when you are done. It is a local process on port 5088.
