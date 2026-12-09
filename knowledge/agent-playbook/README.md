# Agent playbook

How any agent picks up Swapnil Patil's Retirement QA work without losing the thread. This folder is the map. The work itself happens in QA Hub (`C:\Development\workspace\qa-hub`).

## Start here, in this order

1. [../WHERE-WORK-GOES.md](../WHERE-WORK-GOES.md) — which repo a story belongs to.
2. The product repo's `AGENTS.md`, then its `Docs/STATE-OF-WORK.md` (or `STATE-OF-WORK.md`).
3. [access-and-logins.md](access-and-logins.md) — what you can reach, and what only Swapnil can unlock.
4. The skill for the job. See the table.
5. For DOE: `Docs/PLAN-LEDGER.md` before you create any plan.

## Product repos and their skills

| Work | Folder | Skills |
| --- | --- | --- |
| IST | `C:\Development\workspace\qa-hub\products\ist` | `.cursor/skills/ist-qa`, `.cursor/skills/ist-release` |
| DOE (Group 1, Group 2, Group 2.2, sponsor email, onboarding) | `C:\Development\workspace\qa-hub\products\doe` | `.cursor/skills/doe-qa`, `.cursor/skills/doe-release` |
| LogRocket masking and replay | `C:\Development\workspace\qa-hub\products\logrocket` | `.cursor/skills/logrocket-qa` |
| **Production release checkout** (DOE, Swapnil runs PRO, agent reads Outlook) | `C:\Development\workspace\qa-hub\products\doe` | `.cursor/skills/doe-prod-checkout` (DOE Production Checkout Agent, separate from the QA agents) |

A user-level skill, `qa-session-start`, sits in `C:\Users\swpatil\.cursor\skills\` and points here, so an agent opened in any folder finds this page.

## What is in this folder

| File | Use |
| --- | --- |
| [access-and-logins.md](access-and-logins.md) | Every system, how it signs in, how to prove it, today's status |
| [prompts.md](prompts.md) | Copy-paste prompts: resume, verify access, new story, run a plan, triage, handover |
| [templates/state-of-work.md](templates/state-of-work.md) | Shape of a state-of-work file |
| [templates/story-readme.md](templates/story-readme.md) | Shape of a story folder README |
| [templates/run-log.md](templates/run-log.md) | One block per run |
| [templates/report-standard.md](templates/report-standard.md) | **Standard for every story report**: one HTML with a tab per form or app, Word copy, colours, image captions, PDF names. Starter script and library are in the same folder |

The TFS comment templates are in `../team-ravens/06-ado-work/templates/`.

## The habits that keep work from getting lost

1. **Write the plan down when it exists.** A plan id goes in the ledger the minute it appears, with the story id. Plans nobody wrote down were mistaken for finished ones.
2. **Say what you did not check.** Every state file has a Not verified section. `Not run` stays `Not run`.
3. **Refresh from the system, not from memory.** `Get-QaPlanStates.ps1` for plans. A fresh mail read for mail. A fresh pull for TFS.
4. **Hand over before the context runs out.** Use the handover prompt. Update the state file, the ledger, and the story folder. Then stop.
5. **Never write a secret.** No password, token, OTP, real SSN, or real account number in any file.
6. **QA only, and TFS is Swapnil's.** Draft the comment. He pastes it.

## Where things were last verified

| Item | Date | Where |
| --- | --- | --- |
| Access check | 2026-11-19 | [access-and-logins.md](access-and-logins.md) |
| DOE plans from 2026-11-18 and 2026-11-19 | 2026-11-19 | `products/doe/Docs/PLAN-LEDGER.md` |
| IST behavior | 2026-11-18 | `products/ist/Docs/STATE-OF-WORK.md` |
| LogRocket | 2026-11-17 | `products/logrocket/STATE-OF-WORK.md` |
| Sponsor Complete Welcome email, story 867081 | 2026-11-12 | `products/doe/releases/2026/sprint-110/stories/867081-sponsor-complete-email/` |

## Last session

Stopped 2026-11-20 evening for shutdown. Start next time at [RESUME-2026-11-20.md](RESUME-2026-11-20.md).
