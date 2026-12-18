# Coverage mapper — Ravens Unqork scope

Legend: **Auto** = existing automation · **Manual** = person in QA Unqork · **Gap** = no suite or thin note only · **N/A** = White / other team

| Application | Layer | Auto today | Manual today | Gap / next |
| --- | --- | --- | --- | --- |
| **DOE Group 1** (8 partners) | Unqork QA | C# Playwright: sponsor flows per partner, advisor flows, CRD/EIN/routing | [22 P0 cases in git](../manual/team-ravens-unqork/CASE-INDEX.md) | TFS filing pending |
| **DOE Group 2** BAML IK/Group | Unqork + portal SSO | C# Playwright: `BamlDoeExperienceTests`, `BamlPortalLinkTests` | None in TFS | Manual P0: IK + Group happy path; **JS suite** in Onboarding.AutomationTest adds hard stops |
| **DOE Group 2** ShareBuilder IK | Unqork | C# Playwright: ShareBuilder experience + portal link | None | Manual P0; align with JS `sb_*` specs |
| **DOE Group 2.2** Sales Portal | Unqork | None | Email vs options (sheet note) | **Manual P0:** 3 email variants; no TFS |
| **IST advisor app** | Unqork via portal link | None standing | Per-story QA tasks | **Manual P0:** CC23 startup, favorites, target date, Review (stop Submit) |
| **Onboarding API** | REST | Plan 647787 + `Onboarding.Api.AutomationTest` | N/A White | Ravens consume; do not duplicate |
| **IST investments API** | REST | Plan 909465 + API feature tests | N/A | Not advisor UI; your sheet row documents API plan |
| **Partner dashboard IST** | MFE | `IstPlanManagementTests.cs` | N/A White | Different from advisor IST |
| **ARK / Setup.Plan** | PAS steps | Plan 656891 story suites | Archers / White | Not Unqork screens |

## Automation twins (link manual cases to code)

When writing TFS manual cases, add one line: `Automated twin: <file or none>`.

| Manual theme | Automated twin (C#) | Also see (JS repo) |
| --- | --- | --- |
| G1 landing / sponsor | `Onboarding.UI.AutomationTest/Tests/DOE/*SponsorFlowTests.cs` | — |
| G1 advisor | `Group1AdvisorFlowTests.cs` | — |
| G2 BAML | `BamlDoeExperienceTests.cs`, `BamlPortalLinkTests.cs` | `OnboardingAutomation/tests/IKPlans/BAML/*` |
| G2 ShareBuilder | `ShareBuilderDoeExperienceTests.cs`, `ShareBuilderPortalLinkTests.cs` | `tests/IKPlans/ShareBuilder/*`, `GroupPlans/ShareBuilder/*` |
| G2.2 email | none | — |
| IST advisor UI | none | — |

## Test types (future tagging)

| Type | Ravens intent |
| --- | --- |
| Smoke | One partner landing + one BAML IK portal open + IST CC23 open through fund list |
| Sanity | Per-release story AC |
| Regression | Full manual plan suites once in TFS |
| E2E | Playwright where stable; manual where SSO/AuthServer fragile |