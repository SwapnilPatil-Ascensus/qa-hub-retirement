# Access, Logins & FreshService Ticket Guide

> **Rule:** Agents NEVER type passwords, complete MFA prompts, or store credentials/tokens/OTPs in any file. When a login is required, open the sign-in tab and wait for Swapnil.

## 1. Current Access & Verification Matrix

| System | Auth Method | How to Verify | Notes |
| --- | --- | --- | --- |
| **SQL Server QA (`RDRE1-QDBBEC02,5100` / `Msvc_Onboarding`)** | Windows Auth (`RSD\swpatil`) | `products\doe\Get-QaSql.ps1 -Action Ping` | Working (read-only QA checks + OTP lookup) |
| **TFS Work Items & Git (`tfs.ascensus.com:8080/tfs/PSG/Portfolio`)** | Windows Auth | `products\ist\scripts\Get-MyIstStories.ps1` | Working (GET/WIQL read-only; never patch) |
| **IST QA API (`internal-api-qa.ascensus.com/onboarding/api`)** | Corporate network | `GET /investments/commandcenter/options` (or IST Studio health pill) | Working without Authorization header |
| **Outlook on the Web (`outlook.cloud.microsoft`)** | Microsoft SSO + Authenticator | Open Inbox -> search `Welcome to your` | Required for DOE Welcome & DocuSign emails |
| **SharePoint Team White (`ascensus0.sharepoint.com/sites/TeamWhiteCF`)** | Microsoft SSO | Open `DOE Product Links` / `Useful Links` | Source of truth replacing Confluence MTP |
| **Unqork QA Public Landings (DOE Group 1, BAML)** | Public | `products\doe\Open-QaApp.ps1 -Group 1 -App Ameriprise` | No login needed to start |
| **Unqork QA Sales Portal (Group 2.2) & Designer** | Unqork Employee Login (Google SSO) | Open Sales Portal QA URL; form loads = signed in | Needs Swapnil SSO session when expired |
| **DocuSign Demo (`apps-d.docusign.com`)** | Redirect token from Unqork | Arrives automatically at sponsor/advisor signature step | Never save token URLs |
| **LogRocket QA (`app.logrocket.com/zid8eq/smallbusinessonboarding-qa`)** | Microsoft SAML SSO | Open sessions list in Edge | Integrated Chromium may hit CA `53003`; use Edge |
| **LogRocket PRO (`app.logrocket.com/zid8eq/smallbusinessonboarding-pro`)** | Microsoft SAML SSO | Same SSO as QA; sessions for 879035 ROLL TO PRO | Agent needs Swapnil signed-in; duplicate PRO picker → first row; may show Waiting for data until SDK ships |
| **Test BOSS & Newport Partner Dashboard** | FreshService ticket `214` | `testboss.newportgroup.com` -> Test Env -> Test Sponsor Access -> `qa.newportgroup.com/partner/dashboard` | Mirror teammate with Test Sponsor |
| **Cliff QA (`cliff.qa.internal.ascensus.com`)** | FreshService ticket `368` | Login -> query Plan/Doc ID in `DOCUMENT_MANAGEMENT` | Verifies archived PEK & Fee forms |
| **Chorus BETA (`bpcascncbeta.ssnc.direct`)** | FreshService ticket `215` | BETA login (clone teammate) | Verifies work items created by sagas |
| **Sybase / ARK (`bps_test` / `ark-qa.ascensus.com`)** | FreshService ticket `460` | Connect `bps_test` (`ALL_Test`) or open `ark-qa.ascensus.com` | Verifies created plan & defaults |
| **DCA Sponsor Login (`secure-qa.ascensus.com/login/merrilledge/Sponsor`)** | FreshService ticket `320` + TestWeb OTP | Lookup OTP on `testweb.newportgroup.com/UnifiedLogin.CustomerService/FindUsersAndPlans/Search` | Check "Trust this device" |
| **SQL Server DEV (`RDRE1-DDBBE01,2895`)** | FreshService ticket `469` | Connect via SSMS / script | Separate ticket from QA |
| **SQL Server PRO (Read-Only) & PRO Swagger** | Request via Team White / DBA | — | Pending; needed for PRO checkout DB checks |

---

## 2. Copy-Ready FreshService Ticket Templates

Catalog Base: `https://servicedesk.ascensus.com/support/catalog/items/`

- **NPA (Netskope Private Access) — Report an Issue:** Subject `NPA — Private Access will not enable (Windows)` — include `NPA`, account `swpatil`, and explain need for TFS, TeamCity, Octopus, Cliff QA, and SQL QA/DEV.
- **Catalog `469` — SQL Server Access (DEV or QA):** Division `Retirement`, DB `Msvc_Onboarding`, Role `Database Reader and Database Writer` (test cleanup only, never PROD), Server `RDRE1-DDBBE01,2895` (DEV) or `RDRE1-QDBBEC02,5100` (QA), DBA `Scott Kirkpatrick`.
- **Catalog `214` — Newport Test BOSS:** Action `Add Access`, mirror teammate (e.g., Anitha Moturi / Russ Holm) with Test Sponsor in Test environment.
- **Catalog `368` — Cliff QA:** Grant `http://cliff.qa.internal.ascensus.com/edms/Main.aspx` (`DOCUMENT_MANAGEMENT`).
- **Catalog `215` — Chorus BETA:** Create Chorus Account (`swpatil`), Environment `BETA`, clone teammate with BETA access.
- **Catalog `460` — Sybase / ARK QA:** Environment `bps_test`, Security group `ALL_Test`, plus `https://ark-qa.ascensus.com`.
- **Catalog `320` — DCA Internal Associate Access:** Action `Add Access`, Type `2FA`, ARK/sponsor insight `Yes`.
- **Figma & Unqork Personal User:** Request Figma Onboarding Project access from **Franklin Zabala**; request personal Unqork QA Designer user from **Franklin Zabala / Irina Stensky / Max Shakirov** (do not share test-harness passwords).
