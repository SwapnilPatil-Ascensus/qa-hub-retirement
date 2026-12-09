# Onboarding and Access Status

Generated from `hub-data/access-status.json` by `scripts/Build-AccessPage.ps1`. Owner: Swapnil Patil. Windows account: `RSD\swpatil`. Last updated: 2026-12-04.

Live page: `http://qahub.localhost/onboarding-access` (or `http://localhost:5090/onboarding-access`). Never store passwords, tokens, OTPs or SSNs here.

**Totals:** 25 Working | 7 Reachable | 2 Login needed | 7 No access | 1 Not loading | 0 Not tested | 0 Local (off)

## Requests and tickets to raise

| Item | What to ask for | Where | State |
| --- | --- | --- | --- |
| Unqork DEV2 Sales Portal (and Unqork DEV SSO) | Assign the Unqork DEV SAML app to swpatil (Google error app_not_configured_for_user) | Ask Franklin Zabala / Irina Stensky / Max Shakirov | Needed |
| Kibana / ELK | Access to logging.ascensus.com (HTTP 401 Unauthorized) | FreshService or Onboarding team | Needed |
| RabbitMQ (QA) | Account for rabbitmq-qa2 (swpatil got Not_Authorized) | Onboarding team | Needed |
| Hangfire jobs (QA) | Dashboard access (page says Authentication is required, no login form) | Onboarding team | Needed |
| SQL Server PRO (read-only) | Read-only access for production checkout database checks | Team White / DBA | Needed |
| PRO Swagger (internal API) | Network and application access to the production Swagger | Team White / network team | Needed |
| Other production systems | BOSS, Cliff, ARK, Chorus, Octopus and logs in production (confirm the exact list first) | FreshService, one request per system | Needed |
| ARK Web (DEV) | Confirm whether DEV is in scope (page does not load); QA works | FreshService catalog 460 | Check |

## Core tools

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Outlook on the Web | All | https://outlook.cloud.microsoft/mail/inbox | Microsoft SSO + Authenticator | **Working** | Swapnil Patil | Employee account | 2026-12-04 | Needed for DOE Welcome and DocuSign emails |
| SharePoint Team White (+ DOE Product Links, Useful Links, Access and Testing References) | All | https://ascensus0.sharepoint.com/sites/TeamWhiteCF | Microsoft SSO | **Working** | Swapnil Patil | Employee account | 2026-12-04 | Team knowledge source (replaces Confluence MTP) |
| FreshService Service Desk | All | https://servicedesk.ascensus.com/support/catalog/items/ | Microsoft SSO | **Working** | Swapnil Patil | Employee account | 2026-12-04 | Where every access ticket below is raised |
| TFS Portfolio (boards, work items) | Tools | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/ | Windows integrated | **Working** | RSD\swpatil | Network (VPN/NPA) + AD | 2026-12-04 | Read-only use from the hub (GET/WIQL). Git repos Onboarding and DCA use the same sign-in |
| TeamCity (Onboarding builds) | Tools | https://teamcity.ascensus.com/project/Onboarding | Windows domain login (button on login page) | **Working** | SW avatar (RSD\swpatil) | Network + AD | 2026-12-04 | Click 'Log in using Microsoft Windows domain' |
| Octopus Deploy (Onboarding deployments) | Tools | https://octopus.ascensus.com/app | Domain account | **Working** | Swapnil Patil | Network + AD | 2026-12-04 | Dashboard shows Onboarding projects across LAB, DEV, QA |
| Figma (Onboarding project, IST From Spark) | Tools | https://www.figma.com/files/1161966669115309139/project/224698536 | Figma account (invited) | **Working** | swapnil.patil | Franklin Zabala | 2026-12-04 | Signed in; Onboarding project loads (IST - FROM SPARK, Onboarding.Experience, Group 3 Onboarding, DOE Builder starred) |
| Microsoft Teams | All | https://teams.microsoft.com/ | Microsoft SSO | **Reachable** | Desktop app installed and running | Employee account | 2026-12-04 | Teams web only shows a blank page in the QA Hub internal browser (no sign-in prompt), so it cannot be verified here. Use the Teams desktop app |

## Unqork and DOE

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Unqork QA Sales Portal and Designer (Group 2.2) | QA | https://retsupport-qax.unqork.io/ | Unqork Employee Login (Google SAML) | **Working** | Swapnil Patil (Unqork Employee Login) | Unqork SAML group | 2026-12-04 | Designer preview tools visible |
| Onboarding Dashboard QA (Unqork) | QA | https://retsupport-qax.unqork.io/app/dashboard | Unqork session | **Working** | Swapnil Patil | Unqork SAML group | 2026-12-04 | Live data loads |
| DOE Group 1 landing (Ameriprise, Pershing, JPM, Victory, State Farm, Daily, Balance Forward) | QA | https://retsupport-qax.unqork.io/app/eapp-1737642567136 | Public | **Working** | n/a (public) | None | 2026-12-04 | Partner selected by query string |
| DOE Group 2 Sales Flow (Preview) and ShareBuilder Simulator | QA | https://retsupport-qax.unqork.io/app/partner-site | Public / Unqork session | **Reachable** | | None | 2026-12-04 | Probe HTTP 200 |
| DOE Group 2 BAML initialize (Individual(k), Group) | QA | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize | Public | **Reachable** | | None | 2026-12-04 | Probe HTTP 200; plan design type passed in the query string |
| ShareBuilder portal (3rd party) | QA | https://portal-p1.sharebuilder401k.com/ | Public landing | **Reachable** | | None | 2026-12-04 | Probe HTTP 200 |
| Unqork DEV2 Sales Portal | DEV | https://retsupport-dev2x.unqork.io/ | Unqork Employee Login (Google SAML) | **No access** | | Franklin Zabala / Irina Stensky / Max Shakirov | 2026-12-04 | Google error 403 app_not_configured_for_user: the Unqork DEV SAML app is not assigned to this user |
| Unqork QA SSO (SecureAuth) | QA | https://mfaqa.ascensus.com/secureauth21 | SecureAuth + Authenticator | **Login needed** | | Unqork SAML group | 2026-12-04 | Direct open shows 'Invalid Group' (inconclusive; normally reached from the Unqork login) |
| Unqork DEV SSO (SecureAuth) | DEV | https://mfadev.ascensus.com/secureauth21 | SecureAuth + Authenticator | **Login needed** | | Unqork SAML group | 2026-12-04 | Direct open shows Invalid Group (same as QA); this page is only the SAML hop. Real test is Unqork DEV2, which is blocked (403 app_not_configured_for_user) |
| Unqork DEV IST app (retsupport-devx, IST style Ascensus) | DEV | https://retsupport-devx.unqork.io/app/ist?style=ist-ascensus#/auth/login | Unqork login | **Working** | Swapnil Patil (confirmed by Swapnil) | Unqork DEV | 2026-12-04 | Login confirmed by Swapnil. Note this is the devx host, not DEV2 (DEV2 is still blocked) |

## Newport / DCA / Back office

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Test BOSS (Newport) | QA | https://testboss.newportgroup.com/BOSSCoreMVC/Home | Windows integrated | **Working** | Swapnil Patil | FreshService 214 | 2026-12-04 | Test Environment menu leads to Test Sponsor Access |
| Newport Partner Dashboard (sponsor view) | QA | https://qa.newportgroup.com/partner/dashboard | Reached from Test BOSS (Test Sponsor Access) | **Working** | Swapnil Patil (test sponsor) | FreshService 214 | 2026-12-04 | Signed in through Test BOSS, Test Sponsor Access; sponsor dashboard and Personal Information load. Opening the bare URL gives Error Encountered |
| TestWeb UnifiedLogin OTP Finder | QA | https://testweb.newportgroup.com/UnifiedLogin.CustomerService/FindUsersAndPlans/Search | Windows integrated | **Working** | RSD\swpatil | FreshService 320 | 2026-12-04 | Find users and plans; OTP lookup (OTPs are shown in chat only, never saved) |
| DCA Sponsor Login (BAML, ShareBuilder) | QA | https://secure-qa.ascensus.com/login/merrilledge/Sponsor | Per-test sponsor user + OTP | **Reachable** | Test sponsor (per plan) | FreshService 320 | 2026-12-04 | Login page loads. Sponsor credentials are created per test plan, never stored |
| Cliff EDMS (QA) | QA | http://cliff.qa.internal.ascensus.com/edms/login.aspx | Windows integrated (ApplicationXtender) | **Working** | RSD\swpatil (datasource EDMS_QA) | FreshService 368 | 2026-12-04 | Use http:// (the https:// address fails in the internal browser). Opening Main.aspx without a session gives a server error |
| Cliff EDMS (DEV) | DEV | http://cliff.dev.internal.ascensus.com/edms/login.aspx | ApplicationXtender login form | **Working** | swpatil (datasource EDMS_DEV) | FreshService 368 (confirm DEV is included) | 2026-12-04 | Signed in; EDMS_DEV tree shows DOCUMENT_MANAGEMENT and other apps. Use http:// |
| Chorus BPM BETA | QA | https://bpcascncbeta.ssnc.direct/betaweb/awd/portal/login.html | Chorus login or Sign in with SSO | **Working** | swpatil (BETA) | FreshService 215 | 2026-12-04 | Signed in; Processor workspace opens (page body stays blank in the internal browser, the login itself works). Primary workspace prompt appears on first sign-in |
| ARK Web (QA) | QA | https://ark-qa.ascensus.com/ | Windows integrated | **Working** | swpatil | FreshService 460 | 2026-12-04 | Shows 'Hello swpatil' with Plan, Participant, Process, Report, Global, Solutions |
| ARK Web (DEV) | DEV | https://ark-dev.ascensus.com/ | Windows integrated | **Not loading** | | FreshService 460 | 2026-12-04 | Does not load in the internal browser (DEV may not be in scope; confirm) |

## APIs and monitoring (QA)

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Onboarding.Api Swagger (QA) | QA | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html | Corporate network | **Working** | n/a | Network (NPA/VPN) | 2026-12-04 | Swagger UI loads, no login. Workflow, Messaging, Setup.Plan, Sales.Api and Cliff wrapper Swaggers all answered HTTP 200 |
| Plan Creation Status Dashboard (QA, DEV) | QA/DEV | https://internal-api-qa.ascensus.com/onboarding/setup/plan/PlanSetup/PlanCreationStatus | Corporate network | **Reachable** | | Network (NPA/VPN) | 2026-12-04 | Probe HTTP 200 |
| Hangfire jobs (QA) | QA | https://internal-api-qa.ascensus.com/onboarding/api/hangfire | Dashboard login required | **No access** | | Ask the Onboarding team | 2026-12-04 | Returns plain text "Authentication is required" with no login form (not Windows or basic sign-in). Dashboard access must be requested from the Onboarding team |
| Onboarding Tools / Dashboard (QA) | QA | https://internal-api-qa.ascensus.com/onboarding/dashboard | Corporate network | **Reachable** | | Network (NPA/VPN) | 2026-12-04 | HTTP 302 redirect (to confirm where it lands; candidate for the IST link-creation review) |
| Jaeger tracing (QA) | QA | https://tracing-qa.ascensus.com/ | Corporate network | **Working** | n/a | Network (NPA/VPN) | 2026-12-04 | Jaeger UI loads, no login |
| RabbitMQ management (QA) | QA | https://rabbitmq-qa2.ascensus.com/ | RabbitMQ username and password | **No access** | | Ask the Onboarding team | 2026-12-04 | swpatil sign-in rejected: Login failed, Not_Authorized. Request a RabbitMQ account from the Onboarding team |
| Kibana / ELK Onboarding | QA | https://logging.ascensus.com/s/onboarding/app/discover | Windows integrated | **No access** | | Ask the Onboarding team / FreshService | 2026-12-04 | HTTP 401 Unauthorized in the internal browser and in the probe |
| SQL Server QA (RDRE1-QDBBEC02, Msvc_Onboarding) | QA | SSMS / products/doe/Get-QaSql.ps1 -Action Ping | Windows integrated | **Working** | RSD\swpatil | FreshService 469 | 2026-12-04 | Ping returned Msvc_Onboarding on RDRE1-QDBBEC02 |
| SQL Server DEV (RDRE1-DDBBE01,2895) | DEV | SSMS | Windows integrated | **Working** | RSD\swpatil | FreshService 469 | 2026-12-04 | Opened Msvc_Onboarding on RDRE1-DDBBE01,2895 with Windows auth |

## Reporting and local

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| LogRocket QA project (smallbusinessonboarding-qa) | QA | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions | Microsoft SAML SSO (or Google / GitHub) | **Working** | SW (swapnil.patil@ascensus.com) | LogRocket invite | 2026-12-04 | Signed in; QA Session Replay list loads (works in the internal browser, no 53003 error) |
| IST Studio (local QA link maker) | QA | http://localhost:5088 | None (local) | **Working** | | None | 2026-12-04 | Starts with the hub (autostart). Health OK against internal-api-qa; 314 command center rows; Knowledge base and Partner dashboard pages load |

## Production (requests only, agents never open PRO)

| Application | Env | Link | Sign-in | Status | Account seen | Access | Checked | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| SQL Server PRO (read-only) | PRO | n/a | Windows integrated | **No access** | | Request via Team White / DBA (FreshService 469 style request for PRO) | 2026-12-04 | Needed for production checkout database checks. Swapnil has no access today |
| PRO Swagger (internal API) | PRO | n/a | Corporate network | **No access** | | Request via Team White / network team | 2026-12-04 | Per Swapnil: no access today |
| Other production systems (BOSS, Cliff, ARK, Chorus, Octopus, logs) | PRO | n/a | Various | **No access** | | Raise one request per system after confirming the list with the team | 2026-12-04 | Per Swapnil: most production access is missing. Only the Group DOE production applications are available. Not tested by the agent |
| DOE production applications (Group 1, 2, 2.2) | PRO | n/a | Per application | **Working** | Swapnil Patil (confirmed by Swapnil) | Available | 2026-12-04 | Swapnil runs these manually on release day. Not opened by the agent |
