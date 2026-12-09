# 07 - What exists already, and the test-data convention we use

Read-only search of SharePoint on 2026-11-19, in your signed-in browser. No page was edited.

## 1. What I found

**Team White is the ARK team ("Team Archers").** Their release pages sit on the Team White site. Anitha Moturi ("Anita") and Nic Kopetsky ("Nick") own a task on each of them. I did not find anyone named Russ. Tell me who that is and I will look.

| Finding | Where |
| --- | --- |
| Every Team White release page has the same task: **"Test - Create below offering plan from DoE"**, owners `@Anitha Moturi / @Nic Kopetsky`, then **"Plan Setup from DOE"**, then a **Verification Details** table of ARK screens to check (for example ARK / Plan / Rules / MoneyTypes) | [Trakit 29438, 2026-11-19](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/2026-11-19%20-[29438]%20Team%20Archers%20-Add%20MT%2030,%20Defined%20Statuses%20for%20DD12,%20Missing%20FundManagerID%20for%20Level%20comp.aspx) |
| The plans they create are named by **offering**, not by customer: SB Group, `AscensusCoPilotFBIKNoAdv`, `AscensusDailyLCIKFdcv`. Earlier pages list `StateFarmDailyIk`, "Ascensus Daily IK Fee Based - with Advisor", and CoPilot Group VG | Same page. Earlier pages: 29345, 29171, 28897, 28896, 28776, 28688, 28546, 28444, 28288 |
| **No page states a test-data naming rule, an EIN or SSN rule, a cleanup step, or who voids a production test plan.** The pages list the offering and the ARK screens only | All pages above |
| **Cleanup convention found in Outlook:** the thread "Test Plans created in PRODUCTION on <date> for Cleanup". Anitha emails plan id, offering, and IK or Group to Operations (Rebecca Wichner), who inactivates the plans in PRO. Russ Holm forwarded an example to Swapnil on 11/19 | Your inbox. See `08-cleanup-email.md` |
| Team Ravens Trakit pages (including 29154 Persist existingPlan for Transfer plans) follow the same template. They have no test data section. The release is promoted in Unqork by `@himanshu.mishra` and `@ian.macphail` | [Trakit 29154](https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/[10-20-2026]---Persist-existingPlan-for-Transfer-plans---Trakit-[29154].aspx) |
| Team Ravens Agreements say: test affected offerings, shared modules, dependencies, and the end-to-end flow. Do not promote before required testing and validation. Production deployments may occur whenever needed once testing, documentation, ownership, and release controls are done | [Team Agreements](https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/Team-Agreements.aspx) |
| Team Ravens document library: Fund Lineup & Requirements, General (not opened), Meeting Notes & Recordings (empty), Onboarding & Process Docs (3 Excel files, none about production testing), Production Implementation > 2026- Implementation (empty), Sprint Artifacts (empty), Team Ways of Working (empty). **No videos found** | [Documents](https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/Forms/AllItems.aspx) |

What I could not check:

- The Team White main site `/sites/TeamWhite` says access denied for you. Their release pages do open through search, on the `TeamWhiteCF` site.
- The Team White Trakit "Teams Involved" table cells did not come through, and I read only the 29438 page body in full.
- Teams chat, Confluence, and the Azure DevOps wiki. Email: I read only the Russ Holm cleanup thread (2026-11-20). If Anita or Nick keeps more conventions in chat, `06-questions.md` is how we get them.

## 2. Test-data standard

We wrote our own, because none exists. It is in the DOE repo: [Docs/PROD-TEST-DATA-STANDARD.md](file:///C:/Development/workspace/doe-qa-automation/Docs/PROD-TEST-DATA-STANDARD.md).

In short: business names start `QA SWP 1120 <Partner> <Plan type>`, SSNs start `999`, EINs end `9991120`, addresses are `<n> Fake Drive`, dates are `01/01/xxxx` unless the form needs a specific one, the advisor CRD is `009211`, and every email and phone is yours.

If Anita, Nick, or Erik give a different standard, change that file and `02-test-data.md`, then run `.\Build-DayOfHtml.ps1`.