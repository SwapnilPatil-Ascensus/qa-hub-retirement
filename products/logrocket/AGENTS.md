# LogRocket QA — agent guide (Inside QA Hub)

Workspace: `C:\Development\workspace\qa-hub\products\logrocket` (Unified root: `C:\Development\workspace\qa-hub`). This folder checks LogRocket session replay. It does not create the onboarding session. That happens in DOE or IST first.

| If the session came from | Run it in |
| --- | --- |
| Group 1, Group 2, or Group 2.2 | `..\doe` (`Open-QaApp.ps1`) |
| IST | `..\ist` |

Then come back here. The story record goes in `releases/<year>/sprint-<n>/stories/<story-id>-<slug>/`.

## Start every session here

1. `STATE-OF-WORK.md` — what is verified, what is blocked, what is next. LogRocket sign-in is blocked from the integrated browser (Microsoft error 53003 on 2026-11-17).
2. `..\..\docs\ACCESS-AND-LOGINS.md` — check access before you plan a review.
3. `..\..\.cursor\skills\logrocket-qa\SKILL.md` — the steps for a masking check.

Prompts for resuming, a new check, and a handover: `..\..\docs\PROMPTS.md`.

## Rules

- QA project `smallbusinessonboarding-qa` only. Sessions: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions
- A field you typed is a pass when the replay shows it masked. Cleartext is a fail. Empty, when a value was typed, is also a note for the developers. Do not paste the cleartext value into the comment.
- Do not update TFS. Draft the comment in the story folder. Swapnil pastes it and closes the task.
- The parent story stays open when other group tasks are still open.

## Documentation standard (every retest)

- Capture screenshots **even when masking Passes**. People need to see how it looked.
- Evidence folders per flow (e.g. `AscensusBF-Transfer`, `AscensusBF-Startup`, `ShareBuilder-Group-AddEmployee`). Leave a flow folder empty only if that flow was not run.
- Always ship a full `deliverables/` pack: HTML (with images + **LogRocket session link**), STEPS-what-we-did, test plan, TFS paste, ATTACH list, Word `.docx`, and `images/`. Do not skip docs because it worked.

## Current story

`releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/` is story 879035. Today's tasks are 887606 (Group 1) and 887607 (Group 2). Task 887608 (Group 2.2 and Sales Portal) is not in that pass.

## QA Hub

One local app over all QA repos: `C:\Development\workspace\qa-hub` (`.\Start-QaHub.ps1`, http://localhost:5090). See its `RUN.md`. Story records still go in this repo.

## Report standard

Every story or check ends in one report: story header, one tab per partner or session group, DOE plan ids first in each tab, an execution verdict per plan, captions under every image, a Word copy with 0.5 in margins. Mask PROD values in images. Layout and rules: `docs/REPORT-STANDARD.md`. Library `scripts/QaReport.ps1`, starter `scripts/StoryReport.template.ps1`. Canonical copy is in the DOE repo.
