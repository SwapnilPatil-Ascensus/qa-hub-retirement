# State of work (DOE)

Updated 2026-12-09 (evening). Read this before you say a plan finished, a story passed, or a screen works. If a later check disagrees with a line here, the later check wins and this file should be corrected.

## Current

- **2026-12-10 noon ROLL TO PRO page:** `releases/2026/sprint-112/roll-to-pro/index.html`. Stories 895287, 895865, 882650, and 904337. Shared BAML Group Startup covers 895287 on Your Business and 895865 on Employees. Production checkout is manual.
- **2026-12-10 901461 retest after Erik fix: OBS.** Safe Harbor No default date works on Group 2 and on a fresh Group 2.2 first visit after business more-info is saved. Custom dates are accepted, and Save and continue stays on the recordkeeping screen. Match dates after 1/1/2027 also stay. Group 2.2 Match to Safe Harbor No stays on January 1, 2027 and rejects 12/23/2026. BAML Individual(k) plan 562247 did not show the group date screen. Not ready for ROLL TO PRO. Report: `releases/2026/sprint-112/stories/901461-dual-document-issue/`. Paste draft: `905304-tfs-comment.html`.
- **2026-12-10 ROLL TO PRO — Story 901461 / QA 904935** (Dual Document Issue). QA FAIL on Group 2 BAML Group. Plans 562224 Match OBS (date before 1/1/2027 blocked, error text not visible; dualDocument No on 1/1/2027). 562228 NonElective PASS (dualDocument Yes; planEffectiveDateNew 1/1/2026). 562229 Safe Harbor No FAIL (recordkeeping date choices missing). Group 2.2 not walked (Unqork sign-in). Pack: `releases/2026/sprint-112/stories/901461-dual-document-issue/`. Noon production checkout is manual.
- **2026-12-10 ROLL TO PRO — Story 882650 / task 900867** (Advisor Fee Options). Pack ready: `releases/2026/sprint-112/stories/882650-advisor-fee-options/TOMORROW-ROLL-TO-PRO-2026-12-10.md` + HTML tab **ROLL TO PRO** + `PRO-FEE-FORM-PAGE-STEPS.md`. PRO Sales Portal link + Dec 10 data (`PRO 882650 * 1210`). Advisor-only Opt2 ×3 → Combined PDFs → `evidence/PRO-checkout/` → agent validates. Pause until tomorrow.
- 2026-12-07 Story **895865** / QA task **901235** (Sprint 112) — Allow `participantDOH` equal to `businessEstablishmentDate` (Startup only). **G2.2 Essentials Group PASS** plan **551242** (H&lt;E error; H=E / H&gt;E allowed; E=12/02/2026). PROD-ready playbook: `releases/2026/sprint-112/stories/895865-doh-vs-establishment-date/MANUAL-STEPS-PROD-READY.md` (Sales Portal → email → advisor → sponsor → Employees; TFS links in report header). **Group 2 BAML PASS** plan **551283**. Still open: G2.2 **Raymond James** + **One Digital 3(38)** advisor Group paths. IK CoPilot 551240 N/A (no hire-date screen). Hub report + Stories Home refreshed.
- 2026-12-04/05 overnight **Onboarding KB atlas** (QA only). G1 Ascensus BF **550728** Final/Complete (4 docs). G1 Ascensus Daily Fee Based **550734** Final/Complete (7 docs) — `FIELDS-ASCENSUS-DAILY-FB.md` + screenshots 01–30. G2 BAML IK **550729** through You're all set (3 docs). G2.2 Sales Portal IK Daily Fee **550730** advisor+client spines; DocuSign stalled ~98% — do not reuse. Next G1 atlas: Ascensus Daily Level Comp (`AscensusLC`). Knowledge home: `knowledge/onboarding-kb/INDEX.md`. Ledger: `Docs/PLAN-LEDGER.md`.
- 2026-12-04 Story **882650** documentation pass (no application run). One report now holds the story: `releases/2026/sprint-112/stories/882650-advisor-fee-options/882650-Advisor-Fee-Options-QA-Report.html` (three tabs, Word copy beside it). New finding from the 2026-12-03 production PDFs (`reference/Prod -12032026`, old templates): production merges every field (Plan Name, Plan ID, Option 2 and %, Pro Rata, Section A, Advisor and Employer Name), so the QA failures are regressions against production. The yellow SIGN HERE arrows and the date under the signature are in production too (baseline). IK has no Plan Name or Plan ID fields. The new Group and RJ templates dropped the Per Capita / Pro Rata sub-boxes (confirm with Dev). PDFs are organised per form in `pdf-library/` with production-dated names; PROD images are masked. Plan states refreshed 2026-12-04 8:47 AM: 550158, 550163, 550164, 550172, 550174, 550175 all Complete (8, 15, 7, 8, 7, 7 docs). New standard for every story report: `Docs/REPORT-STANDARD.md` with library `tools/QaReport.ps1` and starter `tools/StoryReport.template.ps1` (copies in IST, LogRocket and the KB playbook). Not verified: Option 1 flat-dollar path, direct-invoice path, Cliff export for the retest plans. TFS not updated.
- 2026-12-03 evening, story **882650** retest 2 (all values populated, 0.5% asset-based fee, dealer and RIA contact with EIN, account no., address line 2, advisor phone). Three new onboardings, all Complete: `IK-02` plan **`550172`**, `GRP-02` plan **`550174`**, `RJ-02` plan **`550175`**. Result: the defect does not depend on missing input. IK: every Section A field merges (plan fee, firm name, EIN, advisor name, CRD, account, address, phone) but Option 2 stays unchecked. Group and Raymond James: Plan Name, Plan ID, Option 1, Option 2 and its %, and all of Section A are blank (RJ keeps the 3(38) box checked). Advisor name and phone on the PDF come from the CRD lookup (A. Reiley Crosby, (443) 564-4600), not from typed values. Evidence `releases/2026/sprint-112/stories/882650-advisor-fee-options/evidence/{IK-02,GRP-02,RJ-02}/` (DocuSign advisor and sponsor pre-sign PDFs, emailed signed PDF, rendered PNGs). Cliff exports were not repeated. Paste comment: `900867-advisor-fee-options-retest2.md`. TFS not updated. LogRocket not part of this story.
- 2026-12-03 Story **882650** (QA task **900867**, Sprint 112) has all three Group 2.2 fee-form plans finished in QA. `IK-01` plan **`550158`** matches `CP iTags (Rev. 9/2026)` and fails because Option 2 stays unchecked while `0.5 %` is filled (Cliff Doc `36570232`). `GRP-01` plan **`550163`** is Complete: the `Rev. 9/2026` Essentials Group template is in Cliff Doc `36575099`, and every iTag field and checkbox is blank. `RJ-01` plan **`550164`** (`146e8ab2-0092-4856-bc87-ec643542a86c`) finished 5:53 PM: CommandId 6 Final, 5 documents, Completed Docs email 5:53 PM, Welcome 5:54 PM, Cliff `EDMS_QA` `4/4 COMPLETE` Doc `36578083`. The Raymond James template is `h.PAI Raymond James iTags (Rev. 9/2026)`. Plan Name, Plan ID, both payment options, and Section A are blank on the sponsor DocuSign PDF, the completed-email PDF, and Cliff. The Section B 3(38) checkbox is checked, and both signatures are stamped `12/3/2026`. Paste comment: `900867-advisor-fee-options-group-rj.md`. TFS not updated.

## Verified

### Story 882650, task 900867, Group 2.2 Individual(k) Advisor Fee Options form (sprint 112, checked 2026-12-03)

- Plan `550158` (`Dynamic:Ascensus`, Individual(k) Daily Advisor Sold Fee Based Startup, `QA SWP 1203 G22 FeeForm IK`) finished end-to-end (`Complete`, `8` rows in `dbo.Document`, `6/6 COMPLETE` in Cliff `EDMS_QA` at `1:19 PM` before 2 `BASIC PLAN DOCUMENT` rows arrived at `1:30 PM`, `InitiatePlanInstallationCmdState = Final`). Note an initial ~64-minute gap between `EstablishPlanSubmitted` (`12:02 PM`) and `InitializePlanEstablishmentCmdState = Final` (`1:06 PM`) before Sponsor DocuSign completed at `1:15 PM`.
- Welcome email (`1:16 PM`, Template A, `550158 QA SWP 1203 G22 FeeForm IK Ik Plan`) and Completed Docs email (`1:18 PM`, 7 PDFs attached including `Advisor Fee Option Form.pdf`) arrived cleanly.
- `email-fee-form.pdf` (`316,185` B) and Cliff `cliff-fee-form.pdf` (`316,186` B, Doc `36570232`) are bit-for-bit identical in content (only XMP export timestamp differs by 28s), remove the pre-sign `"In Process"` watermark, stamp both `Swapnil Patil` signatures (`12/3/2026`), and match `reference/after/AdvisorFeeOptionsCoPilotIK 1.pdf` (`CP iTags Rev. 9/2026`) verbatim.
- Open defect/observations for Aashay: (1) Option 2 checkbox `☐` is unchecked across DocuSign, Email, and Cliff despite `0.5 %` rate populated; (2) `Advisor's Firm Phone Number` pulls Advisor CRD phone (`4435644600`) instead of Dealer phone (`7143074266`); (3) static yellow `SIGN HERE` arrows remain on signed Page 2 and right-hand `Date`/`Title` lines stay blank.

### Story 867081, task 889305, Sponsor Complete Welcome email (sprint 110)

- Group 1 sends template B. Group 2.2 sends template A. Erik Youdal confirmed this on 2026-11-12. The written test case `889305-04` still says template A for Group 1 Ascensus. That case is wrong.
- Template B: subject `Welcome to your Individual(k) plan`, `Dear {name}`, `{business} IK Plan: {client number}`, no Next Steps, fax `218-855-6010`. Ameriprise, J.P. Morgan, and Pershing name themselves in the contribution sentence. Group 1 Ascensus says "your investment provider".
- Template A: subject `Welcome to your Ascensus Individual(k) Plan`, Next Steps with both Fort Washington addresses, "your investment provider", no fax.
- Plans 536668, 536669, 536670, 536671, 536869 match B. Plan 536878 (Group 2.2) matches A. Record: `releases/2026/sprint-110/stories/867081-sponsor-complete-email/`.
- Not done on that story: opening each form and guide link, and scanning the QR with a phone. The task stays open. Swapnil handles TFS.

### Plan states in the QA database (checked 2026-11-19)

- `Msvc_Onboarding` on `RDRE1-QDBBEC02,5100` answers to Windows login `RSD\swpatil`. `Get-QaSql.ps1 -Action Ping` returns it.
- A DOE plan that finished has `OnboardingState.CurrentState = Final` and 4 rows in `Document`. State Farm has 5. This held for 536670, 541357, 541359, and every other Final plan checked. Mail was confirmed for 536670, 541357, and 541359.
- States seen on plans that did not finish: `PlanIdInArkCreated`, `OpportunityCreatedInSalesforce`, `SponsorDataSaved`. They all have 0 documents.
- Group 2.2 plans (offering `Dynamic:Ascensus`) have a blank `CurrentState` and `ArkPlanId`. The plan id is in `Onboarding.PlanId`. A finished one still has 4 documents (536878).
- Group 1 plans have a blank `Onboarding.PlanId` and `PlanType`. The plan id is in `OnboardingState.ArkPlanId`.
- `DataReadModel` and `DataWriteModel` are empty for DOE onboardings. Those tables hold IST data. `recordkeepingEffectiveDate` is not in this database. Read it from the Unqork submission.
- `Get-QaPlanStates.ps1` lists recent plans with a Complete or Not final verdict. Run it before you trust a plan. The 4-document rule was checked on Group 1, State Farm, and Group 2.2 only. BAML plan 540563 (offering `BAMLDailyIKNoAdv`, blank state, 3 documents) stopped at Funding on 2026-11-17, so Not final is right for it. What a finished BAML or ShareBuilder plan looks like is not known.

### Plans from the Copilot sessions on 2026-11-18 and 2026-11-19

- 25 plans were created between 2026-11-18 6:58 AM and 2026-11-19 10:12 AM, plan numbers 541160 through 541359 (one of them, 541160, is a Group 2.2 Sales Portal plan). 12 reached Final. 13 did not. The full list is `Docs/PLAN-LEDGER.md`.
- Plan 541168 (Ameriprise, one of the four in the 875477 investigation) is stuck at `OpportunityCreatedInSalesforce` with no documents. The investigation says all four reached the confirmation screen. The other three (541169, 541170, 541172) are Final.
- On 2026-11-19 between 9:57 and 10:20 AM, three Ameriprise plans finished (541357, 541358, 541359). 541359 is a transfer for Acme Corporation LLC and sent `Ascensus Request for Prior Plan Information - 541359`. The Welcome mails for 541357 and 541359 are template B and say Ameriprise.

### Story 875477 in QA (from TFS, read 2026-11-19, read-only)

- QA task 890361 (Swapnil, Done) says `recordkeepingEffectiveDate` is populated with the correct date on J.P. Morgan 541169, Pershing 541170, Ascensus 541172, Ameriprise 541358, and State Farm 541356. Example value `"recordkeepingEffectiveDate": "11/19/2026"`. Milind Sawde confirmed. ARK task 892395 is Done. I read the TFS text. I did not read the Unqork submissions myself.

### Production checkout for Trakit 29415 (release 2026-11-20)

- A plan for Swapnil's Group 1 and Group 2.2 checkout is in `releases/2026/sprint-111/prod-checkout-trakit-29415/`. It is a plan only. No PRO page was opened. No run has happened. No plan was created, so `Docs/PLAN-LEDGER.md` is unchanged.
- 2026-11-20 8:50 AM: Swapnil set the release to today, Friday 11:00 AM EST. He chose advisor CRD `009211`, SSNs starting `999`, dates `01/01/xxxx`, addresses `<n> Fake Drive`, and business names `QA SWP 1120 <Partner> <Plan type>`. The standard is `Docs/PROD-TEST-DATA-STANDARD.md`. Not yet tried in PRO. When he says the runs are done, the agent reads the mails in Outlook on the web and gives him the Group 1 client number for Milind.
- Cleanup of production test plans: email the plan list to Operations (Rebecca Wichner), who inactivates them in PRO. Found in Russ Holm's forwarded thread. Draft: `releases/2026/sprint-111/prod-checkout-trakit-29415/08-cleanup-email.md`.
- 2026-11-20 10:10 AM: a separate **DOE Production Checkout Agent** now exists (`.cursor/skills/doe-prod-checkout/SKILL.md`, rule `.cursor/rules/doe-prod-checkout.mdc`). The day-of page has tabs (Today, Group 1, Group 2.2, Optional, Results and cleanup, Full docs) with the PRO links, the expected template B and A mails with today's values, and QA Outlook screenshots in `reference/`. Outlook on the web was signed in in the Cursor browser at 10:02 AM and the inbox list could be read. No PRO mail existed yet. Newest Welcome mail was the QA one from Thu 11/19 4:51 PM.
- The PRO links on the page come from the knowledge-base copy of the DOE Product Links page. They were not opened and not re-read from SharePoint.
- 2026-11-20 10:36 AM: roles changed. Anita Moturi runs Group 1 (P1, Ameriprise Transfer) in PRO. Swapnil runs Group 2.2 (P2, Sales Portal). Her Group 1 test data must use `swapnil.patil@ascensus.com` for every email, or the Welcome mail will not reach the agent's Outlook read. Still to confirm with Anita: that she will use that email. Swapnil says the Group 2 run is Group 2.2 (his words: "group two").
- P1 Ameriprise Transfer covers 867081 (template B) and 875477. P2 Group 2.2 Startup covers 867081 (template A). P3 J.P. Morgan and P4 Pershing are optional.
- The Trakit page says start 11:00 AM EST in the header and 10:02 PM implement, 11:00 PM test in the task table. Not resolved.
- Open: cleanup of production test plans, how to read the field in PRO, the timezone for "today", a PRO advisor CRD and test SSN, who owns rollback. Listed in `01-plan.md` section 7.
- Jodi Morrison's Trakit test row names "Group1 Balance Forward Plan / Group2.2 IK Balance Forward Plan". Swapnil owns those two. Confirm with Jodi.

## Not verified

- Story 875477 in PRO. Nothing about PRO is verified.
- Which Unqork module id holds the submission in PRO. QA uses `6792524815bdae364f7e8f7c`.
- Why 13 plans stopped before Final. The DB shows where, not why. Some may have been advisor-only runs on purpose.
- Whether 541168 stuck at Salesforce is a defect or a leftover. Not investigated.
- The mail for plans 541358 and 541353 through 541356. Not read.
- The Unqork submission fields (`rawData`, `recordkeepingEffectiveDate`, `installationType`). Needs a signed-in Unqork session.
- Whether the Sales Portal requires an Unqork login. On 2026-11-11 it loaded with no sign-in. On 2026-11-19 it redirected to a login page with an "Unqork Employee Login" link that goes to Google sign-in.
- LogRocket access from this machine. See `products/logrocket/STATE-OF-WORK.md`.

## Next

1. Swapnil signs in to Unqork QA (Google SSO) and LogRocket.
2. Read the Unqork submissions for 541169, 541170, 541172, 541353, 541355, 541357, 541358, and 541359 and record `recordkeepingEffectiveDate` and `installationType` for each. Write it in `releases/2026/sprint-111/stories/875477-recordkeeping-effective-date/`.
3. Decide with Swapnil what to do with the Not final plans. Do not resume them without asking.
4. Update the 875477 investigation. It does not say plan 541168 never finished.

## Hard rules

- QA only. No `retsupport.unqork.io`. No `secure.ascensus.com` without `-qa`.
- Do not update TFS. Draft the comment in the story folder. Swapnil pastes it.
- Do not write a password, a portal token, an OTP, or a real SSN in any file.
- Add every plan you create to `Docs/PLAN-LEDGER.md` the moment it exists.
- Do not reuse an onboarding that is Not final.
- A plan stopped at an early state is not a pass and not a defect until the story says what the end state should be.
