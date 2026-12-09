# Prompts

Copy one, fill the braces, send it. Each assumes the agent can read the files it names.

## Resume a session (any product)

```
Resume QA work. Read, in order: AGENTS.md, the product repo's Docs/STATE-OF-WORK.md, and (DOE only) Docs/PLAN-LEDGER.md.
Then run the access check in C:\Development\workspace\qa-hub\docs\ACCESS-AND-LOGINS.md and tell me what works and what needs me to sign in.
Do not start a run until I confirm. QA only. Do not touch TFS.
```

## Verify access only

```
Check every login in retirement/agent-playbook/access-and-logins.md. Run the proof for each one. Leave any sign-in page open and tell me which tab. Update the Status column only with what you saw today.
```

## New DOE story or task

```
New DOE item {id}. Follow C:\Development\workspace\qa-hub\.cursor\skills\doe-release\SKILL.md.
Pull it read-only, pull the parent, analyse, write test-plan and test-cases, and stop before you run anything. Show me the cases.
```

## New IST story or task

```
New IST item {id}. Follow C:\Development\workspace\qa-hub\.cursor\skills\ist-release\SKILL.md.
Run scripts/Get-MyIstStories.ps1 -All first so we agree which item this is. Then scaffold, analyse, and stop before the walk.
```

## New LogRocket check

```
LogRocket item {id}. Follow C:\Development\workspace\qa-hub\.cursor\skills\logrocket-qa\SKILL.md.
The session comes from DOE or IST. Tell me which plan and which time to look at. Check I can reach the QA LogRocket project before we build anything.
```

## Run a Group 1 onboarding

```
Run one {Ameriprise | J.P. Morgan | Pershing | Ascensus Balance Forward} onboarding in QA for story {id}. Follow the doe-qa skill.
First run Get-QaPlanStates.ps1 and tell me what already exists. Use data not already in qa-tester-profile.md.
Add the plan to Docs/PLAN-LEDGER.md as soon as it has an id. I will enter any phone code. Stop at "You're all set" and check the Welcome mail against template B.
```

## Run Group 2.2

```
Run Ascensus IK Direct Balance Forward through the QA Sales Portal for story {id}. Follow the doe-qa skill, Group 2.2 section.
Confirm the Sales Portal is signed in first. I will enter the phone code. After DocuSign, find the Welcome mail and compare it to template A.
```

## Triage plans that did not finish

```
Run Get-QaPlanStates.ps1 -SinceHours {n}. List every Not final plan, the state it stopped at, and which story it belonged to if the ledger says. Do not resume or delete anything. Tell me which ones look intentional and which look stuck, and what you could not tell.
```

## End of session handover

```
Before we stop: refresh Docs/PLAN-LEDGER.md from the database, update Docs/STATE-OF-WORK.md with what you verified and what you did not, put new synthetic data in qa-tester-profile.md, and make sure any comment draft is in the story folder.
Then tell me, in five lines, where the next session starts.
```

## Production release checkout (separate agent)

```
You are the DOE Production Checkout Agent (skill doe-prod-checkout in C:\Development\workspace\qa-hub\.cursor\skills\doe-prod-checkout). Read the skill, products/doe/Docs/STATE-OF-WORK.md, and the release folder README. Check Outlook on the web is signed in. Do not open PRO. I run PRO. Wait for me to say "Group 1 done" or "Group 2.2 done", then read the mails, compare them with template B or A, and give me the client number for Milind.
```

## Read a mail against a template

```
Open the Welcome mail for plan {id} in Outlook on the web. Compare it to template {A|B} in C:\Development\workspace\qa-hub\.cursor\skills\doe-qa\SKILL.md. Report subject, greeting, Next Steps, contribution sentence, fax, phone, email, and the four images. Screenshot the proof. Do not paste any code or token.
```

## Build the story report (any product)

```text
Build the final report for story <id> in <repo>. Follow Docs/REPORT-STANDARD.md (copy: agent-playbook/templates/report-standard.md): story header with What I need to do and the verdict table, one tab per form/app, plan and onboarding ids first in each tab, an execution verdict table per plan, before/after/production comparison, captions under every image, Word copy with 0.5 in margins, PDFs named per the standard. Mask production values. No secrets. Do not run the application and do not update TFS.
```r
