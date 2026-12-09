# Day-one access and tickets (DOE / Team Ravens QA)

For Swapnil Patil (`swpatil`). Source of the system list: [Onboarding Project: Access and Application Testing References](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Onboarding-Project-Access-and-Application-Testing-References-380127076.aspx) (Anitha Moturi, updated 2026-05-11). Sample ticket screenshots on that page name the catalog items below.

Submit each request yourself in the service desk. Put your own Ascensus email on the ticket. Where a form asks for a person to mirror, pick someone on the team who already has that access (the samples use Anitha Moturi). Do not paste shared passwords into tickets.

Catalog base: `https://servicedesk.ascensus.com/support/catalog/items/`

## Already on this PC (checked 2026-11-11)

| Item | Status |
| --- | --- |
| Cursor | Installed |
| Git 2.56 | Installed |
| Netskope Client 138.1.15 | Installed. Internet Security is on. Private Access is off and **Enable Private Access** is greyed out. |
| TFS | Access was confirmed earlier by the team |
| Visual Studio, SSMS, Node, Python | Not installed. `dotnet` did not report a version. |
| Local admin (ticket 1638036) | Approved and being processed. Needed before Visual Studio and SSMS can be installed. |

## Do this first: Netskope Private Access

Cisco AnyConnect for Windows is turned off on **11 November 2026**. Internal sites (TFS, TeamCity, Octopus, Cliff, SQL) need Netskope Private Access after that. Source: [Windows Users: Prepare for End of VPN Access](https://ascensus0.sharepoint.com/sites/Communications/SitePages/Windows-Users--Prepare-for-End-of-VPN-Access.aspx).

There is **no shared service account and no published AD group** for this. NPA is your own Windows sign-in. SharePoint and the [NPA FAQ](https://ascensus.freshservice.com/support/solutions/articles/21017045069-Netskope-Private-Access-NPA-Frequently-Asked-Questions-FAQ-) only say: if Private Access will not turn on, contact IT, and put **NPA** in the description so the desk routes it.

One exception from the same FAQ: if you are at your desk, docked or on a network cable, Private Access often stays off on purpose. Internal sites should still open. File the ticket when you are **off** the office network and the menu item stays grey.

**Where:** Freshservice, Report an Issue (not a named catalog item).

**Subject:** NPA — Private Access will not enable (Windows)

**Description:**

```
NPA. Please enable Netskope Private Access for my Windows account.

Account: swpatil
Machine: this corporate Windows laptop
Netskope Client: 138.1.15.2826
What I see: Internet Security has a green check. Private Access has no check.
The menu item "Enable Private Access" is greyed out, so I cannot turn it on.
Cisco AnyConnect is disconnected. I am not on the office wired network.
I restarted the client. Configuration shows no pending update.

Why: Windows VPN access ended 11 November 2026. I need NPA to reach
Retirement QA systems for Digital Onboarding (DOE): TFS, TeamCity,
Octopus, Cliff QA, and SQL Server QA/DEV (Msvc_Onboarding).
I am a Senior SDET on Team Ravens.

Please enable the Private Access service for this user. I do not need a
shared service account.
```

## SQL Server — two tickets

Catalog item **469**, [SQL Server Access](https://servicedesk.ascensus.com/support/catalog/items/469). The access page says one ticket per environment. DBA named on the page: Scott Kirkpatrick. If SSMS still cannot connect after the grant, ask the DBA. SSMS is not installed yet; install it after local admin (1638036) is finished.

Same fields on both tickets:

| Field | Value |
| --- | --- |
| Action Needed | Add |
| AD Account | swpatil |
| Application Level Account | No |
| SQL Server Database division | Retirement |
| Database Name | Msvc_Onboarding |
| Type of Access Needed | Database Reader and Database Writer |

Reader is for verifying plans, sagas, and test results. Writer is only so QA can create and clean up **test** rows in QA and DEV. No production server is requested.

### Ticket A — QA

| Field | Value |
| --- | --- |
| System Environment Needed | QA |
| Database Server Name | RDRE1-QDBBEC02,5100 |

**Business justification:**

```
I am a Senior SDET on Team Ravens, supporting the Digital Onboarding
Experience (DOE) for Retirement. I verify advisor and sponsor onboarding
in QA: plans created in Unqork, Onboarding.Api, and the Setup Plan API
land correctly in SQL database Msvc_Onboarding.

I need read access to confirm plan, status, and saga rows after a QA
run, and write access to insert and delete test data and to clean up
rows my tests create. This is the QA server only:
RDRE1-QDBBEC02,5100. I am not requesting production.

Reference: Team White page "Onboarding Project: Access and Application
Testing References" (database Msvc_Onboarding, DBA Scott Kirkpatrick).
Without this access I cannot confirm data-layer defects or support the
existing API test suites.
```

### Ticket B — DEV

| Field | Value |
| --- | --- |
| System Environment Needed | DEV |
| Database Server Name | RDRE1-DDBBE01,2895 |

**Business justification:**

```
Separate from my QA request. I need the same database, Msvc_Onboarding,
on the DEV SQL Server RDRE1-DDBBE01,2895.

DEV access lets me compare a failing QA result with the development
database and lets me debug a flow with the developers on Team Ravens
and Team White before it is promoted. Read access is to inspect plan
and saga rows. Write access is to create and remove test rows in DEV
only. I am not requesting production.

I am a Senior SDET on Team Ravens (Digital Onboarding Experience).
The Team White onboarding-access page asks for a separate ticket per
environment and names this server for DEV.
```

## Other access tickets (same page)

| System | Catalog | What to ask | Justification (short) |
| --- | --- | --- | --- |
| DCA QA | [320 Digital Client Access (DCA) Internal Associate Access](https://servicedesk.ascensus.com/support/catalog/items/320) | Action: Add Access. Type: 2FA. ARK/sponsor insight: Yes. Client/Plan IDs: use the QA demo IDs from the sample on the access page (DBDEMO002, 006247, 014685) only if the team confirms they are still the QA clients. | Need the DCA partner dashboard in QA to verify the onboarding handoff into DCA for DOE Group 1. |
| Newport Test Boss | [214 Newport Group Applications - BOSS Access](https://servicedesk.ascensus.com/support/catalog/items/214) | Action: Add Access. Mirror a teammate who has Test Sponsor in Test. | Need Test Boss and Test Sponsor in the Test environment to open the Newport partner dashboard used by DOE QA. |
| Cliff QA | [368 Corporate Applications - CLIFF User Access](https://servicedesk.ascensus.com/support/catalog/items/368) | Action: Add. Description: Grant Cliff QA (`http://cliff.qa.internal.ascensus.com/edms/Main.aspx`). | DOE writes onboarding documents to Cliff. I need QA access to confirm documents arrive. |
| Chorus QA | [215 Newport Group Applications - Chorus User ID Access](https://servicedesk.ascensus.com/support/catalog/items/215) | Type: Create Chorus Account. User ID: your network id. Environment: BETA. Clone from a teammate who has BETA. | DOE notifies Chorus on setup. I need the BETA site to confirm those work items. |
| Sybase / ARK QA | [460 Corporate Applications - Sybase/ARK Access](https://servicedesk.ascensus.com/support/catalog/items/460) | Environment: `bps_test`. Security group: `ALL_Test` (the value in the sample). Mirror a teammate and check the box that they already have ARK access. | Setup Plan API writes the onboarded plan into ARK (Sybase). I need `bps_test` to verify those tables. File a **second** ticket for `bps_dev` only if you will debug in DEV. |
| ARK web QA / DEV | Same Sybase page, or a follow-up on the ticket | `https://ark-qa.ascensus.com` and, separately, `https://ark-dev.ascensus.com` | Need the ARK UI in lower environments to confirm the plan the API created. |
| Figma | No catalog item. Ask Franklin Zabala. | Project linked from the access page, section 7. | Need the Unqork UI flows ("Onboarding Workflows") to write and review test cases. |
| TeamCity and Octopus | Service desk, access request, if the sites do not open | Onboarding project on both. URLs are in section 4 of the access page. | Need build and deploy status for the Onboarding solution when a QA run fails. |
| Unqork | Ask Franklin Zabala, Irina Stensky, or Max Shakirov for your own user. | Do not request the shared test-harness password. | Need a personal Unqork user for `retsupport-qax` so QA sessions are attributable. |

## Order to file

1. NPA, if you are off the office network and Private Access stays grey.
2. SQL QA, then SQL DEV.
3. Cliff, Chorus, DCA, Newport Test Boss, Sybase `bps_test`.
4. Figma and a personal Unqork user (people, not the service desk).
5. After local admin completes: install SSMS and Visual Studio, add the NuGet sources from section 9 of the access page, clone `Onboarding` from TFS.

Full checklist of what a new person does on day one: [day-one-onboarding-checklist.md](day-one-onboarding-checklist.md).
