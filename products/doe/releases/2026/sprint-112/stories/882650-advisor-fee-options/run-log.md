# Run log — 882650 Individual(k) only

One block per run. Write it while you work. A run that stopped early still gets a block.

## Pre-run Portal Check — 2026-12-03 10:06 AM

- QA Sales Portal loaded (`https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74`).
- Partner list: `Ascensus` only.
- Selected `Individual(k)` + `Daily` + `Advisor Sold` + `Fee Based` + `Startup`.
- CRD `6249274` lookup replaced typed advisor email with UAT mailbox on the CRD record; retyped `swapnil.patil@ascensus.com` and generated start mail at `10:06 AM` (`"Set up your client's Individual(k) plan"`).
- No Onboarding row existed yet in `Msvc_Onboarding` until the start link was opened.

---

## Run 1 — 2026-12-03 11:39 AM to 1:27 PM EST (Complete End-to-End Across DocuSign, Email & Cliff)

| | |
| --- | --- |
| Case | `IK-01` (`TC-882650-001` through `TC-882650-010`) |
| Product | Individual(k), Ascensus, Daily, Advisor Sold, Fee Based, Startup (`Dynamic:Ascensus`, Group 2.2 Sales Portal) |
| Plan id | `550158` |
| Onboarding id | `da1ba645-709e-4704-95a3-a5366cfd852a` (`InsertedDateTime: 12/3/2026 11:39:41 AM`) |
| Advisor submission id | `6b119b5804a2a1493d307908` (`ik-copilot-fee-based-comm-based-advisor`) |
| Sponsor submission id | `6b119e64edf0c0f7e50cbf78` (`documentationprocessikloaderscreen`) |
| DocuSign envelope id | `9A412B2D-846E-8AC3-8160-ADD0C4C2036B` (`Advisor signed: ~11:50 AM EST`, `Sponsor signed: ~1:15 PM EST`, `event=signing_complete`) |
| Started from | Existing `10:06 AM` Sales Portal start email (`[EXTERNAL] Set up your client's Individual(k) plan`) — no duplicate start mail sent |
| Data | Business `QA SWP 1203 G22 FeeForm IK`, Address `305 River Street, Harrisburg, PA 17110`, Sponsor EIN `72-8891204`, NAICS `541511`, Advisor CRD `6249274` (`GREENSPRING ADVISORS, LLC`), Dealer `QA River Dealer` CRD `7310482`, Dealer EIN `72-8891203`, Advisor Acct `88001203`, Banking `011000138` / `333555222` (BoA QA Checking). Synthetic area-900 SSN & OTPs not stored. |
| Timeline | `11:39 AM` Advisor started -> `11:50 AM` Advisor DocuSign finished (`You're all set!`) -> `11:52 AM` Sponsor start email -> `12:02 PM` Sponsor hung at `98%` (`EstablishPlanSubmitted`) -> **`1:06:01 PM`** `InitializePlanEstablishmentCmdState = Final` -> **`1:06:43 PM`** `InitializePlanDocumentsCmdState = Final` -> **`1:15 PM`** Sponsor DocuSign finished (`event=signing_complete`) -> **`1:15:39 PM`** Doc `326367ab...` (`ADVISOR FEE OPTIONS`) stored -> **`1:16:08 PM`** `InitiatePlanInstallationCmdState = Final` + Welcome email (`1:16 PM`) -> **`1:18 PM`** Completed Docs email -> **`1:19–1:26 PM`** Cliff `EDMS_QA` (`6/6 COMPLETE`, Doc `36570232`) verified & exported. |
| DB state after | `Get-QaPlanStates.ps1 -FromPlan 550155 -ToPlan 550200`: `550158 \| Dynamic:Ascensus \| (blank) \| 6 \| Complete \| False`. `dbo.Document`: 6 rows (`TRUST/CUSTODIAL AGRMT`, `ADOPTION AGREEMENT`, `RSA`, `RSA`, `ADVISOR FEE OPTIONS` `326367ab-a5f2-4c51-3701-08df51697082`, `PEK`). |

### Did:

1. Verified both Individual(k) reference PDFs exist on disk (`reference/before/AdvisorFeeOptionsCoPilotIK.pdf` and `reference/after/AdvisorFeeOptionsCoPilotIK 1.pdf`) and inspected rendered pages of both. Confirmed `before` is **Balance Forward (`CP IPDU Rev. 8/2023`, `©2023`)** while `after` is **Daily (`CP iTags Rev. 9/2026`, `©2026`)**; used the existing `10:06 AM` Sales Portal Daily Fee-Based start mail.
2. Opened `10:06 AM` start email in Outlook Web -> clicked `Get started` -> walked Advisor workflow (`GREENSPRING ADVISORS, LLC` CRD `6249274`, tested negative equal-CRD rule then distinct Dealer `QA River Dealer` CRD `7310482`, Client `QA SWP 1203 G22 FeeForm IK`, Hybrid lineup, Asset-based fee `0.50%`, RIA Payment Contact = same as dealer `88001203`, `Let’s do it`).
3. In DocuSign Demo (`EnvelopeId: 9A412B2D-846E-8AC3-8160-ADD0C4C2036B`), downloaded pre-sign `Advisor Fee Option Form.pdf` -> `evidence/IK-FeeBased/docusign-fee-form-advisor.pdf` (`238,821` B), screenshotted Pages 1 & 2, signed `ADVISOR SIGN HERE`, clicked `Finish` -> `You're all set!`.
4. Opened `11:52 AM` Sponsor start email, verified Email & Phone OTPs, completed Business Info (`305 River Street`), Owner/Plan Details (synthetic area-900 SSN, DOB `05/14/1988`, EIN `72-8891204`, NAICS `541511`, LLC), Banking (`011000138` / `333555222`), Review, and Employer Acknowledgement (`Continue`).
5. Observed initial `98% Preparing the documents` delay (`12:02 PM` – `12:25 PM` EST: `CommandState = EstablishPlanSubmitted`, `0` docs in SQL/Cliff; control `549364` confirmed Cliff itself was healthy).
6. After `1:06 PM` backend recovery and Swapnil's `1:15 PM` Sponsor DocuSign completion (`event=signing_complete`), re-checked SQL `Msvc_Onboarding` (`6` `Document` rows, `InitiatePlanInstallationCmdState = Final` at `1:16:08 PM`), Outlook Web (`1:16 PM` Welcome email & `1:18 PM` Completed Docs email with 7 PDFs), and Cliff QA (`EDMS_QA`).
7. Downloaded Completed Email attachment `Advisor Fee Option Form.pdf` -> `evidence/IK-FeeBased/email-fee-form.pdf` (`316,185` B), captured live Cliff `DocView.aspx` screenshots for Doc `36570232` (`ADVISOR FEE OPTIONS`, Pages 1 & 2), and exported Cliff's PDF via `IrcImgReq.aspx?What=6` -> `evidence/IK-FeeBased/cliff-fee-form.pdf` (`316,186` B).
8. Ran byte-level diff and 300-DPI pixel comparison across `before`, `after`, `docusign-fee-form-advisor.pdf`, `email-fee-form.pdf`, and `cliff-fee-form.pdf`, and generated all annotated evidence PNGs and 4-way visual comparisons.

### Saw:

- **Template Match Across All 3 Channels (Pass — Even Though Task `900866` Is `To Do`)**: Pre-sign DocuSign (`11:51 AM`), Completed Email (`1:18 PM`), and Cliff QA Doc `36570232` (`1:15 PM`) all serve the updated `Individual(k) Advisor Fee Options and Elections CP iTags (Rev. 9/2026)` / `Copyright ©2026 Ascensus, LLC` template matching `reference/after/AdvisorFeeOptionsCoPilotIK 1.pdf` verbatim (`average daily balance of the Plan`, `(pro rata based on/upon account balance)`, `payment is issued`, cleaned Section A without `*` or duplicate lines, and Page 2 trademark line removed).
- **Email vs Cliff Parity (100% Content Identical)**: `email-fee-form.pdf` (`316,185` B) and `cliff-fee-form.pdf` (`316,186` B) are bit-for-bit identical through byte `239,325` and render identically on Pages 1 & 2. The only file-level differences are the 28-second XMP timestamp (`2026-12-03T18:15:10+00:00` Email vs `18:15:38+00:00` Cliff/DMv10 archival) and corresponding DocuSign PKCS#7 signature/trailer ID.
- **Pre-Sign DocuSign vs Completed Email/Cliff**: Pre-sign `docusign-fee-form-advisor.pdf` (`238,821` B) shows `"In Process"` diagonal watermark and 0 signatures; Completed Email & Cliff copies remove the watermark and stamp **both** `Signed by: Swapnil Patil` + `12/3/2026` on Advisor and Employer signature blocks.
- **DEFECT 1 (High — Still Present on Final Completed Email & Cliff Copies)**: Section B **Option 2 checkbox `☐` remains UNCHECKED** despite `0.5 %` populated on Option 2's rate line across Pre-sign DocuSign, Completed Email, and Cliff Doc `36570232`.
- **DEFECT 2 / Observation (Firm Phone)**: Section A populates Dealer Name (`QA River Dealer`), EIN (`728891203`), Account (`88001203`), Address (`1 Test Drive`), City/State/Zip (`Harrisburg PA 17110`), Advisor (`Swapnil Patil`), and CRD (`6249274`), **but `Advisor's Firm Phone Number` pulls Advisor CRD phone `4435644600` (unformatted)** instead of Dealer phone (`7143074266`).
- **Observation (Page 2 Tags / Date / Yellow Arrows)**: Static yellow `ADVISOR SIGN HERE` and `EMPLOYER SIGN HERE` graphics remain printed on the signed PDF (same as templates), and right-hand `Date` and `Title` lines stay blank while `12/3/2026` is stamped under each signature box.
- **Observation (Initial 64-Min Delay)**: Plan `550158` initially stayed at `98%` (`EstablishPlanSubmitted`, `12:02:19 PM`) until `1:06:01 PM` (`InitializePlanEstablishmentCmdState = Final`), after which Sponsor signing, Emails, and Cliff indexing all completed cleanly.

### Did not check:

- `Option 1` (flat dollar amount) and `"Check here if automated advisor fee processing will NOT be used"` paths.
- Balance Forward Individual(k) Sales Portal variant (`reference/before` was Balance Forward, `reference/after` is Daily; Sales Portal Daily path used for `550158`).
- `GRP-01` (Essentials Group) and `RJ-01` (Raymond James Group) — explicitly out of scope for this pass.

Result: **Fail on Option 2 Checkbox Defect (Template & Delivery Pass across DocuSign, Email & Cliff)**. Evidence: `evidence/IK-FeeBased/docusign-fee-form-advisor.pdf`, `email-fee-form.pdf`, `cliff-fee-form.pdf`, `01`–`20` PNGs, and `pdf-*` annotated & 4-way comparison PNGs.

---

## Run 2 (`GRP-01`) — Ascensus Essentials Group (Daily, Advisor Sold, Fee Based, Non-RJ Fiduciary, Startup) — Started `2:48 PM EST`

- **Sales Portal (`14bd26`)**: Selected `Group Plan`, `Ascensus`, `Advisor Sold`, `Fee Based`, Fiduciary = `Newport Group Consulting` (non-Raymond James default), `Startup`, Significant turnover = `No`, Seasonal staff = `No`, `3(16)` services = `No`. Entered CRD `6249274`, `Swapnil Patil`, `swapnil.patil@ascensus.com`, Sponsor `QA SWP 1203 G22 FeeForm Group`. Clicked `Generate welcome email` -> `Email sent successfully!`.
- **Start Email (`2:48 PM`) & Advisor Landing (`9e30d6`)**: Opened `[EXTERNAL] Set up your client's 401(k) plan` (`2:48 PM`) -> clicked `Get started` -> created `OnboardingId: 4b27dc89-2f0e-4331-9f03-2b15e45c95b0` (`PlanType: Group`, SQL `UpdatedDateTime: 2:49:07 PM`). Typed `(714) 307-4266` and clicked `Get started`.
- **Waiting on Swapnil**: Tab 5 (`Digital Onboarding`, `9e30d6`) is sitting unlocked at `Verify it's you` (Email OTP sent `2:50 PM` to `s*****@ascensus.com`, followed by Phone OTP to `***-***-4266`) so Swapnil can enter the OTPs or approve us to proceed through Advisor onboarding -> DocuSign -> Sponsor onboarding -> Completed Email -> Cliff (`EDMS_QA`).

`GRP-01` later finished on the same onboarding. Plan `550163` is Complete (15 documents). Cliff Doc `36575099`. All fee-form iTags blank. See `Docs/PLAN-LEDGER.md`. Do not start another Group onboarding for this pass.

---

## Run 3 (`RJ-01`) — Raymond James Group — resumed and finished 2026-12-03 5:53 PM EST

| | |
| --- | --- |
| Plan id | `550164` |
| Onboarding id | `146e8ab2-0092-4856-bc87-ec643542a86c` |
| Envelope | `66FC2741-70C0-859D-8019-3ECDFAC7032C` |
| Client | `QA SWP 1203 G22 FeeForm RJ` (`ADDR-13`) |
| Result | Complete. CommandId 6 Final at 5:53:56 PM. `dbo.Document` 5 rows. Cliff `EDMS_QA` `4/4 COMPLETE`, Doc `36578083` (`ADVISOR FEE OPTIONS`, 2 pages). Completed Docs email 5:53 PM. Welcome 5:54 PM. |

The earlier DocuSign Finish click had aborted in the tool. The advisor portion had already completed (sponsor invite at 4:11 PM). The same onboarding was resumed. Sponsor signed at 5:53 PM (`event=signing_complete`, You're all set).

Fee form compared on sponsor DocuSign (`docusign-fee-form-sponsor.pdf`), completed email (`email-fee-form.pdf`, 393,484 bytes, 2 pages), and Cliff (`cliff-fee-form.pdf`, 393,485 bytes, 2 pages). Footer is `h.PAI Raymond James iTags (Rev. 9/2026)`. Plan Name, Plan ID, Option 1, Option 2, and Section A are blank. Section B 3(38) is checked. Both signatures are `Swapnil Patil` / `12/3/2026`.

Result: **Fail on iTag merge. Template and delivery pass.** Evidence: `evidence/Group-RJ/`.



---

## Retest 2 (2026-12-03, 6:00 PM to 7:15 PM EST), all three plans restarted with full input

| Run | Plan | Onboarding | Result |
| --- | --- | --- | --- |
| IK-02 | 550172 | 85e96009-0fff-4809-9046-3e1ee2f9dc79 | Complete 6:16 PM. Option 2 unchecked. Section A merged. |
| GRP-02 | 550174 | 5e8a7214-caf5-43dd-888e-46c02fa40e3b | Complete 6:44 PM. All blank. Two extra start mails (6:26, 6:27 PM) from repeated Generate clicks. The 6:26 PM onboarding was never opened. |
| RJ-02 | 550175 | 77d4b943-331e-4fb5-8306-1566db8532f3 | Start mail 6:52 PM. Advisor signed about 6:58 PM. Sponsor invite 6:59 PM. Sponsor DocuSign signed 7:10 PM. Completed mail 7:10 PM. Welcome 7:11 PM. All blank except 3(38). |

OTPs came from SQL (Get-QaOtp.ps1). The SMS code row appears only after "Resend it". Employee SSN was a synthetic 900-area number typed in the app and not saved. Paste draft: 900867-advisor-fee-options-retest2.md.
