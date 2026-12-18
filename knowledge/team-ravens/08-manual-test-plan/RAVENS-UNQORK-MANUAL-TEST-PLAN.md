# Team Ravens — Unqork manual test plan

Local plan only. Nothing created in TFS. Use this to discuss with Anitha, Emanuel, and the leads, then build the plan after they agree.

Written 2026-12-16. Friday inventory (rows 156–159) already points at the Playwright folders and says there is no manual TFS suite. This document is the follow-up.

Contract horizon called out by Swapnil: **8 January**. Two tracks before then: SharePoint QA pages (already started under `07-sharepoint-site/`) and this manual suite.

---

## 1. What already exists (verified in TFS, 2026-12-16)

Do not add Ravens UI cases into these. They are Team White (or Archers) suites.

| Asset | Id / path | What it covers | Ravens use |
| --- | --- | --- | --- |
| Onboarding API plan | Plan **647787** | API only. Suite **836144** is User Scoped OTP (17 cases). | Leave on White’s row. |
| Workflow API plan | Plan **658093**, suite 658094 | API workflow automation. | Reference only. |
| Setup Plan API plan | Plan **656891** | ARK / PAS step checks for Group 1, 2, 2.2. Manual ARK verification, not Unqork screens. | Reference only. |
| Onboarding.UX plan | Plan **691007** | Empty. Zero cases. | Do not revive this name without asking. It is not a regression suite. |
| Group 1 Playwright | `Onboarding.UI.AutomationTest/Test/Onboarding.UI.AutomationTest/Tests/DOE` | Ameriprise, Amundi, Ascensus Bal Fwd, Daily LC, Daily Fee Based, JPMorgan, Pershing, State Farm sponsor flows, Group 1 advisor flow, CRD, EIN, routing. | Trace from our manual cases. Do not rewrite these as TFS steps. |
| Group 2 Playwright | `Onboarding.UI.DOE.Group2.EndToEnd/Tests/DOE` | BAML experience, BAML portal link, ShareBuilder experience, ShareBuilder portal link. | Same. |
| Partner dashboard E2E | `DCA.Partner.Dashboard.UI.EndToEndTests` | Partner dashboard, IST **dashboard** page, Sales Bridge dashboard. | White owns this. Not the advisor IST Unqork app. |
| Sales Portal | White’s sheet note only | “Email matches the options selected.” | We write the real 2.2 cases. |

There is no TFS test plan whose cases walk the Unqork screens for Group 1, Group 2, Group 2.2, or IST.

---

## 2. Decision to take into the meeting

**New plan, owned by Team Ravens.** Suggested name: `Team Ravens — Unqork manual regression`.

| Option | Why it loses |
| --- | --- |
| Add suites under plan 647787 | That plan is Onboarding API. Mixing UI cases into it is how 836144 got labeled “DOE UI”. |
| Add suites under plan 656891 | That plan is ARK setup. Different layer, mostly Archers. |
| Only keep the Playwright links | Already done on the Friday sheet. Does not give a manual suite anyone can run without the code. |

Ravens scope for this plan: **Unqork screens we test in QA.** White keeps API, ARK, Experience API, and the dashboard micro-frontend.

Each manual case gets one line: `Automated twin: <file or none>`. If Playwright already passes that path, the manual case is the smoke a person runs when the suite is red or AuthServer is down. We do not paste the C# test into TFS.

---

## 3. Suite tree to create

One static suite per row. Shared flows sit once, not copied per partner.

```
Team Ravens — Unqork manual regression
├── 01 DOE Group 1
│   ├── 01 Landing and fees (one case per partner)
│   ├── 02 Advisor flow (shared)
│   ├── 03 Sponsor flow (shared)
│   └── 04 Dashboard (shared)
├── 02 DOE Group 2
│   ├── 01 BAML Individual(k)
│   ├── 02 BAML Group
│   ├── 03 ShareBuilder Individual(k)
│   └── 04 ShareBuilder Group
├── 03 DOE Group 2.2 Sales Portal
│   ├── 01 Generate welcome email
│   └── 02 Plan type, partner, installation
└── 04 IST advisor app
    ├── 01 Startup Custom (command center 23)
    ├── 02 Favorites
    ├── 03 Plan default — target date
    └── 04 Review (stop before Submit)
```

Environment on every case: **QA** (`retsupport-qax` / `secure-qa`). PRO is out of this plan.

---

## 4. First cases (P0 — build these first)

Write steps a person can run without reading the Playwright code. Expected result on every step. Stop before any Submit that creates a live plan, sends a real welcome email, or finishes an IST submission, unless the case says that is the point and the data is disposable.

### Group 1 — Landing and fees

One case per partner. Source: `02-qa-links-and-partner-matrix.md`.

| Case | Partner | Check |
| --- | --- | --- |
| G1-LAND-01 | Victory (`AmundiDailyIk`) | Landing title, setup / first participant / extra fees, 0% asset fee |
| G1-LAND-02 | Ameriprise | Landing title, $125 / $375 / $150, no asset fee |
| G1-LAND-03 | Pershing | BNY branding, same fee shape as Ameriprise |
| G1-LAND-04 | J.P. Morgan | $125 / $345 / $150 |
| G1-LAND-05 | Ascensus Balance Forward | $125 / $425 / $150 |
| G1-LAND-06 | Ascensus Daily LC | Common Remitter note, 0.07% participant fee |
| G1-LAND-07 | Ascensus Daily Fee Based | 0.07% participant fee |
| G1-LAND-08 | State Farm | Agent name fields, no CRD, $125 / $235 / $150 |

Playwright twin: `*SponsorFlowTests.cs` and `Group1AdvisorFlowTests.cs` in the Group 1 DOE folder.

### Group 1 — shared flows (one path, Ascensus Daily Fee Based unless the team picks another)

| Case | Flow | Stop rule |
| --- | --- | --- |
| G1-ADV-01 | Advisor: business info, CRD or manual, dealer, continue | Stop before a step that submits the plan |
| G1-SPO-01 | Sponsor: open the resume link, OTP screen loads | Do not store the OTP. Stop on the OTP screen unless a tester is watching mail |
| G1-DASH-01 | Dashboard opens for a signed-in user, Follow up and Individual(k) tabs render | Read only |

### Group 2

| Case | Path | Playwright twin |
| --- | --- | --- |
| G2-BAML-IK-01 | `secure-qa` portal `plandesigntype=ik` lands on BAML landing. Fees: $0 setup, $67.50 quarterly. | `BamlPortalLinkTests` / `BamlDoeExperienceTests` |
| G2-BAML-GRP-01 | `plandesigntype=group`. Fees: $0 setup, $285 quarterly, participant $15 quarterly + 0.70%. | same |
| G2-SB-01 | Purchase Site Simulator loads (name, email, EIN, IK vs Group). | `ShareBuilderPortalLinkTests` / `ShareBuilderDoeExperienceTests` |
| G2-SB-02 | Do not click Submit Purchase in the P0 case. A second case, G2-SB-03, is the disposable submit, only when the team wants a record created. | |

### Group 2.2 — the real gap

No Playwright folder. P0 is the note already on the sheet, written as steps.

| Case | Steps |
| --- | --- |
| G22-EMAIL-01 | Sales Portal QA. Plan type Individual(k), partner Ascensus, installation Startup. Generate welcome email. Mail subject and body match that combination. |
| G22-EMAIL-02 | Same screen, plan type Group. Email content changes with the option. |
| G22-EMAIL-03 | Installation Transfer. Email content changes with the option. |

### IST — advisor app (not the dashboard micro-frontend)

Source: `products/ist/Docs/REGRESSION-SCREENS.md`. Command center 23, Startup, Custom. Stop before Submit.

| Case | Screens |
| --- | --- |
| IST-C23-01 | Landing, blank fund list, at least 3 funds, models to 100%, Save and continue through forfeiture |
| IST-C23-02 | Plan default = target date series. Fill the grid. Save and continue. Record `errorDisplayTargetDateSeries` if save does nothing. |
| IST-FAV-01 | Start from a favorite, choose “I'd like to make edits”, lineup still shows the funds |
| IST-REV-01 | Review shows Fund Lineup, Models, Plan Default. Download a copy. Do not Submit. |

---

## 5. Order of work

| When | What | Done when |
| --- | --- | --- |
| This week (after Friday’s sheet) | Discuss section 2 with Anitha and Emanuel. Confirm Ravens may own a new plan. | Yes or a different owner, in writing in the channel. |
| Next | Create the plan and the empty suite tree in section 3. No cases yet. | Plan URL saved in this file. |
| Before 8 Jan | Write the P0 cases in section 4. Link each Group 1 and Group 2 case to its Playwright twin. | A tester who was not in the room can run G1-LAND-01 and IST-C23-01 from TFS alone. |
| After 8 Jan, if extended | Partner-complete Group 1 advisor paths, Group 2 submit case, IST Transfer and Pick One. | Separate pass. Not part of the first plan. |

SharePoint stays a parallel track: QA Home, product links, and this suite’s URL once the plan exists. Do not wait on the pages to create the plan, and do not wait on the plan to publish the pages.

---

## 6. Draft story (discuss, do not file yet)

**Title:** Team Ravens — Unqork manual regression plan (Group 1, Group 2, Group 2.2, IST)

**Area:** Portfolio\Team Ravens

**Description:**

The Friday regression inventory lists Playwright for Group 1 and Group 2 and states that Ravens has no manual TFS suite. Plan 647787 is Onboarding API. Suite 836144 is OTP. Plan 656891 is ARK setup. None of those are the Unqork screens.

Create a new test plan, `Team Ravens — Unqork manual regression`, with the suite tree and P0 cases in `knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md`. QA only. Do not file cases under plan 647787. Point each Group 1 and Group 2 case at the existing Playwright class. Group 2.2 and the IST advisor app have no automated twin.

**Acceptance:**

- New test plan exists and is not under 647787 or 656891.
- P0 cases in section 4 exist, with steps and expected results.
- G1-LAND-01 and IST-C23-01 have been executed once in QA and the result is on the case.
- IST cases say stop before Submit.
- Plan URL is added to the Ravens SharePoint QA page when that page is published.

---

## 7. Open questions for the discussion

1. Does Anitha want Ravens to own this plan, or does she want the UI cases under a White plan with Ravens as tester?
2. Is Group 1 landing-per-partner enough for P0, or do they want a full advisor walk per partner before 8 Jan?
3. Who runs the Sales Portal email cases with a real mailbox (Swapnil has Outlook; OTP must not be stored)?
4. IST command center 23 is the P0 shape. Which second shape, if any, is required before 8 Jan (Transfer, Pick One)?
