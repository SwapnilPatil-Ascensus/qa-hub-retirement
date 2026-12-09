# Copy-Paste Agent Prompts (QA Hub)

> Point any session at `C:\Development\workspace\qa-hub`. All product paths, templates, and docs live here.

## 1. Morning / Resume Session
```text
Resume QA work in C:\Development\workspace\qa-hub. Read AGENTS.md, check products/doe/Docs/STATE-OF-WORK.md, products/ist/Docs/STATE-OF-WORK.md, products/logrocket/STATE-OF-WORK.md, and docs/ACCESS-AND-LOGINS.md. Summarize active Current stories and tell me if any browser sign-in is needed. QA only. Never open PRO or modify TFS.
```

## 2. New Story (DOE, IST, or LogRocket)
```text
New <DOE | IST | LogRocket> story <story-id> in Sprint <n>. Read C:\Development\workspace\qa-hub\AGENTS.md and the product skill under .cursor/skills/. Pull TFS read-only, create the story folder under products/<product>/releases/2026/sprint-<n>/stories/<id>-<slug>/, draft test-plan.md and test-cases.md, refresh templates/Build-StoriesHome.ps1, and stop for review before testing.
```

## 3. Build Final Story Report (HTML + Word with Headers & Page X of Y + TFS Draft)
```text
Build the final report for story <story-id> using templates/StoryReport.template.ps1, templates/QaReport.ps1, and templates/REPORT-STANDARD.md. Ensure every tab shows plan/onboarding IDs first, execution verdict, light-blue masked PROD comparisons, captions under screenshots, Word running header + Page X of Y footer, and <taskId>-tfs-comment.html. Refresh templates/Build-StoriesHome.ps1 when done.
```

## 4. Archive a Story Implemented in PROD
```text
Story <story-id> is implemented in PROD. Mark it archived in hub-data/story-status.json and run templates/Build-StoriesHome.ps1 so it appears under the Archived tab on the Stories Homepage and QA Hub.
```

## 5. Run DOE SQL / OTP / Plan States
```text
Run products/doe/Get-QaPlanStates.ps1 to refresh products/doe/Docs/PLAN-LEDGER.md, or products/doe/Get-QaOtp.ps1 for onboarding <guid> (display OTP in chat only — never write OTPs or tokens to disk).
```

## 6. Run DOE Production Release Checkout (Swapnil Runs PRO; Agent Reads Mail Only)
```text
Start DOE Production Checkout Agent (.cursor/skills/doe-prod-checkout/SKILL.md). Verify Outlook Web is signed in. Do NOT open PRO. Wait for me to announce "Group 1 done" or "Group 2.2 done", compare the Welcome email against Template B or A, extract the client number for Milind, and draft the Operations cleanup mail.
```

## 7. Rebuild QA Hub From Scratch (Disaster Recovery)
```text
Follow C:\Development\workspace\qa-hub\docs\AI-REBUILD-BLUEPRINT.md to verify or reconstruct the QA Hub directory tree, Start-QaHub.ps1 server, ui/ application, templates/QaReport.ps1, templates/Build-StoriesHome.ps1, and consolidated skills/rules. Keep QA-only and zero-secret rules strictly enforced.
```
