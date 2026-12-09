# Master links (one name for each thing)

Started 2026-11-20 by Swapnil Patil's QA agent. Built from the Team White SharePoint and Confluence pages, the DOE and IST repos, and the access check. **Teams chat links from 2026-11-09 onward are not merged yet** (the agent cannot open Teams, see the bottom of this file). Every row has a **Source** so we know what to trust and what to re-check.

## How to read it

- **Our name** is the one name we use in chat and in documents. Format: `SYSTEM ENV thing`. `ENV` is **DEV**, **QA** or **PRO**, the same words Retirement uses.
- **Use** says what the link is for in one line.
- **Sign-in** says how you get in. **SSO** = Microsoft sign-in. **Windows** = your network login. **Ticket** = needs access through FreshService. **Shared** = a shared test login exists on the SharePoint page (not copied here).
- **Status** is what we last proved. `Works` means opened or called on the date. `Not checked` means listed in a source only.
- No passwords, tokens, or one-time codes are in this file. PRO rows are for Swapnil. The agent does not open PRO.

## 1. Applications (what users and testers open)

| Our name | Use | DEV | QA | PRO | Sign-in | Status |
| --- | --- | --- | --- | --- | --- | --- |
| **DOE Group 1** (eight partner landings, Sales Flow, Dashboard) | Individual(k) onboarding | see `doe-qa-automation\Docs\DOE-LINKS-DEV-QA-PRO.md` | same | same | Landings are public pages. Sales Flow and Dashboard need an Unqork login | QA Works 2026-11-11. PRO checkout 2026-11-20: Anita Moturi runs Group 1, Swapnil runs Group 2.2 (his run not proven here) |
| **DOE Group 2 BAML** | Merrill Edge Individual(k) and Group | not listed | `secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik` or `group` | `secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik` or `group` | Public | Works 2026-11-17 (QA) |
| **DOE Group 2 ShareBuilder** | ShareBuilder SoloK Plus | not listed | simulator `retsupport-qax.unqork.io/app/partner-site` | not opened | Shared (third-party site) | Not checked 2026-11-20 |
| **DOE Group 2.2 Sales Portal** | Ascensus staff create a plan and send the welcome email | `retsupport-dev2x.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` | `retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` | `retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` | Unqork login (Google SSO for employees), Shared | QA redirected to login 2026-11-19. Needs Swapnil |
| **IST app** | Advisor builds the fund lineup and defaults | `retsupport-devx.unqork.io/app/ist?style=ist-ascensus` | `retsupport-qax.unqork.io/app/ist?style=ist-ascensus` | not known | Portal link with a token | QA Works. DEV shape only, not opened |
| **IST Studio** (ours) | Creates QA investments and links | n/a | `http://localhost:5088` (`ISTAppAutomation\Start-IstStudio.ps1`) | never | None, local | Works |
| **QA Hub** (ours) | One local page for IST, DOE, LogRocket, KB | n/a | `http://localhost:5090` (`qa-hub\Start-QaHub.ps1`) | never | None, local | Works |
| **Partner Dashboard (Newport, Group 2)** | Sponsor and partner plan list, Digital IST plans | not listed | via `testboss.newportgroup.com`, Test Environment, Test Sponsor Access, then `qa.newportgroup.com/partner/dashboard` | not listed | Ticket (Boss test sponsor access) | Not checked |
| **Onboarding dashboard QA (analytics)** | BAML and ShareBuilder sponsor logins | n/a | `secure-qa.ascensus.com/login/merrilledge/Sponsor`, `.../login/401ksharebuilder/Sponsor` | n/a | Sponsor login | Not checked |
| **Unqork DEV, QA, PRO (by SSO)** | The Unqork platform | `mfadev.ascensus.com/secureauth21` | `mfaqa.ascensus.com/secureauth21` | `mfa.ascensus.com/secureauth21` | SSO | Not checked |
| **Unqork DEV, QA, PRO (by login)** | Designer and admin | `retsupport-dev.unqork.io` | `retsupport-qa.unqork.io` | `retsupport.unqork.io` | Unqork login | Not checked |

## 2. APIs

| Our name | DEV | QA | PRO | Status |
| --- | --- | --- | --- | --- |
| **OB-API** (Onboarding.Api, also IST investments) | `internal-api-dev.ascensus.com/onboarding/api/swagger/index.html` | `internal-api-qa.ascensus.com/onboarding/api/swagger/index.html` | not listed. Hangfire PRO is on `internal-api.ascensus.com`, so probably the same host. **Inferred** | QA Works with no Authorization header, 2026-11-13 |
| **OB developer portal** | not listed | `developer-qa.ascensus.com/onboarding/api` | not listed | Not checked |
| **WF-API** (Onboarding.Workflow.Api) | `internal-api-dev.ascensus.com/onboarding/workflow/api/swagger/index.html` | `internal-api-qa.ascensus.com/onboarding/workflow/api/swagger/index.html` | not listed | Not checked |
| **Setup-Plan API** | not listed | `internal-api-qa.ascensus.com/onboarding/setup/plan/swagger/index.html` | not listed | Not checked |
| **Messaging API** | not listed | `internal-api-qa.ascensus.com/onboarding/messaging/api/swagger/index.html` | not listed | Not checked |
| **Sales API** | `internal-api-dev.ascensus.com/sales/api/swagger/index.html` | `internal-api-qa.ascensus.com/sales/api/swagger/index.html` | not listed | Not checked |
| **Onboarding Tools** | n/a | `internal-api-qa.ascensus.com/onboarding/tools/` | n/a | Not checked |
| **Onboarding Dashboard (API side)** | n/a | `internal-api-qa.ascensus.com/onboarding/dashboard` | n/a | Not checked |
| **Hangfire** (jobs) | `internal-api-dev.ascensus.com/onboarding/api/hangfire` | `internal-api-qa.ascensus.com/onboarding/api/hangfire` | `internal-api.ascensus.com/onboarding/api/hangfire` | Not checked |
| **Unqork submission API** | needs session | `retsupport-qax.unqork.io/fbu/uapi/modules/<module>/submissions/<id>` | not known | Blocked by Unqork sign-in |

## 3. Data

| Our name | Where | Sign-in | Status |
| --- | --- | --- | --- |
| **SQL QA** `Msvc_Onboarding` | `RDRE1-QDBBEC02,5100` | Windows (`RSD\swpatil`). Read only | Works 2026-11-19. Use `doe-qa-automation\Get-QaSql.ps1` |
| **SQL DEV** `Msvc_Onboarding` | `RDRE1-DDBBE01,2895` | Ticket. DBA Scott Kirkpatrick | Not checked |
| **SQL PRO** | not listed | Needs a request | **Not available. Request it** (named in the 2026-11-20 plan) |
| **Sybase QA / DEV** | `bps_test` / `bps_dev` | Ticket (Sybase or Wystar/ARK access request) | Not checked |
| **ARK DEV / QA** | `ark-dev.ascensus.com` / `ark-qa.ascensus.com` | Ticket | Not checked |
| **Command Center workbook** | `ISTAppAutomation\Docs\Command Center - IST.xlsx` (local copy, 314 rows). The live file is in a shared folder. **Do not open it there**, opening locks it (Russ Holm) | n/a | Works. Also table `investments.CommandCenter` |
| **Data dictionary** | Excel on SharePoint `TeamWhite` (link in the Useful Links page) | SSO | Not checked |
| **Eligible fund list (EFL)** | SharePoint, "GLOBAL Eligible Fund List" page | SSO | Not checked |
| **Redis** | `redis-commander.ascensus.com` (dev2-backend, qa2-backend) | Shared | Not checked |
| **Staged onboarding documents** | `\\nt1.rsd.crumprsd.com\bisys\New_Business\Onboarding\{DEV,QA,PRO}` | Windows | Not checked |
| **Generated PAS documents** | `\\ntprowebfs\dotnet\{dev,qa,pro}\PAS\Temp\FulFillment` | Windows | Not checked |

## 4. Systems around onboarding

| Our name | DEV | QA | PRO | Sign-in |
| --- | --- | --- | --- | --- |
| **Cliff (EDMS, documents)** | `cliff.dev.internal.ascensus.com/edms/login.aspx` | `cliff.qa.internal.ascensus.com/edms/Main.aspx` | `cliff.internal.ascensus.com/EDMS/Main.aspx?DataSource=EDMS` | Ticket, Shared service account |
| **Chorus (SS&C)** | `bpcascncbeta.ssnc.direct/betaweb/awd/portal/login.html?servletcontext=betaapp` | same host as DEV | `bpcascncprod.ssnc.direct/prodapp/awd/portal/login.html?servletcontext=prodapp` | Ticket, Shared service account |
| **PAS** | `pasdev.ascensus.com` | `pasqa.ascensus.com` | `pas.ascensus.com` | Ticket |
| **Newport BOSS (test)** | n/a | `testboss.newportgroup.com/BOSSCoreMVC/Home` | n/a | Ticket |
| **PDF Reactor (Rancher)** | n/a | `rancher.ascensus.com/p/c-8p68w:p-hgd26/workload/statefulset:ifx-pdfengine:ifx-pdfengine` | n/a | SSO |
| **RabbitMQ** | `rabbitmq-dev2.ascensus.com` | `rabbitmq-qa2.ascensus.com` | listed as PRO, no link | Shared |

## 5. Build, release, logs, monitoring

| Our name | Link | Sign-in |
| --- | --- | --- |
| **TeamCity Onboarding** | `teamcity.ascensus.com/project/Onboarding?mode=builds` | Windows |
| **Octopus Onboarding** | `octopus.ascensus.com/app#/Spaces-1?projectGroupId=ProjectGroups-541&projectName=Onboarding` | Windows |
| **TFS git, Onboarding** | `tfs.ascensus.com:8080/tfs/PSG/Portfolio/_git/Onboarding?version=GBmaster` | Windows |
| **TFS git, DCA** | `tfs.ascensus.com:8080/tfs/PSG/Portfolio/_git/DCA?path=/MFE/DCA.Partner.Dashboard.UI` | Windows |
| **TFS work items** | `tfs.ascensus.com:8080/tfs/PSG/Portfolio/` (GET only for us) | Windows |
| **TFS test plan, Onboarding API** | `.../_testPlans/define?planId=647787&suiteId=666977` | Windows |
| **TFS test plan, Workflow API** | `.../_testPlans/define?planId=658093&suiteId=658094` | Windows |
| **Test Results folder** | SharePoint, `TeamWhite/Shared Documents/General/Onboarding/Test Results` | SSO |
| **Playwright suites** | Group 1 UI: SharePoint "DOE - PlayWright Testing". DCA.Partner.Dashboard.UI tests in TFS git DCA. Group 2 UI: TFS git `Onboarding.UI.DOE.Group2.EndToEnd` | Windows, SSO |
| **Kibana (ELK) logging** | `logging.ascensus.com/s/onboarding/app/discover` per app and per env. The saved search for each app (Kong, Onboarding.Portal, Onboarding.Api, Messaging, Workflow, Setup.Plan, DCA.Partner.Dashboard.UI, PAS, Cliff) is on the Useful Links page | Windows |
| **New Relic** | one.newrelic.com (DEV, QA, links on Useful Links) | SSO |
| **Jaeger tracing** | `tracing-dev.ascensus.com`, `tracing-qa.ascensus.com`, `tracing.ascensus.com` | Windows |
| **LogRocket QA** | `app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions` | SSO. Blocked by Conditional Access on 2026-11-17 |

## 6. Design and documents

| Our name | Link | Notes |
| --- | --- | --- |
| **Figma IST** | `figma.com/design/zm6zJ9ziHuHbXoF7hhnNx2/IST---FROM-SPARK` | View and comment. 168 frames indexed in `ISTAppAutomation\Docs\figma\FRAME-INDEX.md` |
| **Figma Onboarding project** (Unqork UI files) | `figma.com/files/1161966669115309139/project/224698536` | Files: IST - FROM SPARK, IC Proj. Tracker, Onboarding.Experience, Group 3 Onboarding, Onboarding Dashboard, Onboarding Workflows, DOE B #1, DOE Builder Project Summary, Group 2 Dashboard. Access via Franklin Zabala |
| **Figma Onboarding Workflows** | `figma.com/design/jYvybBhYRmQzp2noJrK611/Onboarding-Workflows----Shared-with-SLK` | From Useful Links |
| **Miro: Onboarding board** | `miro.com/app/board/uXjVMIMg1Yo=/` | Password on the SharePoint page |
| **SharePoint Team White** | `ascensus0.sharepoint.com/sites/TeamWhiteCF` | Replaces Confluence MTP |
| **Confluence MTP (read-only until 2026-12-31)** | `confluence.ascensus.com/display/MTP` | Readable without login. **Mirrored locally**: `retirement\confluence-mirror\MTP` (see its `_index.md`) |
| **SharePoint DOE Product Links** | `.../TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx` | Source of the DOE links |
| **SharePoint Useful Links** | `.../TeamWhiteCF/SitePages/MTP-Useful-Links-294991068.aspx` | Source of most rows above |
| **SharePoint Access and Testing References** | `.../TeamWhiteCF/SitePages/MTP-Onboarding-Project-Access-and-Application-Testing-References-380127076.aspx` | First-week checklist |
| **Offering keys** | SharePoint `TeamArchersSatellite`: "DOE - Offering key design analysis", "Group 2 Offering keys" | |
| **KB of SharePoint pages** | `retirement\unqork\sharepoint-unqork-index.md` | 287 results across 36 sites |

## 7. Access we do not have yet

| What | Why it matters | How |
| --- | --- | --- |
| **SQL Server PRO** | Check production plans and documents without asking Milind | A request. Name the database `Msvc_Onboarding` PRO and the read-only role |
| **SQL Server DEV** | DEV regression | Ticket. DBA Scott Kirkpatrick |
| **Unqork Designer** | See module logic | Not a portal token. Ask Team White |
| **Figma edit or a full seat** | Export all frames. Comment | Ask Franklin Zabala |
| **LogRocket SSO** | Masking checks, real user paths | Conditional Access 53003. Ask IT |
| **Production Swagger or API host** | Verify an IST investment in PRO | Ask Aashay Bhargava, Himanshu Mishra, Erik Youdal |
| **Teams from the agent** | Chat links, recordings, transcripts since 2026-11-09 | See below |

## Teams: not read yet

The integrated browser cannot open Teams on the web (it returns an unsupported-browser page). The Teams desktop app is installed and running. The agent will not take over the screen while Swapnil is using it. Two ways to finish: (a) Swapnil opens Teams in Edge or Chrome and tells the agent to drive it, or (b) he exports or shares the channels and the agent reads the exports. Pulled items go in `retirement\teams-harvest\` with the date of each message, then they are categorized and merged into this file.
