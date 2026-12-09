# Where the work goes

This knowledge base is the map. It is not the place a story's screenshots, emails, test cases, or run notes are written.

All three products live in QA Hub (`C:\Development\workspace\qa-hub`). Open the product folder that matches the story. Each one uses the same shape: `releases/2026/sprint-<n>/stories/<story-id>-<slug>/`. The separate knowledge-base repo `C:\Development\workspace\qa-automation-kb` stays where it is.

| You were given | Open this folder | What you run |
| --- | --- | --- |
| An IST story or task (fund lineup, favorite, target date, command center, portal link) | `C:\Development\workspace\qa-hub\products\ist` | `.\Start-IstStudio.ps1`, then http://localhost:5088 |
| A DOE story or task (Group 1, Group 2, Group 2.2, Sales Portal, sponsor email, onboarding) | `C:\Development\workspace\qa-hub\products\doe` | `.\Open-QaApp.ps1 -List` |
| A LogRocket story or task (masking, session replay, empty or cleartext fields) | `C:\Development\workspace\qa-hub\products\logrocket` | The DOE or IST session first, then the QA LogRocket project |

A LogRocket task still starts in DOE or IST, because that is what creates the session. The notes from the replay are written in the LogRocket folder. Start the hub with `C:\Development\workspace\qa-hub\Start-QaHub.ps1` (`http://qahub.localhost` or `http://localhost:5090`).

## How to start, resume, and hand over

[agent-playbook/README.md](agent-playbook/README.md) has the access check, the prompts, and the templates. Each product folder keeps its own state-of-work file, and DOE keeps a plan ledger. Read them before you act, and update them before you stop.

## What stays in this repo

Product background, people, meetings, the QA link notes under `retirement/team-ravens/`, and this map. The comment templates under `retirement/team-ravens/06-ado-work/templates/` stay here so every product repo can use the same shape. Filled-in stories do not.

## Stories that already moved

| Story | Now lives in |
| --- | --- |
| 890140 IST modules yet to be promoted, task 893180 | `products\ist\releases\2026\sprint-110\stories\893180-ist-module-promotion-review` |
| 888043 saved favorite, task 890089 | `products\ist\releases\2026\sprint-110\stories\888043-saved-favorite-first-10-funds` |
| 888041 favorite target-date deleted fund | `products\ist\releases\2026\sprint-110\stories\888041-favorite-target-date-deleted-fund` |
| 889111 fund lineup upload cancel, task 889328 | `products\ist\releases\2026\sprint-110\stories\889111-fund-lineup-upload-cancel` |
| 867081 Sponsor Complete email, task 889305 | `products\doe\releases\2026\sprint-110\stories\867081-sponsor-complete-email` |
| 875477 blank recordkeepingEffectiveDate, task 890361 | `products\doe\releases\2026\sprint-111\stories\875477-recordkeeping-effective-date` |
| Production checkout for Trakit 29415 (release 2026-11-20), stories 867081 and 875477 | `products\doe\releases\2026\sprint-111\prod-checkout-trakit-29415` (Swapnil runs PRO himself. Open `prod-checkout-day-of.html`. Run by the **DOE Production Checkout Agent**, skill `.cursor\skills\doe-prod-checkout`, a separate agent for every production release) |
| 879035 LogRocket, tasks 887606 and 887607 | `products\logrocket\releases\2026\sprint-110\stories\879035-logrocket-sbr-masking` |

## Rules that apply in all three

- QA only. Do not open PRO.
- Do not update TFS from the agent. Draft the comment in the story folder. Swapnil pastes it.
- Do not put a password, a portal token, or a cleartext SSN in any of the repos.

## Order when a new story arrives

1. Read the work item.
2. Pick the folder from the table. A task named "QA Testing" follows its parent story.
3. Create `releases/2026/sprint-<n>/stories/<id>-<slug>/` if it is not there.
4. Write the plan and the cases, run the app from that project, and put evidence in that story folder.
5. Come back to this file only if the map itself is wrong.
