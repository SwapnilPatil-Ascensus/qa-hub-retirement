# DOE runbook (Group 1, Group 2, Group 2.2)

Folder inside QA Hub: `C:\Development\workspace\qa-hub\products\doe`. QA only. Never open a PRO host (`retsupport.unqork.io`, or `secure.ascensus.com` without `-qa`). No password, token, OTP or cleartext SSN in any file.

## Groups

| Group | What | Where it runs |
| --- | --- | --- |
| 1 | Individual(k): Victory, Ameriprise, Pershing, J.P. Morgan, Ascensus Balance Forward, Daily LC, Daily Fee Based, State Farm | `retsupport-qax` |
| 2 | ShareBuilder simulator, BAML Individual(k), BAML Group | `retsupport-qax`, `secure-qa` |
| 2.2 | Sales Portal | `retsupport-qax` |

## Run an app

- From QA Hub: **DOE Hub -> QA Apps** has Open buttons for each QA URL.
- From PowerShell:

```powershell
cd C:\Development\workspace\qa-hub\products\doe
.\Open-QaApp.ps1 -List
.\Open-QaApp.ps1 -Group 1 -App Ameriprise
.\Open-QaApp.ps1 -Group 2 -App BamlIk
.\Open-QaApp.ps1 -Group 2.2 -App SalesPortal
```

ShareBuilder: pick SoloK Plus. A credit-card prompt means the wrong product.

## Start every session

1. `products\doe\Docs\STATE-OF-WORK.md` and `products\doe\Docs\PLAN-LEDGER.md`. `.\products\doe\Get-QaPlanStates.ps1` refreshes the ledger.
2. Check access: `docs\ACCESS-AND-LOGINS.md`. If a sign-in is needed, stop and ask Swapnil.
3. Do not reuse an onboarding that is Not final. Do not create a plan without adding it to the ledger.

## A story

Record goes in `products\doe\releases\<year>\sprint-<n>\stories\<story id>-<slug>\`: README, story, task, test plan, test cases, observations, source, evidence, `<id>-<slug>-QA-Report.html`, `<id>-<slug>-QA-Report.docx` (built via `templates\QaReport.ps1`), and `<taskId>-tfs-comment.html`. Run `.\templates\Build-StoriesHome.ps1` after updates.

## Release-day production checkout

Skill: `.cursor\skills\doe-prod-checkout\SKILL.md`. Swapnil runs PRO manually; the agent never opens PRO. It reads Outlook and compares the mail with Template A / B, then gives the Group 1 client number for Milind. Folder: `products\doe\releases\2026\sprint-111\prod-checkout-trakit-29415\`. Test data rules: `products\doe\Docs\PROD-TEST-DATA-STANDARD.md`.

## Read-only helpers

| Script | Use |
| --- | --- |
| `products\doe\Get-QaPlanStates.ps1` | Recent plans, Complete or Not final |
| `products\doe\Get-QaSql.ps1` | Ping, one onboarding, one OTP row |
| `products\doe\Get-QaOtp.ps1` | One-time code for one onboarding. Show in chat only |

## LogRocket

Note the time and business/partner name, then continue under `products\logrocket\` (`.cursor\skills\logrocket-qa\SKILL.md`).
