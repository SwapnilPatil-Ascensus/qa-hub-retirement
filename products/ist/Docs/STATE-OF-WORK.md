# State of work

Updated 2026-12-22. Read this before claiming a screen, a table, or a defect. If a later walk contradicts a line here, the later walk wins and this file should be updated.

## Latest

- **IST QA entry (default 2026-12-22):** `POST /onboarding/api/investments` → `investmentId` → Unqork **deep link** on `retsupport-qax` (`loadingpage` or `istfundlineupopenarc`). Skip `secure-qa` portal when SecAuth is down. Doc: `Docs/QA-DEEP-LINK-WORKFLOW.md`. Reuse ids in `Docs/qa-investment-registry.json`. Helper: `scripts/Get-IstDeepLink.ps1`.
- Story **907423** (QA task **909117**), 2026-12-21: **Pass**. Fund lineup inline add-search runs at **3** characters (ticker `VFI`/`VTS`, fund name `500`). Two characters still no lookup. `00-qa-link-matrix.md` in sprint-113 folder explains deep **istfundlineupopenarc** vs portal SSO. Submit not clicked. Paste `909117-tfs-comment-plan.html` then `909117-tfs-comment-results.html`.
- **Sprint 113 follow-ups (deep-link OK when Unqork session is up):** Tasks **908622** / **908623** — regression only; primary QA tasks already closed. Do not Submit.
  - Story [895582](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895582). Closed QA task 899280 (screen pass). Open follow-up [908622](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/908622) To Do, Swapnil Patil: Cash Balance Review, PDF after a set change, regression, negative. Record: `releases/2026/sprint-113/stories/895582-ist-pick-one-custom-model-review-screen-display/`.
  - Story [895581](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895581). Closed QA task 904493 (screen pass). Open follow-up [908623](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/908623) To Do, Swapnil Patil: regression, Startup $2M, Transfer $999,999 and exactly $1,000,000, refresh, Edit. Record: `releases/2026/sprint-113/stories/895581-ist-hide-models-portfolio-review-section-on-revi/`.
- **PROD issue (Jodi)** Target Date save blocked (2026-12-14): Aashay lead `errorDisplayTargetDateSeries` is `""` not `"no"`. Pack: `releases/2026/sprint-112/stories/prod-issue-target-date-save-blocked-errorDisplay/`. QA C23 `14ecb0f1-…` / proposal `261214180412` ready; Cursor browser blocked on Unqork SSO — need Swapnil sign-in to finish Walk A/B. **Dev try:** POST C23 on `internal-api-dev` → `843b70e7-…` / `261214181641`; Dev Unqork loadingpage → **Investment ID is not active or could not be found**; portal OIDC blank. PRO investment not opened by agent.
- Research spike **Plan Default election flags** (2026-12-14): empty/empty is valid (flags not written until delete); error + error-box when `planDefaultElectionDeleted = true`. Pack for Aashay: `releases/2026/sprint-112/stories/spike-plan-default-election-flags/` (`RESEARCH.md` + HTML). No app walk.
- Story 902978 (QA task 903437), 2026-12-11: **Pass with observations**. Create model portfolios on CC 23 stops percentage entry at two decimals. Typing `20.12999999` stays `20.12`. `20`, `20.1`, and `20.12` are accepted. Bulk entry of `33.456789` becomes `33.45` at input time. A real clipboard paste was not delivered by the automation. Totals use the two-decimal values: `0.1 + 0.2 + 99.7` is green `100%`, three `33.33` cells stay red `99.99%`. Save and continue stays blocked while a used column is not 100%, and advances when the used models total 100%. Story 901542 regression on CC 288: Review model portfolios Growth `4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8` displays green `100%`, with no `99.999`. Investments `55f7cb40-ee59-4b9d-ad05-3e2884ac13e1` and `b3a9197e-d54d-4ed6-83ab-ce7f0e134dcf`. Submit was not clicked. Record: `releases/2026/sprint-112/stories/902978-ist-create-model-portfolios-limit-percentage-ent/`. Paste comment `903437-tfs-comment.html` has not been posted.
- Story 904412 (QA Review 905608), 2026-12-10: **Fail**. On CC 23, favorite JodiModelFav-ReTest still shows model allocations. After I'd like to make edits, Create model portfolios shows those allocations, then Save and Continue stores empty models on the current investment. Select model as default is empty. Back shows blank allocations and 0% totals. Investments `77e8ec9b-65bb-41a3-b67c-c8fcb124060a` and `4bf20751-4022-4884-9511-cf7aee0cfbc4`. Use favorite as is was not walked to Review. Submit was not clicked. Record: `releases/2026/sprint-112/stories/904412-ist-favorites-model-portfolios-not-saved/`. Paste comment `905608-tfs-comment.html` has not been posted.
- Story 904337 (QA task 904404), 2026-12-10: **Pass**, ready for ROLL TO PRO. CC 23 Custom, proposal `261210105221`, investment `bed14572-0187-4804-986b-69f189ec7043`. Upload of the fund lineup template added 40 funds. Long names (ZGFAX / ZGFIX) and categories wrap inside their columns. Header left edge and width match the cells under them (difference 0 px) across pages, page size, horizontal scroll, sort, delete, add, and 768 px width. At 768 px the fund count overlaps Upload new file; that is outside this story. Submit was not clicked. Record: `releases/2026/sprint-112/stories/904337-ist-favorites-fix-misaligned-column-headers-on-b/`. Paste comment `904404-tfs-comment.html` has not been posted.

## Verified in QA

- `POST /onboarding/api/investments` then `GET /onboarding/api/investments/{id}` works from this network with no Authorization header. Swagger is the same API: `https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html`.
- The portal link is `data.portalLink` on the GET. It has no advisor password. It redirects to `retsupport-qax.unqork.io` with style `ist-ascensus` and `userRole=Advisor`.
- Command center row **23** (Ascensus, Advisor Sold, Fee Based, fiduciary None) matches when the payload sends plan type `401(k)` and managed account `None`. Those two cells are blank on the sheet. Blank is not "omit the field" for this row.
- Row 23 flags from the GET: fund list Custom, models Custom, plan default Custom, forfeiture Custom, AFCA Custom, satellite No, mapping Yes. Fund list name Ascensus Fee Based. Eligible funds 10,559. Favorites seen for this advisor on this code: `invt12` (240), `invt123` (239). `invtOpt12` belongs to a different investment. Do not reuse it.
- IST Studio at http://localhost:5088 creates that link, shows the flags from the GET, and stores the run in `IstStudio/App_Data/runs.json` (gitignored, contains the token).
- Walk of investment `cd52e18c-79c0-49c6-861c-cfb5ec8636eb`, proposal `261113111315`, first open, stopped on Create target date series. Record: `Docs/walks/2026-11-13-cd52e18c-walk.md`. Submit was not clicked. The link is spent.
- Lineup requires at least 3 funds. `VFIAX`, `VTSAX`, and `VBTLX` resolved on code 23. A ticker suggestion often needs Enter or a click on the choice row. Typing alone does not commit it.
- Target-date controls seen: basis Birth Year, first end year (empty until basis is set; 1940 through about 1970), increment 3, 5, 10, 15, no-date-of-birth default limited to lineup funds, auto-transfer Yes or No. Band rows are an AG Grid. They were not edited.
- Advisor UI calls Unqork, not the onboarding API: `POST /fbu/uapi/workflow/ist/step/{step}/submission/{id}/next` and `PUT /fbu/uapi/modules/{moduleId}/execute`. `POST /investments/{id}/data/save` was not seen.
- Named by the API text: `investments.CommandCenter`, `investments.CommandCenterUpdates`, `investments.Funds`, and the investment data blob. No other table names.
- TFS read works with Windows auth: `http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/`. `scripts/Get-Story.ps1` and `scripts/Get-MyIstStories.ps1` are GET-only (WIQL is a POST that only queries). Story 888041 pulled cleanly, including discussion.
- On 2026-11-13, open items assigned to Swapnil Patil were five tasks. The IST one was **890089** under story **888043**. The other four sit under LogRocket story **879035**.
- Story 888043, command center 23, 2026-11-13. Record: `Docs/walks/2026-11-13-888043-favorite-page.md`. Favorite QA110-A12 (id 254) has 12 tickers. On the first paint of "How would you like to use this saved favorite?", before a radio click, the Fund Lineup showed 10 rows and `1 - 10 of 12`. Page 2 showed LINIX and LIRIX and `11 - 12 of 12`. Selecting "I'd like to make edits" left the count at 10. The old failure (5 rows and `1 - of N`) was not seen.
- invt12 (id 240) has 10 LifePath tickers, all visible on that page. invt123 (id 239) has 5 tickers, all visible. When the list fits on one page, the arrow row is not shown. The range text is in the page. `GET /investments/{id}/favorites` returns id, name, and containsDeletedFunds. The ticker list is `GET /investments/{id}/favorites/{favoriteId}`.
- A new favorite is saved on the step after forfeiture and AFCA (`istreplacefavorite`). If the walk started from a favorite, Yes on the first question replaces that favorite. No leaves it, and a second question saves a new name. invt12 was not replaced.
- Investments `92b7ed9f-fc57-4b21-b7b7-e5394291ccd2` (proposal 261113173458) and `0822d5c3-48bc-4d5c-919a-a7e5433c97ad` (proposal 261113174716) were walked. Both links are spent. The first one reached Review. Submit was not clicked.
- Story 890148, 2026-11-18: at expanded browser width, Plan Default Review headers Target date default funds, Start year, and End year were legible; Fund Lineup and Model Portfolios headers were also visible. Ticker was not shown, and its applicability to the reviewed plan needs product confirmation. A narrow capture made the headings look crowded. Submit was not clicked. The exact Hybrid QDIA scenario was not tested. See `releases/2026/sprint-111/stories/890148-ist-css-column-headers-not-showing-for-hybrid-qd/`.

- Story 889482, 2026-11-18: Edit from the Review page was walked on command centers 196, 307, 107, 38, and 241 (105 and 42 were walked but their ids were not kept). Six cases passed, none failed, one is Blocked, four were not run. The record calls it Pass with observations on reduced scope, not a full-matrix sign-off. See `releases/2026/sprint-111/stories/889482-ist-edit-button-from-review-page-is-erroring-out/`. The comment `892383-test-in-qa.html` has not been posted.

- Story 893804 (task 894170), 2026-11-19: Review hides Edit on Model Portfolios when the Unqork variable `skipModelsCustomML` is `yes`. Walked on command center 160 (ML -FAS): Startup 500,000 and 2,000,000 and Takeover 500,000 hide Edit and drop the Model steps. Takeover 2,000,000 with No shows the Models question and shows Edit. Takeover exactly 1,000,000 shows models. CC 23 (flag `no`) keeps Edit. Browser Back and Forward, refresh and reopen kept the Edit state. Scenario 5 (Yes) reached Create model portfolios and was **not** walked to Review. Verdict Pass with observations. See `releases/2026/sprint-111/stories/893804-ist-hide-models-portfolio-edit-on-review-screen/`. The comment has not been posted.
- A Takeover (`installationType = Transfer`) on CC 160 needs `planType` (for example `401(k)`) in the create call. Without it, Non-Liquid Assets returns 500 "No Gateway Result Found" (`Check planType="Cash Balance"`). CC 23 passes because the studio fills `401(k)`.
- `estimatedAssets` can be posted as a number straight to `POST /onboarding/api/investments`. The studio does not send it. Takeover steps after Non-Liquid Assets: Plan Asset Conversion: Custom (choose Liquidate and re-enroll to go straight to Review, Investment mapping asks for an existing lineup), then Review.
- The create API accepts a duplicate `salesProposalId`. Do not reuse one. Six unused investments with proposal id 31100 exist from a PowerShell slip (the variable `$pid` is read-only, use `$prop`).
- A browser Back from the first Transfer step can leave the investment and open an older URL in the same tab. That is a tab-history effect.

## Reviewed in work items (not independently retested)

- Story 891374, 2026-11-18: reviewed its description, empty Acceptance Criteria field, three discussion comments, and seven images. Post-fix images show Fund Lineup headers Ticker and Fund Name on Use Favorite, Replace Favorite, Review Favorite, and Save Favorite. Target-date images show Target date default funds, Start year, and End year. Developer notes say the Fund Lineup grid had empty header cells because heading text was not supplied; CSS alone could not add labels. No new QA run was performed. See `releases/2026/sprint-111/stories/891374-ist-css-confirm-review-table-headers/`.

## Not verified

- Target-date band editing, forfeiture, AFCA, Review, and Submission. Do not describe those screens as tested.
- Story 888041's first-open defect. The expected error is "A fund that was previously selected is no longer available. Please make a different selection." It shows on the second open and was **not** reproduced here on a first open. Needs a new investment and a favorite whose target-date series uses the lineup funds. The favorite-page fund count in story 888043 is a different check, and that one was walked.
- Story 890148's Hybrid QDIA Review case on CC 189. No matching saved run was available, and no new link was created.
- Studio **Create QA link** was confirmed through the API. The button on the page was not the thing that created `cd52e18c`. The page itself loaded: 314 rows, health pill reachable.
- Asset-band command center rows. The sheet stores a label. The create schema wants a number for `estimatedAssets`. Do not invent the number.
- Whether a later call needs an Authorization header. If it returns 401 or 403, stop.
- Dev Unqork links (`https://retsupport-devx.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId={id}&userRole=Advisor`). **Tested 2026-12-14:** Dev API investment `843b70e7-…` opened on Dev Unqork after Employee Login → modal **Investment ID is not active or could not be found**. QA investment id on Dev host hung on loading. Dev portal → OIDC blank in Cursor. Do not treat Studio “Unqork Dev” column as a working walk path until service wiring / portal SSO is confirmed.
- The Links table in the Studio used to show only the 12 newest runs. It now shows all runs in `runs.json`. Older 13 Nov runs (including proposal 261113173458) were in the file but hidden.
- Unqork Designer. A portal token is not Designer access.
- Any write to TFS. None has been made from this project. Keep it that way.

## Hard rules for the next session

- QA only.
- Do not click Submit on Review the plan unless the user says that investment should be finished.
- Do not call `writefundstoark`, `senddocumentstocliff`, disable, or reset unless the story says so.
- Draft TFS comments. The user pastes them.
- A missing screen is not a bug until the GET flags say that screen should be there.
- `/investments/commandcenter/options` is legal values, not legal combinations. The combination is a row.

## Where the next story goes

`scripts/New-Release.ps1 -Year <yyyy> -Sprint <n> -StoryIds <id>` builds `releases/<year>/sprint-<n>/stories/<story id>-<what it does>/`. One story per folder. A QA task lives in that folder with the story, the evidence, the source, and an HTML comment. The agent fills the analysis, plan, cases, and results using `.cursor/skills/ist-release/SKILL.md`. Results stay `Not run` until someone actually walks them. How the product behaves is written in `Docs/IST-QA-REPORT.md`, not only in the story folder.

Sprint 110 story 888043 is in `releases/2026/sprint-110/stories/888043-saved-favorite-first-10-funds/`. Eight cases passed. Four were not run. The paste file is `890089-qa-testing-saved-favorite-first-10-funds.html`. It has not been posted.


## 2026-11-20 additions

- Story 893804 retest in QA on 2026-11-20: Pass for the 11:00 AM EST release. This supersedes the 2026-11-19 line that says Scenario 5 was not walked: Scenario 5 (CC 160, Takeover 2,000,000, answer Yes, create models) was walked to Review on 2026-11-20 and Edit was shown. Record and payloads: `releases/2026/sprint-111/stories/893804-ist-hide-models-portfolio-edit-on-review-screen/`. The comment has not been posted.
- Model Portfolios on Review (stories 890148 and 891374), CC 23 Custom, six funds, seven model columns (Conservative, Growth & Income, Moderately-Conservative, Moderate, Moderately-Aggressive, Growth, Aggressive): in the QA build of 2026-11-20 about 12:20 PM the model tables have no visible header row (`.ag-header` is `display: none`), tickers are clipped, and the grid columns total 543 px in a 478 px grid. Swapnil says the header change was reverted in QA. His screenshots show a header row with a draggable bar. His PDF shows no header row on the model tables. Review lists models A to Z while Create starts with Conservative. Not yet walked: Fixed and PickOne model flows. Record: `releases/2026/sprint-111/stories/891374-ist-css-confirm-review-table-headers/` (see `story-report.html`).
- Command center `modelExperience`: NotAllowed 174 rows, Custom 99, Fixed 37, PickOne 4. Guide: `Docs/COMMAND-CENTER-GUIDE.md`. Saved payloads M1 to M8, S1 to S5, B1, C23: `Docs/scenarios/payloads/`, script `scripts/New-ScenarioLinks.ps1`.
- A payload can match several command center rows. `matchedCommandCenterCodes` lists them. The final `commandCenterCode` is set after later answers. M4 matched 12 rows (161 to 172), M5 matched 6 (63 to 68), M8 matched 2 (97, 98).
- Figma (IST - FROM SPARK, Onboarding project): opens as swapnil.patil, view and comment only. A partial local copy (page SmartStart Standalone - IN PROGRESS, one of 42 pages) is in `Docs/figma/`. No frames exported yet. Erik Youdal does not see the header change in Figma. See `Docs/FIGMA-SOURCE-OF-TRUTH.md`.
- New standard workflow, templates, regression list and HTML report builder: `Docs/STORY-WORKFLOW.md`, `Docs/REGRESSION-SCREENS.md`, `scripts/Build-StoryHtml.ps1`, `templates/release/`.
- Prod Swagger or API host is still unknown. Ask Aashay Bhargava, Himanshu Mishra or Erik Youdal.

## 2026-11-22 additions

- Story 890140 / task 893180 (IST modules yet to be promoted after the 11/11 miss): revalidated Emma’s 890142 scan. Seven candidates still stand as candidates, not confirmed PRO gaps. Aashay closed 890141; open follow-up is 895586. Share Word `893180-module-promotion-revalidation.docx`; HTML for Swapnil only. Record: `releases/2026/sprint-110/stories/893180-ist-module-promotion-review/`. ADO comment not posted.

## 2026-12-08 additions (task 902595 favorites + non-eligible)

- Task [902595](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902595) under story 902002: **Pass**. CC 23, proposal `261208145056`, investment `e6e1576e-65fd-4106-a9bf-13b7dbbc71f3`. Favorite **Use with no changes** → reopen still offers blank vs Use saved favorite. After `PUT …/noneligiblefunds` (`XXXXX` / QA Exception Fund X), reopen **skips** favorite selection and lands on fund lineup (exception on page 2). Submit not clicked. Paste comment `902595-tfs-comment.html` not posted. Record under `releases/2026/sprint-112/stories/902002-ist-feedback-favorites-issue-with-overwriting-ed/`.

## 2026-12-08 additions (story 902978 create-model two decimals)

- Story [902978](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902978) created by Swapnil as a Product Backlog Item (New, Sprint 112, assigned Himanshu Mishra): **IST Create Model Portfolios — Limit percentage entry to two decimal places**.
- Discovery: on Custom **Create model portfolios**, typing `20.12999999` is allowed; on blur the cell chops to `20.12%`. Jodi Morris: hard stop at two decimals while typing. Separate from Fixed Review rounding (901542).
- Local record: `releases/2026/sprint-112/stories/902978-ist-create-model-portfolios-limit-percentage-ent/` with evidence PNGs and draft cases TC-902978-001 … 005 (Not run until the fix is in QA). No portal token stored. Nothing posted to TFS from the agent after creation.

## 2026-12-07 additions (story 901542 model total rounding)

- Story 901542 / task 901617, QA, first open, command center 288 (Ascensus Mercer 3(38), models Fixed). Proposal 261207084105, investment `8215e1a0-fd1c-41d5-ba3d-644ccdd10928`. Swapnil submitted this link on 2026-12-07, so it will not open again. Three unused spares are in the story links file: proposals 261207093707, 261207093718, and 261207093720.
- On Review model portfolios (`istmodelportfoliosrequiredfixed`) every column total is the text `100%` in green, including Growth (4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8). The production string `99.999999999999` was not on the page. Review lists the same Growth percentages. Verdict: Pass with observations.
- Scroll retest on 2026-12-07 after the Required Fixed module was in QA. Spare 2, proposal 261207093718, investment `861abe32-78a9-45f6-8467-97fd2649b1ca`, not submitted. Growth stays green 100%. The horizontal scrollbar (246 px on that window) puts the full AGGRESSIVE header in view, lined up with the Aggressive cells. Spare 1 (261207093707) opened with an empty fund lineup and was not used for the result. Spare 3 is still unopened. A "Data is loading" dialog stayed over the model grid after the cells had drawn.
- Negative pass the same day on command center 23 (Custom), proposal 261207090148, investment `1c5cde05-d69d-4bae-984e-7195f3deda5e`. Red totals stayed 99.19%, 98.19%, and 99.99%. Green 100% on a true 100 and on 0.1+0.2+99.7. Save and continue blocked. Back did not bring back 99.999. Submit was not clicked. Both links are Abandoned. Record: `releases/2026/sprint-112/stories/901542-bug-ist-production-issue-99-99999999/`. The comment `901617-qa-testing-99-99999999.html` has not been posted.

## 2026-12-04 additions (IST Studio rebuilt as step one of IST testing)

- **Baseline:** the command center workbook (`Docs\Command Center - IST.xlsx`, 314 rows) is still the baseline. The business creates plans on the Partner Dashboard; we create the same records with Swagger or IST Studio. Both paths are written up in `Docs\PARTNER-DASHBOARD.md` and `Docs\COMMAND-CENTER-GUIDE.md`.
- **Starts with the hub:** `hub.config.json` has `autostart: true` on ist-studio, and `Start-QaHub.ps1` starts it (port 5088). Checked: hub restart brought Studio up, health OK.
- **Studio pages:** Create a link (story id names the plan `QA <story> C<row>`, unspent links for the same row are offered for reuse), Partner dashboard (form, statuses, real-plan profile, positive and negative sample ideas), Knowledge base (workbook column rules, fund lists with models and satellite funds, Swagger operations, glossary and guides).
- **Tracker:** `POST /api/links/{id}/status` sets Created, Opened, Walking, Submitted or Abandoned. The Links table shows it next to the dashboard status from the last CSV import. `runs.json` stays gitignored.
- **Data scripts:** `scripts\Import-IstPlanExport.ps1 -Csv <file>` (profile and snapshot), `scripts\Export-CommandCenterReference.ps1` (workbook sheets modelSets, modelsAgeBased, satelliteFunds, Checklist_Procedures), `scripts\Build-PartnerDashboardDoc.ps1`.
- **Not done on purpose:** no records were created on the dashboard and no real link was created while testing.
- **Open:** the workbook says modelsAgeBased, modelSets and satelliteFunds instructions are PENDING. Several terms still need Julie (see the end of `IST-GLOSSARY.md`).
