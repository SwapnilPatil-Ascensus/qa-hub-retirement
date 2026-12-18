# QA Product Links (draft — tabbed page design)

> Publish as a modern Site Page with **horizontal sections** (or in-page tabs): Group 1 · Group 2 · Group 2.2 · IST · APIs · Tools.  
> Full ugly matrix remains on Team White: [_ DOE - Product Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx).  
> **No shared passwords on this page.** Ask the team / use approved vault.

## Tab: Group 1 (Individual(k)) — QA

| Partner / product | QA landing |
| --- | --- |
| Victory / Amundi Daily IK | `retsupport-qax` … `partner=amundi&product=AmundiDailyIk` |
| Ameriprise Bal Fwd | `retsupport-qax` … `partner=ameriprise&product=AmeripriseBalFwdIk` |
| Pershing Bal Fwd | `retsupport-qax` … `partner=pershing&product=PershingBalFwdIk` |
| JPMorgan Bal Fwd | `retsupport-qax` … `partner=jpmorgan&product=JPMorganBalFwdIk` |
| Ascensus Bal Fwd / Daily LC / Daily FB | `retsupport-qax` … Ascensus products |
| State Farm Daily | `retsupport-qax` … `partner=statefarm` |
| Dashboard | `retsupport-qax` `/app/dashboard` |

Exact URLs: copy from Team White QA section or local `knowledge/team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md` / `Open-QaApp.ps1`.

## Tab: Group 2 (BAML) — QA

| Item | Where |
| --- | --- |
| ShareBuilder partner-site simulator | `retsupport-qax/app/partner-site` |
| Portal initialize IK / Group | `secure-qa` … `/onboarding/portal/baml/initialize?plandesigntype=ik\|group` |
| Partner dashboard | TestBoss → Test Sponsor → `qa.newportgroup.com/partner/dashboard` |

## Tab: Group 2.2 — Sales Portal QA

| Item | Where |
| --- | --- |
| Sales Portal QA | `retsupport-qax` Ascensus style display module (see White) |
| Sign-in | Unqork Employee Login / approved test user — **not stored here** |

## Tab: IST — QA

| Item | Where |
| --- | --- |
| Create investment | IST Studio `localhost:5088` or `POST internal-api-qa/.../investments` |
| Portal | `data.portalLink` from GET (token never filed) |
| Unqork | `retsupport-qax` … `style=ist-ascensus` loadingpage |
| Swagger | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |

## Tab: APIs & tools

| Tool | QA URL |
| --- | --- |
| Onboarding.Api | `internal-api-qa.ascensus.com/onboarding/api` |
| Developer portal (if used) | `developer-qa.ascensus.com/onboarding/api` |
| LogRocket QA | `app.logrocket.com/zid8eq/smallbusinessonboarding-qa` |
| TFS Portfolio | `tfs.ascensus.com:8080/tfs/PSG/Portfolio` |

## Tab: PRO (collapsed / warning)

PRO links exist on Team White for checkout day only. Agents never open PRO. Swapnil runs PRO manually.
