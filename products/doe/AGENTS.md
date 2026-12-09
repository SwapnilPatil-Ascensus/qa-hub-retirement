# DOE QA — agent guide (Inside QA Hub)

Workspace: `C:\Development\workspace\qa-hub\products\doe` (Unified root: `C:\Development\workspace\qa-hub`). QA only. Never open a PRO host (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`).

When Swapnil gives a DOE story or task, the record goes in `releases/<year>/sprint-<n>/stories/<story-id>-<slug>/` inside `products/doe/`. Do not write that record into `knowledge/`.

## Start every session here

1. `Docs/STATE-OF-WORK.md` — what is verified, what is not, what is next.
2. `Docs/PLAN-LEDGER.md` — every plan that exists and whether it finished. Run `.\Get-QaPlanStates.ps1` to refresh it.
3. Check access: `..\..\docs\ACCESS-AND-LOGINS.md`. If a sign-in is needed, stop and ask Swapnil. Do not type a password.
4. Then the unified skill under `..\..\.cursor\skills\`:

| Skill | When |
| --- | --- |
| `..\..\.cursor\skills\doe-qa\SKILL.md` | Any DOE question, run, plan, mail, DocuSign, or database check |
| `..\..\.cursor\skills\doe-release\SKILL.md` | A story or task id, or "work the release" |
| `..\..\.cursor\skills\doe-prod-checkout\SKILL.md` | **DOE Production Checkout Agent.** Release-day checkout in PRO that Swapnil runs himself ("Group 1 done", "Group 2.2 done", a Trakit number). Never opens PRO. |

Copy-paste prompts are in `..\..\docs\PROMPTS.md`.

## How to run

`.\Open-QaApp.ps1 -List` then `-Group` and `-App`. Group 1 is Individual(k) on `retsupport-qax`. Group 2 is ShareBuilder or BAML. Group 2.2 is the Sales Portal on `retsupport-qax`.

A LogRocket check is done in `..\logrocket\` (`C:\Development\workspace\qa-hub\products\logrocket`). Run the DOE path here, note the time and partner, then continue there.

## Scripts here

| Script | What it does |
| --- | --- |
| `Open-QaApp.ps1` | Opens one QA app. No password |
| `Get-QaPlanStates.ps1` | Read-only. Recent plans, Complete or Not final |
| `Get-QaSql.ps1` | Read-only. Ping, one onboarding, one OTP row |
| `Get-QaOtp.ps1` | Read-only. One-time code for one onboarding. Show in chat only |
| `tools/QaReport.ps1` | Report library: one model gives a tabbed HTML and a Word file. Start from `tools/StoryReport.template.ps1` |

## Report standard

Every story ends in one report: story header, one tab per form or app, plan and onboarding ids first in each tab, an execution verdict per plan, before/after/PROD comparison, captions under every image. Layout, colours, image masking and PDF names are in `Docs/REPORT-STANDARD.md`. Build it with `build-report.ps1` (template: `tools/StoryReport.template.ps1`).

## What not to do

- Do not update, comment on, or close a TFS work item. Draft the comment in the story folder. He pastes it.
- Do not copy a password, a portal token, an OTP, or a cleartext SSN into a file.
- Do not create a plan without adding it to `Docs/PLAN-LEDGER.md`.
- Do not reuse an onboarding that is Not final. Start a new one.
- Do not treat `design/` as a built framework. It is the design. The things that run today are the scripts above.

## Stories already in this repo

- `releases/2026/sprint-111/prod-checkout-trakit-29415/` — production checkout for the 2026-11-20 release. Open `prod-checkout-day-of.html`. Run by the DOE Production Checkout Agent.
- `releases/2026/sprint-110/stories/867081-sponsor-complete-email/` — task 889305. Read it before retesting that email.
- `releases/2026/sprint-111/stories/875477-recordkeeping-effective-date/` — in progress. See `Docs/STATE-OF-WORK.md` for what is missing.
- `releases/2026/sprint-112/stories/882650-advisor-fee-options/` — Group 2.2 Advisor Fee forms (Individual(k), Essentials Group, Raymond James). Open `882650-Advisor-Fee-Options-QA-Report.html` (three tabs). Template PASS, field merge FAIL on all three. Reference build for the report standard.

## QA Hub

One local app over all QA repos: `C:\Development\workspace\qa-hub` (`.\Start-QaHub.ps1`, http://localhost:5090). See its `RUN.md`. Story records still go in this repo.
