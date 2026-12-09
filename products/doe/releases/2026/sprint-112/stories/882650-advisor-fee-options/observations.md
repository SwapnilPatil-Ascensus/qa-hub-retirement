# Observations & Defects — 882650 (Individual(k) Advisor Fee Options)

Story: [882650](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/882650) | QA Task: [900867](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900867)  
Updated: 2026-12-09 evening — **ROLL TO PRO day pack ready for 2026-12-10**. Pause until PRO checkout.

### ROLL TO PRO 2026-12-10 (ready — paused)
- Day pack: `TOMORROW-ROLL-TO-PRO-2026-12-10.md` · playbook `PRO-FEE-FORM-PAGE-STEPS.md` · HTML tab **ROLL TO PRO**.
- PRO Sales Portal: `https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` (host must not be `-qa`/`-qax`).
- Dec 10 data (`1210`): businesses `PRO 882650 IK/GRP/RJ 1210`; EINs `27/36/45-9991210`; accounts `99912101–03`.
- Scope: advisor-only Opt2 ×3 → Download Combined PDF → `evidence/PRO-checkout/`.
- Agent cue after PDFs: *882650 PRO PDFs ready — validate evidence/PRO-checkout*.

---

## Defects to File / Flag for Dev (Aashay Bhargava)

### Defect 1 (High / Functional Mapping) — Section B Option 2 Checkbox Is UNCHECKED Across DocuSign, Completed Email, and Cliff Despite Asset-Based Fee Populated
- **Where observed**:
  - Pre-sign DocuSign Demo (`EnvelopeId: 9A412B2D-846E-8AC3-8160-ADD0C4C2036B`, `docusign-fee-form-advisor.pdf`, Page 1)
  - Completed-Documents Email (`1:18 PM EST`, `email-fee-form.pdf`, `316,185` B, Page 1)
  - Cliff QA `EDMS_QA` (`ADVISOR FEE OPTIONS`, Doc ID `36570232`, `cliff-fee-form.pdf`, `316,186` B, Page 1)
- **Expected**: Selecting *"Collect an asset-based amount from the plan assets"* (`0.50%`) on the Advisor fee screen should check the **Option 2** checkbox `☑` AND populate `0.5 %` on the Option 2 annual fee line.
- **Actual**: `0.5 %` populates on the Option 2 fee blank, **but the Option 2 checkbox `☐` remains unchecked on ALL THREE copies (DocuSign, Completed Email, and Cliff)**.
- **Impact**: Section A explicitly states: *"If no option is selected in Section B. below Ascensus will not initiate the processing of the payment of the Advisor Fees and Employer will need to pay the Advisor directly."* Directly related to child task `900863` (*Check PDFs for signing tags and field mappings*).
- **Evidence**: `evidence/IK-FeeBased/05-advisor-fee-election-highlighted.png`, `08-docusign-advisor-page1-highlighted.png`, `pdf-email-completed-p1-highlighted.png`, `19-cliff-docview-550158-p1-highlighted.png`, `pdf-compare-all-sources-p1.png`.

### Defect 2 (Minor / Field Mapping Obs) — Section A `Advisor's Firm Phone Number` Uses Advisor CRD Phone (`4435644600`) Instead of Dealer / RIA Phone
- **Where observed**: Page 1 Section A on DocuSign, Completed Email, and Cliff (`Advisor's Firm Phone Number` = `4435644600`).
- **Expected**: When RIA payment contact = *"Same as dealer"* (`QA River Dealer`, Dealer phone `(714) 307-4266`), all Firm fields should reflect the selected Dealer/RIA firm consistently, with clean phone formatting. (Note: the Unqork RIA Payment Contact screen has no phone field.)
- **Actual**: Firm Name (`QA River Dealer`), Firm EIN (`728891203`), Account (`88001203`), and Address (`1 Test Drive, Harrisburg PA 17110`) come from Dealer/RIA, while `Advisor's Firm Phone Number` pulls the **Advisor's CRD phone (`4435644600`, unformatted)**. Confirm with Dev/PO if intended or needs remapping to Dealer phone.
- **Evidence**: `evidence/IK-FeeBased/06-ria-payment-contact-highlighted.png`, `pdf-email-completed-p1-highlighted.png`.

---

## Key Forensic Comparisons ("What's the Difference?")

### 1. Reference Before (`CP IPDU Rev. 8/2023`, `©2023`) vs Reference After & Live QA (`CP iTags Rev. 9/2026`, `©2026`)
- **Option 2 calculation wording (Balance Forward -> Daily)**: `"based upon the total market value of the Plan as of the last business day of the quarter (excluding any frozen assets)"` changed to `"based upon the average daily balance of the Plan"`.
- **Pro rata text added**: Option 1 adds `(pro rata based on account balance)`; Option 2 adds `(pro rata based upon account balance)`.
- **Payment phrasing**: `"a check is issued"` changed to `"payment is issued"` in both Option 1 and Option 2.
- **Section A cleanup**: Removes `*` required markers on all labels, removes `"*Check this box if the Advisor information in the Contact Information section should be used here."`, and removes the duplicate `Advisor's Firm EIN` and `Advisor's Account Number` lines at the bottom of Section A.
- **Page 2 footer**: `CP IPDU (Rev. 8/2023)` / `Copyright ©2023` updated to `CP iTags (Rev. 9/2026)` / `Copyright ©2026`; removes `Individual(k)™ is a trademark of Ascensus, LLC.`
- **QA Verdict on Template**: Even though child task [900866](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900866) (*QA deployment*) still shows `To Do`, **QA already serves the exact `CP iTags (Rev. 9/2026)` template** across DocuSign, Completed Email, and Cliff.

### 2. Pre-Sign DocuSign (`11:51 AM`, `238,821` B) vs Completed Email (`1:18 PM`, `316,185` B) & Cliff (`316,186` B)
- **Pre-sign DocuSign (`docusign-fee-form-advisor.pdf`)**: Shows diagonal `"In Process"` watermark and zero signatures.
- **Completed Email (`email-fee-form.pdf`) & Cliff (`cliff-fee-form.pdf`, Doc `36570232`)**: Remove the `"In Process"` watermark and stamp **both** `Signed by: Swapnil Patil` + `12/3/2026` on Advisor and Employer signature blocks on Page 2.
- **Completed Email vs Cliff (`EDMS_QA`)**: **100% identical document content, layout, fields, signatures, and unchecked Option 2 checkbox**. Binary byte comparison shows bytes `0..239,325` are bit-for-bit identical; the only bytes differing are the 28-second export timestamp (`2026-12-03T18:15:10+00:00` Email vs `18:15:38+00:00` Cliff/DMv10 archival in `dbo.Document`) and DocuSign's PKCS#7 `/Contents` signature & PDF `/ID` trailer.

---

## Additional Observations

1. **Page 2 Static Yellow `SIGN HERE` Arrows & Blank `Date` / `Title` Lines**:
   - On the completed Email and Cliff PDFs, the yellow `ADVISOR SIGN HERE` and `EMPLOYER SIGN HERE` arrow images remain visible on the signed document (baked into the base PDF template, same as `before`/`after`).
   - DocuSign stamps `12/3/2026` directly beneath the `Signature` box while the separate right-hand `Date` and `Title` lines remain blank.

2. **Temporary `98% Preparing the documents` Delay (`12:02 PM` -> `1:06 PM`)**:
   - After Employer Acknowledgement `Continue` at `12:02:19 PM`, `InitializePlanEstablishmentCmdState` remained in `EstablishPlanSubmitted` for ~64 minutes (`plugAllPlanDocumentsPas` polled `status: None` 27x, while `plugGetAcknandSign` returned `"sponsorSigningStatus": "completed"` prematurely).
   - At `1:06:01 PM` (`InitializePlanEstablishmentCmdState = Final`) and `1:06:43 PM` (`InitializePlanDocumentsCmdState = Final`), backend processing finished, allowing Sponsor DocuSign completion at `1:15 PM` (`InitiatePlanInstallationCmdState = Final` at `1:16:08 PM`), Welcome email (`1:16 PM`, Template A), Completed Docs email (`1:18 PM`, 7 PDFs), and Cliff indexing (`6/6 COMPLETE`). Note this latency/early-status behavior for Dev/Env awareness.

3. **Note on `VIEW COMPLETED DOCUMENTS` Button in Completed Email**:
   - Clicking `VIEW COMPLETED DOCUMENTS` inside the `1:18 PM` email redirects to `apps-d.docusign.com/sign/error/envelope-not-found` in an unauthenticated browser session (normal DocuSign sender-auth guard when the recipient isn't signed in as `Eddie Hooper`), while all 7 completed PDFs (including `Advisor Fee Option Form.pdf`) are attached directly to the email.

4. **Sales Portal Observations (Pre-Run 2026-12-03)**:
   - Partner dropdown is `Ascensus` only; Raymond James appears only for `Group + Advisor Sold + Fee Based`.
   - Advisor CRD `6249274` lookup overwrites typed advisor email with the CRD UAT mailbox (`swapnil.patil@ascensus.com` must be retyped after lookup).
   - Dealer CRD must differ from Advisor CRD (`"Dealer CRD cannot be equal to Advisor CRD."`); distinct CRD `7310482` succeeded.

---

## Coverage Gaps & Recommendations

1. **Story `882650` Scope Verification (Nothing Else Changed)**: Verified against `source/882650/story.md` and `story.json` — Story `882650` covers **only the 3 Advisor Fee Options & Elections PDFs** (`Ascensus Essentials I(k)`, `Ascensus Essentials Group`, `Raymond James Group`). No other documents changed in this story.
2. **All 3 Reference Pairs (`before/` vs `after/`) Compared**:
   - **Pair 1 (`IK-01`, `AdvisorFeeOptionsCoPilotIK*.pdf`, 2 pgs -> 2 pgs)**: `Rev. 8/2023` Balance Forward (`©2023`) -> `Rev. 9/2026` Daily `CP iTags` (`©2026`), `(pro rata...)`, `payment is issued`, cleaned Section A, removed Page 2 trademark line. (Verified live in QA Plan `550158`.)
   - **Pair 2 (`GRP-01`, `AdvisorFeeOptionsElectionsAscensus*.pdf`, 4 pgs -> 3 pgs)**: Completely removes AFCA (`Options 3 & 4`, `Sections C & D` shortfall/forfeiture, AFCA clauses in Opt 1/2 & Sec A, and `(whether from the AFCA...)` in Page 3 Bullet 1), removes `Per Capita / Pro Rata` sub-checkboxes under Opt 1 & 2, switches Opt 2 to `average daily balance of the Plan`, updates to `(pro rata...)` and `payment is issued`, moves cleaned Section A (`Payment Information`, no `*` or `*Check this box...`) to Page 1, consolidates `3(38)` + `Display of Advisor Fees` on Page 2, moves Signatures to Page 3, and updates all 3 footers to `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)` / `Copyright ©2026 Ascensus, LLC.` (See `evidence/Reference-Diffs/pdf-compare-grp-before-vs-after.png`.)
   - **Pair 3 (`RJ-01`, `AdvisorFeeOptionsElectionsRaymondJames*.pdf`, 2 pgs -> 2 pgs)**: Removes `(not including the Plan's AFCA)` / `Per Capita / Pro Rata` sub-checkboxes in Opt 1 & 2, updates Opt 2 to `average daily balance of the Plan`, adds `(pro rata...)`, changes `a check is issued` -> `payment is issued`, removes `*` markers and `*Check this box...` in Section A, keeps `3(38) Investment Manager` checkbox pre-checked `☒`, drops `(whether from the AFCA...)` in Page 2 Bullet 1, and updates both footers to `UFE Advisor Fee Options and Elections h.PAI Raymond James iTags (Rev. 9/2026)` / `Copyright ©2026 Ascensus, LLC.` (See `evidence/Reference-Diffs/pdf-compare-rj-before-vs-after.png`.)
3. **Retest Individual(k) After Option 2 Checkbox Fix**: Once Dev fixes the Option 2 checkbox mapping (and confirms/addresses `Firm Phone` mapping and `98%` `EstablishPlanSubmitted` latency), run a fresh Individual(k) plan end-to-end and also cover **Option 1 (flat dollar)** and **Direct Invoice checkbox**.
4. **Remaining Scope (`GRP-01` & `RJ-01`) Watch-Outs**: When running `GRP-01` and `RJ-01` in QA, specifically check whether the **Option 1/Option 2 checkbox unchecked defect (`TC-882650-005`)** and `Advisor's Firm Phone Number` mapping (`TC-882650-006`) repeat on Group & RJ, verify `3(38)` remains pre-checked `☒` on `RJ-01`, and verify `Display of Advisor Fees Agreement` + 3-page layout on `GRP-01`.
5. **Update Task `900866` & `900869`**: Confirm with Aashay whether Group and Raymond James PDFs are already deployed to QA alongside Individual(k) (`Rev. 9/2026`), and verify Option 2 checkbox fix in QA before PRO deployment (`900869`).

---

## GRP-01 and RJ-01 (checked 2026-12-03, same day)

### Defect 3 (High) — Essentials Group fee form, plan `550163`
Every data-merge field and checkbox on `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)` is blank on the advisor DocuSign copy, the sponsor DocuSign copy, and Cliff Doc `36575099` (3 pages). The Adoption Agreement in the same Group envelope did merge. Evidence: `evidence/Group-Ascensus/`.

### Defect 4 (High) — Raymond James fee form, plan `550164`
Template is `UFE Advisor Fee Options and Elections h.PAI Raymond James iTags (Rev. 9/2026)`, 2 pages, envelope `66FC2741-70C0-859D-8019-3ECDFAC7032C`. On the sponsor DocuSign PDF, the 5:53 PM completed-email PDF (`email-fee-form.pdf`, 393,484 bytes), and Cliff Doc `36578083`:
- Plan Name, Plan ID, Option 1, Option 2 (the `0.5%` election does not appear), and all of Section A are blank.
- Section B 3(38) checkbox is checked, with the Raymond James acknowledgement.
- Advisor and Employer signatures are both `Swapnil Patil`, dated `12/3/2026`. Advisor Name, Employer Name, and Title lines stay blank.
- Sponsor envelope listed only `Advisor Fee Option Form.pdf` (2 pages). Cliff `EDMS_QA` shows `4/4 COMPLETE` for plan `550164`.

CommandId 6 reached Final at 5:53:56 PM. Welcome mail arrived at 5:54 PM. Evidence: `evidence/Group-RJ/`.


---

## Retest 2 (2026-12-03 evening): every value populated

Three new onboardings: IK-02 plan 550172, GRP-02 plan 550174, RJ-02 plan 550175. All Complete. Inputs on every plan: 0.5% asset-based fee, dealer with CRD and phone, RIA payment contact with EIN and account number, address line 2, advisor CRD 6249274, advisor SMS phone (714) 307-4266 (RJ-02 kept the CRD phone (443) 564-4600 on the advisor page as a contrast).

- **Defect 1 reproduces with full input (IK-02).** Plan fee 0.5, firm name, EIN, advisor name, CRD, account number, address, and phone merge. Option 2 checkbox stays unchecked. Evidence evidence/IK-02/.
- **Defect 3 reproduces with full input (GRP-02).** Entire form blank, including the 0.5%. Evidence evidence/GRP-02/.
- **Defect 4 reproduces with full input (RJ-02).** Blank except 3(38) checked. Evidence evidence/RJ-02/ (envelope 91B72411-F9C6-855A-81EF-6278BEC603B5, emailed PDF 393,639 B).
- **Advisor information sourcing.** The advisor name and the phone on the PDF come from the CRD lookup (A. Reiley Crosby, GREENSPRING ADVISORS, LLC, 4435644600), not from typed text. The advisor landing-page phone is only the SMS OTP number. Changing it does not change the PDF.
- Not repeated: Cliff export and Option 1 path.


## PROD baseline (2026-12-04 analysis of the 2026-12-03 production PDFs)

The three production PDFs in `reference/Prod -12032026` are on the old templates and are fully merged. They are the baseline for QA.

| Item | PRODUCTION (old template) | QA (new template) |
| --- | --- | --- |
| Plan Name, Plan ID (Group, RJ) | Filled | Blank |
| Option 2 checkbox and % | Ticked, filled | IK: % filled, box unticked. Group, RJ: blank |
| Pro Rata sub-box (Group, RJ) | Ticked | Sub-boxes removed by the new template. Confirm with Dev |
| Section A (8 fields) | Filled | IK filled. Group, RJ blank |
| Advisor Name, Employer Name (signature page) | Filled | IK filled. Group, RJ blank |
| Signature stamps and dates | Present | Present |
| Yellow SIGN HERE arrows, date under the signature | Present | Present. Baseline, not a defect |
| Individual(k) Plan Name / Plan ID | No such fields | No such fields |

So Defects 1, 3 and 4 are regressions against production, not gaps that were already there. Observation 2 is new: the Firm Phone on IK shows the advisor (CRD) phone in both QA runs.

PROD images are masked (values become light-blue blocks, checkboxes stay visible). Unmasked PROD renders were deleted. Do not copy PROD names or ids into any document.

The report is `882650-Advisor-Fee-Options-QA-Report.html`; the comparison images are in `evidence/compare/`.
## RJ-03 retest (2026-12-07) — Aashay RJ-only blank-PDF fix — CORRECTED

- **Scope:** Group 2.2 Raymond James Group only (task 901925 / story 882650). IK and Essentials Group not retested.
- **Plan 551284** / onboarding `9d575528-929c-4c7b-9041-846d3b785a55` / envelope `A12F2C10-16D9-84E8-81AE-A1D810C70713`.
- **Correction (Swapnil 2026-12-07 evening):** Earlier agent note that Option 2 checkbox was ticked was **wrong**. Re-checked DocuSign screenshots, Downloads PDF, and rendered PDF pages — **Option 2 checkbox is UNCHECKED** while `0.5 %` is filled. Same defect class as IK Defect 1.
- **What now merges (PASS vs RJ-01/02 blank):** Plan Name `QA SWP 1207 G22 FeeForm RJ3 401k`, Plan ID `551284`, Option 2 **rate** `0.5 %`, Section A firm/EIN/advisor/address/phone. Template `h.PAI Raymond James iTags (Rev. 9/2026)`. Page 2 Advisor Name `A. Reiley Crosby`.
- **FAIL:** Option 2 selection checkbox stays empty (`☐`) on advisor DocuSign, sponsor DocuSign, and the downloaded PDF (`Your_documents_are_ready_for_signature 7.pdf`, SHA256 `E5EDA10C…`, identical to library advisor pre-sign). PROD baseline has Option 2 **checked**.
- **OBS:** CRD No. and Account Number still blank on PDF.
- **Flow:** Advisor + Sponsor signed; plan **Complete, 12 docs**. Completed-docs email not received in this session; attached Cliff/download copy matches the pre-sign binary (In Process watermark).
- Evidence: `evidence/RJ-03/07-user-opt2-checkbox-FAIL.png`, `09c-opt2-only.png`, `08-pdf-render-p1.png`, `05-…`, `06-…` + `pdf-library/RJ-Raymond-James/6-QA-RETEST3-RJ-03_plan551284_*.pdf`.

## IK-03 retest (2026-12-07 evening) — claimed Individual(k) Option 2 checkbox fix — STILL FAIL

- **Scope:** Group 2.2 Individual(k) Daily Advisor Sold Fee Based only. Claimed Opt2 checkbox fix check after RJ-03 findings went to Aashay.
- **Plan 551285** / onboarding `12db4e63-8a61-47d4-801e-16504852c99a` / submission `6b173972edf0c0f7e50fa0fe` / envelope `DFD423C8-B9C8-8051-81F5-8D88D5C6072A`.
- **Business** `QA SWP 1207 G22 FeeForm IK3`, ADDR-25 `1030 IK Fee Lane`, Harrisburg PA 17110, EIN `72-8891342`. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`), RIA same-as-dealer EIN `72-8891343` / acct `88001342`. Asset-based fee **0.50%**.
- **PASS:** Template still `CP iTags (Rev. 9/2026)`; Option 2 **rate** merges as `0.5 %`; Section A firm/EIN/advisor/CRD/account/address merge (`QA River Dealer`, `728891343`, `A. Reiley Crosby`, `6249274`, `88001342`, `1 Test Drive`).
- **FAIL (Defect 1 still open):** Option 2 selection checkbox stays **UNCHECKED** (`☐`) on advisor DocuSign pre-sign while `0.5 %` is filled. Same mapping defect as IK-01 / IK-02 / RJ-03 Opt2 checkbox.
- **Flow status:** Advisor reached DocuSign fee form (Not final — not signed through sponsor). Checkbox verdict does not need sponsor completion.
- Evidence: `evidence/IK-03/01-advisor-fees-opt2-0.5pct.png`, `02-docusign-p1-opt2-checkbox-FAIL.png`, `03-opt2-checkbox-crop-FAIL.png`.

## IK-04 retest (2026-12-08) — Ajay claimed Individual(k) Option 2 checkbox fix — PASS

- **Scope:** Group 2.2 Individual(k) Daily Advisor Sold Fee Based Startup only. Ajay claimed Opt2 checkbox fix; retested IK first.
- **Plan 553421** / onboarding `1f5f8eab-b474-437a-b265-4111be055c48` / submission `6b182d0504a2a1493d33958f` / envelope `B55824A3-34F2-8F73-802B-D9C964C40803`.
- **Business** `QA SWP 1208 G22 FeeForm IK4`, ADDR-27 `1050 IK Fee Court`, Harrisburg PA 17110, EIN `72-8891346`. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`), RIA same-as-dealer EIN `72-8891347` / acct `88001346`. Asset-based fee **0.50%**.
- **PASS (Defect 1 closed on IK):** Option 2 selection checkbox is **CHECKED** and rate merges as `0.5 %` on advisor DocuSign pre-sign / downloaded PDF.
- **PASS:** Template `CP iTags (Rev. 9/2026)`; Section A firm/EIN/advisor/CRD/account/address (`QA River Dealer`, `728891347`, `A. Reiley Crosby`, `6249274`, `88001346`, `1 Test Drive`, `Harrisburg PA 17110`).
- **OBS (unchanged):** Firm Phone still maps advisor CRD phone `4435644600` (not dealer `7143074266`).
- **Flow status:** Advisor reached DocuSign fee form (Not final — not signed through sponsor). Checkbox verdict does not need sponsor completion.
- Evidence: `evidence/IK-04/` (`01-advisor-fees-opt2-0.5pct.png`, `02-docusign-p1-opt2-checkbox-PASS.png`, `03-opt2-checkbox-crop-PASS.png` / `09c-opt2-only.png`, `08-pdf-render-p1.png`, `docusign-advisor-presign.pdf` 407,655 B SHA256 `1F051CEE…`).

## GRP-03 retest (2026-12-07 evening) — Essentials Group blank-merge retest — PARTIAL PASS

- **Scope:** Group 2.2 Ascensus Essentials Group Newport Daily Advisor Sold Fee Based Startup (last of the three fee forms). Prior Defect 3 = entire form blank on GRP-01/02.
- **Plan 551286** / onboarding `23160a94-773b-48fd-82d5-53085c20bb04` / submission `6b173fa40c394d7443231a96` / envelope `2CF9280D-90CC-84E2-81CC-1C913AC607C1`.
- **Business** `QA SWP 1207 G22 FeeForm GRP3`, ADDR-26 `1040 GRP Fee Drive`, Harrisburg PA 17110, Sponsor EIN `72-8891344`. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`), RIA same-as-dealer EIN `72-8891345` / acct `88001344`. Asset-based fee **0.50%**.
- **PASS vs GRP-01/02 blank:** Template `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)` 3 pages. Plan Name, Plan ID `551286`, Option 2 **rate** `0.5 %`, most of Section A (firm name, advisor name, CRD, account, address, city/state/zip, phone `7143074266`), and Advisor Name on p3 now merge.
- **FAIL (same Opt2 checkbox class as RJ/IK):** Option 2 selection checkbox stays **UNCHECKED** (`☐`) while `0.5 %` is filled.
- **FAIL (new mapping):** Advisor's Firm EIN field shows **`QA River Dealer`** (firm name) instead of dealer EIN `728891345`.
- **Flow status:** Advisor DocuSign pre-sign captured (Not final — not signed through sponsor). Blank-merge fix and Opt2 checkbox verdict do not need sponsor completion.
- Evidence: `evidence/GRP-03/` (`01-advisor-fees-opt2-0.5pct.png`, `08-pdf-render-p1.png`, `09c-opt2-only.png`, `10-crop-sectionA.png`, `11-crop-plan-header.png`, `docusign-advisor-presign.pdf` 255,393 B SHA256 `1C90E6BA…`).

## GRP-04 retest (2026-12-08) — Essentials Group Opt2 + Firm EIN after IK-04 PASS — PARTIAL PASS

- **Scope:** Group 2.2 Ascensus Essentials Group Newport Daily Advisor Sold Fee Based Startup. Retest after Ajay Opt2 checkbox fix (IK-04 PASS).
- **Plan 553422** / onboarding `b21a95bc-a090-4cbe-9f56-e0978c6da9ba` / envelope `887F2D72-9131-8DD8-81C9-E54E21CA0855` / DocuSign `ti=523617b4…`.
- **Business** `QA SWP 1208 G22 FeeForm GRP4`, ADDR-28 `1060 GRP Fee Way`, Harrisburg PA 17110, Sponsor EIN `72-8891348`. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`), RIA same-as-dealer EIN `72-8891349` / acct `88001348`. Asset-based fee **0.50%**. Hybrid lineup.
- **PASS (Opt2 checkbox closed on Group):** Option 2 selection checkbox is **CHECKED** and rate merges as `0.5 %` on advisor DocuSign pre-sign. Plan Name / Plan ID `553422` merge.
- **FAIL (Firm EIN mapping still open):** Advisor's Firm EIN field still shows **`QA River Dealer`** (firm name) instead of dealer EIN `728891349`. Account number blank on this capture.
- **OBS:** Firm Phone maps `4435644600` (advisor CRD phone) on this render.
- **Flow status:** Advisor DocuSign pre-sign captured (Not final — not signed through sponsor). Enough for Opt2 + EIN verdict.
- Evidence: `evidence/GRP-04/` (`01-advisor-fees-opt2-0.5pct.png`, `02-docusign-p1-opt2-PASS-ein-FAIL.png`, `docusign-advisor-presign.pdf` 424,062 B SHA256 `6E8D120CCE5F…`).

## RJ-04 retest (2026-12-08) — Raymond James Opt2 after IK/GRP PASS — PASS (Complete)

- **Scope:** Group 2.2 Raymond James 3(38) Daily Advisor Sold Fee Based Startup. Opt2 checkbox retest after Ajay fix (IK-04 + GRP-04 PASS).
- **Plan 553425** / onboarding `9a50c86d-c18f-488a-8490-69871c8e4fa5` / Cliff ADVISOR FEE OPTIONS Doc **36731602**.
- **Business** `QA SWP 1208 G22 FeeForm RJ4`, ADDR-29 `1070 RJ Fee Path`, Sponsor EIN `72-8891350`, RIA/dealer EIN `72-8891351` / acct `88001350`. Asset-based **0.50%**. Hybrid lineup. Advisor CRD `6249274` / Dealer `7310482`.
- **Opt2:** PASS — Option 2 **CHECKED** + `0.5 %` on completed-email PDF (closes RJ-03 FAIL).
- **Firm EIN:** PASS — `728891351` (numeric; contrast GRP-04 FAIL).
- **Section A OBS:** CRD No. and Account Number blank; Firm Phone = CRD `4435644600`.
- **Delivery:** Advisor + sponsor signed; plan **Complete, 13 docs**. Completed-docs zip filed under `evidence/RJ-04/completed-docs-backup/`; library `7-QA-RETEST4-RJ-04_plan553425_email-signed.pdf` (318,490 B, SHA256 `6B449530…`).
- **Report:** CURRENT tabs only in `882650-Advisor-Fee-Options-QA-Report.html`; prior history in Archive tab + `archive/report-pre-current-2026-12-08/`.
- **Share:** `share-ian-jodi-2026-12-08/RJ-04_plan553425_Advisor-Fee-Options_email-signed_Opt2-PASS.pdf`. Do not reuse plan.


## PROD compare (2026-12-08) — Essentials Group Firm EIN (masked baseline)

- Source: `pdf-library/GRP-Essentials-Group/renders/3-PRODUCTION-2026-12-03_old-template-merged-masked-p2.png` (Rev. 1/2020 — PRO still on this revision for this form).
- **Section A Firm Name:** populated (`QA River Dealer`).
- **Section A Firm EIN:** **BLANK** on PROD merge (not numeric; not firm name).
- **Vocal:** PROD does **not** show firm-name-in-EIN. PROD leaves Firm EIN empty on the old template. After GRP-05, QA Rev. 9/2026 maps numeric EIN correctly — still call out PRO blank Firm EIN before release.

## GRP-05 retest (2026-12-08 evening) — Firm EIN revalidation — PASS

- **Scope:** Group 2.2 Ascensus Essentials Group Newport Daily Advisor Sold Fee Based Startup. Fresh plan after GRP-04 Firm EIN FAIL (firm name in EIN field).
- **Plan 553433** / onboarding `9e6b3b49-9150-44e4-8774-34384fb4a725` / envelope `75DD2673-E0B4-8EA7-807B-D32ABCC608FE` / DocuSign `ti=840748595743467b…`.
- **Business** `QA SWP 1208 G22 FeeForm GRP5`, ADDR-30 `1080 GRP Fee Lane`, Harrisburg PA 17110, Sponsor EIN `72-8891352`. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`), RIA same-as-dealer EIN `72-8891353` / acct `88001352`. Asset-based fee **0.50%**. Hybrid.
- **PASS (Firm EIN closed on Group):** Advisor's Firm EIN shows numeric **`728891353`** (not firm name). Firm Name remains `QA River Dealer`.
- **PASS (Opt2 holds):** Option 2 selection checkbox **CHECKED** + rate `0.5 %`. Plan Name / Plan ID `553433` merge.
- **Flow status:** Advisor DocuSign pre-sign captured (Not final — not signed through sponsor). Enough for Opt2 + EIN verdict.
- **Share:** `share-ian-jodi-2026-12-08/GRP-05_plan553433_Advisor-Fee-Options_DocuSign-presign_Opt2-PASS_FirmEIN-PASS.pdf` (replaces GRP-04 FAIL package; prior FAIL under `prior-GRP-04-FirmEIN-FAIL/`).
- Evidence: `evidence/GRP-05/` (`02-docusign-p1-opt2-PASS-ein-PASS.png`, `09c-opt2-only.png`, `10-crop-sectionA.png`, `12-crop-firm-ein.png`, `docusign-advisor-presign.pdf` 424,091 B SHA256 `DA15EAC487D5…`). Library `8-QA-RETEST5-GRP-05_plan553433_docusign-advisor-presign.pdf`.

## Regression recheck (2026-12-08 evening) — IK-04 + RJ-04 evidence

- Re-inspected CURRENT IK-04 Section A crop: Firm EIN **`728891347`** numeric PASS; Opt2 PASS held.
- Re-inspected CURRENT RJ-04 Section A crop: Firm EIN **`728891351`** numeric PASS; Opt2 PASS + Complete held.
- No new IK/RJ mapping regressions observed against tonight’s GRP-05 PASS.

## RJ-05 Complete (2026-12-08 evening) — CRD / Account / Employer Name — PASS

- **Scope:** Group 2.2 Raymond James 3(38) Daily Advisor Sold Fee Based Startup. Full advisor + sponsor Complete after RJ-04 Section A CRD/Account blanks.
- **Plan 553435** / onboarding `fcc130d8-ff18-417f-abf4-04dcb214ab95` / envelope `43D824D0-970F-813F-817B-F0B541CF08B5` / SQL ADVISOR FEE OPTIONS `00375a95-7ed6-4c57-6d88-08df5581ac05`.
- **Business** `QA SWP 1208 G22 FeeForm RJ5`, ADDR-31 `1090 RJ Fee Lane`, Sponsor EIN `72-8891354`, RIA/dealer EIN `72-8891355` / acct `88001354`. Asset-based **0.50%**. Advisor CRD `6249274` / Dealer `7310482`.
- **Opt2:** PASS — checkbox glyph `n` at X=37.8 Y=568.3 + rate `0.5`.
- **Section A:** Firm EIN `728891355` PASS; **CRD `6249274` PASS**; **Account `88001354` PASS** (closes RJ-04 blanks).
- **Page 2:** Advisor Name + **Employer Name `Swapnil Patil` PASS** (Aashay Employer Name fix).
- **Flows:** Advisor DocuSign + Sponsor DocuSign both finished (`signing_complete` → You're all set). Plan **Complete, 14 docs**. Welcome email 6:27 PM. Cliff `NEW_BUSINESS` PEK Doc `241277` COMPLETE; ADVISOR FEE OPTIONS twin still indexing beyond PEK at capture time.
- Evidence: `evidence/RJ-05/` (`04-docusign-field-verification.txt`, `05-sponsor-allset.png`, `07-sponsor-signed-field-verification.txt`, sponsor-signed combined PDF). Library `8-QA-RETEST5-RJ-05_plan553435_*`. Do not reuse.

## IK-06 overnight (2026-12-08 ~7:30–9:30 PM) — Option 1 flat dollar — advisor PASS; sponsor SMS OTP still blocked

- **Scope:** Group 2.2 IK CoPilot Daily Advisor Sold Fee Based Startup. Option 1 flat dollar ($2,500) Complete path (paired with GRP-06 Opt2).
- **Plan 553436** / onboarding `037b2ba6-9d74-46fa-8415-5d9be4bd7513` / advisor submission `6b18a1210422a96352e6c52f` / sponsor submission `6b18a4cf…` then resume `6b18a5d1…` / overnight resume submission `6b18bcca…`.
- **Business** `QA SWP 1208 G22 FeeForm IK6`, ADDR-32 `1100 IK Fee Blvd`, Sponsor EIN reserved `72-8891356`, RIA EIN `72-8891357` / acct `88001356`. Fee: Flat Amount **$2500** Pro rata. Hybrid. Advisor CRD `6249274` / Dealer `7310482`.
- **PASS (Option 1 dollar checkbox + amount):** Advisor DocuSign Combined PDF SHA256 `52174D6B…` (407,345 B). Checkbox glyph `n` at X=54.8 Y=533.9 next to Option 1; amount `2500` at Y≈523. Option 2 unchecked (no left-gutter check glyph at Opt2 Y≈447). Template `CP iTags (Rev. 9/2026)`.
- **PASS (Section A):** Firm Name `QA River Dealer`; Firm EIN **`728891357`** numeric; CRD **`6249274`**; Account **`88001356`**; Employer/Advisor name lines include `Swapnil Patil` on p2.
- **OBS (Review UI):** Fee Collection expand shows Flat Amount / `$2500` / dealer / EIN / acct, but does **not** surface a readonly value for “How should the fees be deducted” (Pro rata) even though that election was made on the fee page.
- **BLOCK (sponsor Complete):** Client business phone set to synthetic `7175551356`. Overnight resume (portal start link) lands on verified-user with only **Text/Call me at `***-***-1356`** — no path to change phone before OTP. Earlier: email OTP (type 3) worked; phone SMS OTP (type 1, UserId `111072`) creates a row but **`LastOtpCodeIssued` stays NULL**. **Do not use synthetic `717-555-xxxx` for sponsor SMS — use CRD phone `4435644600` on business before Complete.**
- Evidence: `evidence/IK-06/` (`01-fee-opt1-flat-2500.png`, `02-review-fee-opt1-flat-2500.png`, `02-review-fee-values.txt`, `03-advisor-allset.png`, `04-docusign-field-verification.txt`, `docusign-advisor-presign.pdf`). Library `9-QA-RETEST6-IK-06_docusign-advisor-presign.pdf`. Do not reuse.

## GRP-06 overnight (2026-12-08 ~7:55–9:30 PM) — Option 2 0.50% — advisor PASS; sponsor Complete PASS (Firm EIN still FAIL on fee form)

- **Scope:** Group 2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup. Option 2 asset % (paired with IK-06 Opt1 dollar).
- **Plan 553437** / onboarding `f27b3326-5d7b-4768-a258-3f6367666464` / advisor submission `6b18a6d60c394d744323dd4e` / sponsor submission `6b18abc40c394d744323e588` / envelope `53CE2172-E042-8737-81CF-1460A3CA080F`.
- **Business** `QA SWP 1208 G22 FeeForm GRP6`, ADDR-33 `1110 GRP Fee Blvd`, Sponsor EIN `72-8891358`, RIA EIN `72-8891359` / acct `88001358`. Fee: Asset Based **0.50%**. Phone **`4435644600`** (CRD — SMS OTP issued).
- **PASS (Option 2 checkbox + rate):** Advisor DocuSign Combined PDF SHA256 `3A0DBA8F…` (423,957 B). Checkbox glyph `n` at X=54.8 Y=393.0 + rate `0.5`. Option 1 unchecked. Template `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)`.
- **PASS (Section A partial):** Firm Name `QA River Dealer`; Advisor Name `A. Reiley Crosby`; CRD `6249274`; Account `88001358`; Address `1 Test Drive` / Harrisburg PA 17110.
- **FAIL (Firm EIN blank):** Expected numeric `728891359` from RIA same-as-dealer; no 7–9 digit EIN token on page 1 (contrast GRP-05 PASS Firm EIN `728891353`). Likely related to skipping optional “more business info” / Angular bind flakiness on RIA same-as-dealer path during advisor fill.
- **PASS (sponsor Complete):** Sponsor OTP (email + SMS) → business through Acknowledgement → notices → DocuSign Finish (`event=signing_complete`) → You're all set (`evidence/GRP-06/05-sponsor-allset.png`). Plan ledger **Complete, 13 docs** (incl. `ADVISOR FEE OPTIONS` SQL row `f6e2828f-…` Inserted ~9:26 PM). Welcome email 9:26 PM. DocuSign “Completed: Your documents…” notices 9:25 PM (no Ascensus multi-PDF attachment yet at capture).
- **OBS (Firm Phone):** Still maps advisor CRD phone `4435644600` (known).
- **OBS (Review UI Opt2):** Fee Collection expand shows Pro rata value (unlike IK-06 Opt1 Review which hid Pro rata).
- **OBS (DocuSign viewer):** Pages 1–3 showed “This page cannot be displayed”; Combined PDF download still works.
- **OBS (Unqork template leak on sponsor Eligibility):** Warning text rendered unresolved token `{{data.getEnv.REMOTE_ROOT}}` before the part-time employees message.
- **OBS (plan-design Review contact blank):** “If you’d like to make a change, please contact us at .” — phone/email missing after “at”.
- **OBS (Contribution Elections AE=No):** Hidden auto-enrollment type/rate stayed `ng-invalid` until Angular validators cleared; Save blocked until cleared (or AE set Yes).
- Evidence: `evidence/GRP-06/` (`00-plan.txt`, `01-fee-opt2-0.50.png`, `01b-ria-same-as-dealer.png`, `02-review-fee-*`, `04-docusign-field-verification.txt`, `docusign-advisor-presign.pdf`, `05-sponsor-allset.png`, `sponsor-review-confirm.png`). Library `9-QA-RETEST6-GRP-06_plan553437_docusign-advisor-presign.pdf`. Do not reuse.

## GRP-07 (2026-12-09 morning) — Firm EIN retest after GRP-06 blank FAIL — PASS (advisor DocuSign)

- **Scope:** Group 2.2 Ascensus Essentials Group Newport Daily Advisor Sold Fee Based Startup. Opt2 asset **0.50%**. Goal: confirm Firm EIN merges numeric when RIA same-as-dealer EIN is carefully bound (vs GRP-06 blank FAIL).
- **Plan 554532** / onboarding `fde662e8-1a78-44af-ab75-bc343c0b3717` / advisor submission `6b19683604a2a1493d345851` / envelope `73312B9A-DBD8-8EEB-81E5-D3C217C509E7`.
- **Business** `QA SWP 1209 G22 FeeForm GRP7`, ADDR-34 `1120 GRP Fee Court`, Harrisburg PA 17110, Sponsor EIN reserved `72-8891360`, RIA/dealer EIN `72-8891361` / acct `88001360`. Phone **`4435644600`**. Advisor CRD `6249274` / Dealer CRD `7310482` (`QA River Dealer`).
- **PASS (Firm EIN closed vs GRP-06):** Advisor Combined PDF SHA256 `081A7284…` (424,013 B). Firm EIN numeric **`728891361`** at X=266.0 Y=218.6 (not blank; not firm name).
- **PASS (Opt2 holds):** Checkbox glyph `n` at X=54.8 Y=393.0 + rate `0.5` at Y≈381.9. Plan Name / Plan ID `554532` merge.
- **PASS (Section A):** Firm Name `QA River Dealer`; Advisor `A. Reiley Crosby`; CRD `6249274`; Account `88001360`.
- **PASS (Review UI):** Fee Collection showed Asset Based / `0.5%` / Pro rata / Dealer EIN `72-8891361` / Same as dealer / acct `88001360` before Continue.
- **State:** Advisor DocuSign `event=signing_complete` (Not final — sponsor path not required for this Firm EIN retest).
- **OBS:** RIA EIN/acct can clear from Angular model if Save fires before bind sticks — re-assert `advisorDealerEIN` / `advisorDealerAcctNum` immediately before Continue. DocuSign viewer still “page cannot be displayed”; Combined PDF download works.
- Evidence: `evidence/GRP-07/` (`00-plan.txt`, `01-fee-opt2-0.50.png`, `02-review-fee-*`, `03-advisor-signing-complete.png`, `04-docusign-field-verification.txt`, `docusign-advisor-presign.pdf`). Do not reuse.

## LOCKED template sanity (2026-12-09 midday) — Aashay lock → advisor-only Opt2 retest

- **Scope:** After Aashay locked fee-form templates (~10:42), advisor-only DocuSign Opt2 **0.50%** + Firm EIN on IK / Essentials Group / Raymond James. Keep apart from CURRENT tabs; report tab **Locked PDF ready to PRO**.
- **LOCKED-IK-08 — FAIL / blocked:** Plan **554698** / onboarding `8423fa12-3f10-450e-8a8b-7c2e2969b5dc` / business `QA SWP 1209 G22 Locked IK8` ADDR-35. Fee Opt2 elected; DocuSign hung ~98% Preparing documents → workflow error. DB still **0 Docs / Not final**. Tip (reopen Get started → next/next) did not produce a signed packet. Evidence `evidence/LOCKED-IK-08/`.
- **LOCKED-IK-09 — agent DocuSign prepare FAIL; manual PDF PASS (DocuSign path):** Plan **554836** agent hang ~98% → workflow error (session). Swapnil manual Individual(k) DocuSign succeeded. Filed `evidence/LOCKED-IK-09/docusign-advisor-presign.pdf` (219,050 B, SHA256 `3AB3004D…`, envelope `C4EE2EA6-…`). PdfPig: template **CP iTags (Rev. 9/2026)**; **Opt1 CHECKED** + amount **`$555`**; Firm EIN numeric **`991234515`** PASS; Firm `RJ QA re-Test Corporation LLC`; Advisor/CRD/Acct/address merge PASS; Firm Phone `4435644600` OBS. **Not an Opt2 packet** — Opt2 for IK remains CURRENT **IK-04**.
- **LOCKED-GRP-08 — PASS:** Plan **554834** / onboarding `465d27c6-caec-456e-ab73-7f92a0d06512` / `QA SWP 1209 G22 Locked GRP8` ADDR-36. Dealer EIN `72-8891372` → Firm EIN **`728891372`**. Opt2 CHECKED + `0.5%`; Required Sign Here; `signing_complete`. Evidence `evidence/LOCKED-GRP-08/` (`02-review-fee.png`, `04-docusign-p1-opt2-ein.png`, field verification).
- **LOCKED-RJ-08 — PASS:** Plan **554835** / onboarding `7d30f516-15e6-4d03-8734-f6cdd2d0b547` / `QA SWP 1209 G22 Locked RJ8` ADDR-37. Envelope `4AB9283C-844B-8F10-818B-7CBBCEC4094F`. Dealer EIN `72-8891374` → Firm EIN **`728891374`** / acct `88001373`. EnvelopePDF verify: Opt2 CHECKED + `0.5%` + Firm EIN PASS (viewer “page cannot be displayed” — Print → EnvelopePDF). Sign Here → Finish → `event=signing_complete` → You're All Set. DB still Not final / 0 Docs at capture (advisor-only). Evidence `evidence/LOCKED-RJ-08/`.
- **OBS:** Agent IK DocuSign prepare hang (~98%) looks session-related — manual was fast. Firm Phone CRD-phone OBS unchanged. Do not reuse agent IK-08/09 plans.
