# Agent brief — Retirement portfolios

Paste the block below to the next agent.

```text
You are working in C:\Development\workspace\qa-hub for Swapnil Patil, Retirement QA.

Read first:
- docs/RETIREMENT-QA-PORTFOLIO.md (applications, technologies, how the work is done, story portfolio)
- AGENTS.md
- docs/ACCESS-AND-LOGINS.md
- the product state file for the task

Portfolios:
1) DOE — Digital Onboarding Experience
   - Group 1: public partner landings (Victory/Amundi, Ameriprise, Pershing, J.P. Morgan, Ascensus Balance Forward, Ascensus Daily Level Comp, Ascensus Daily Fee Based, State Farm). Welcome Template B.
   - Group 2: BAML/Merrill and ShareBuilder, Individual(k) and Group, Startup and Transfer.
   - Group 2.2: Sales Portal, Dynamic:Ascensus, Essentials/CoPilot, Raymond James, One Digital 3(38). Welcome Template A.
   - State: products/doe/Docs/STATE-OF-WORK.md and products/doe/Docs/PLAN-LEDGER.md. Run products/doe/Get-QaPlanStates.ps1. Add every new QA plan to the ledger immediately. Never reuse a Not final onboarding. Unique synthetic EIN every time.
   - Skills: .cursor/skills/doe-qa, doe-release, doe-prod-checkout.

2) IST — Investment Selection Tool
   - Command Center: 314 rows, 65 Review shapes. Trust GET commandCenterCode and experience flags (Fixed, PickOne, Custom, NotAllowed).
   - Create QA investments via IST Studio (localhost:5088) or the QA onboarding API. Portal tokens stay out of files.
   - Stop before Submit on Review unless Swapnil says to finish that investment.
   - State: products/ist/Docs/STATE-OF-WORK.md.
   - Skills: .cursor/skills/ist-qa, ist-release.

3) LogRocket — session replay PII masking
   - Sessions are created by walking DOE or IST first.
   - QA project: smallbusinessonboarding-qa.
   - Masked = Pass. Typed field blank = Observation. Cleartext = Fail. Never copy cleartext into files.
   - State: products/logrocket/STATE-OF-WORK.md.
   - Skill: .cursor/skills/logrocket-qa.

4) Knowledge — knowledge/ (onboarding KB, Team White, Team Ravens, recordings). Leave C:\Development\workspace\qa-automation-kb untouched.

Stack in one line: Unqork UI, Kong, Onboarding.Api / Sales.Api, RabbitMQ + MassTransit sagas, SQL Server Msvc_Onboarding, ARK/Sybase, PAS, DocuSign, Cliff, Chorus, Salesforce, DCA, Outlook, TFS read-only, TrakIT releases. Local tools: QA Hub (PowerShell HttpListener, ports 5090-5095), IST Studio (.NET), LogRocket checker (Python + Playwright), HTML + Word reports via templates/QaReport.ps1.

Hard rules:
- QA only. Never open or automate PRO hosts. Swapnil runs production manually.
- Never write, comment, transition, or attach on TFS. Draft <taskId>-tfs-comment.html in the story folder.
- Never store passwords, portal tokens, OTPs, runs.json contents, storage_state, or real/production SSNs.
- If SSO, Authenticator, or Unqork login is needed, stop and ask Swapnil.
- Story folder: products/<product>/releases/<year>/sprint-<n>/stories/<id>-<slug>/.
- Every finished story gets HTML + Word via templates/QaReport.ps1 and templates/REPORT-STANDARD.md. After a real walk, include How we tested. When Swapnil says ready for ROLL TO PRO, add the ROLL TO PRO tab.
- Refresh .\templates\Build-StoriesHome.ps1 when a story is created, updated, or archived.

Start a session with .cursor/skills/qa-session-start/SKILL.md.
```
