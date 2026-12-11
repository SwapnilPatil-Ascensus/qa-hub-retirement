# Plan ledger

Every QA plan an agent or Swapnil creates goes in this table. Add the row when you create the plan, not at the end of the session. A plan that stops early still gets a row, because an unfinished plan can be mistaken for a finished one.

Refresh the state column with `.\Get-QaPlanStates.ps1 -FromPlan <first> -ToPlan <last>`. It is read-only.

**Complete** means DB state `Final` with 4 documents (5 on State Farm). A blank state with 4 documents is complete for Group 2.2. **Not final** means the plan stopped before the sponsor finished. The DB does not say why. Do not reuse a Not final onboarding. Start a new one.

Last refreshed 2026-12-07 ~1:55 PM from the DB (`Get-QaPlanStates.ps1 -SinceHours 24`: 551240, 551242, 551283 Not final / 0 docs among others). Prior 2026-12-04 refresh: 550158–550175 Complete.

## 2026-12-07 (story 895865 / task 901235)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 551240 | Dynamic:Ascensus G2.2 Sales Portal IK CoPilot | (IK CoPilot Startup) | Not final | 0 | 12/7 8:49 AM | 895865 | `a2a0b225-3b46-4387-91b3-3b34c6982fec` | No Employment Information hire-date screen on this path. Switched to Group. Do not reuse. |
| 551242 | Dynamic:Ascensus G2.2 Essentials Group Direct Sold None fiduciary Startup | QA SWP 1207 DOH Group | Not final | 0 | 12/7 8:57 AM | 895865 | `451930dd-e398-468a-9f32-0f1426c52a4e` | **DOH vs establishment PASS** on Employees: H&lt;E error; H=E and H&gt;E allowed. E=`12/02/2026`. EIN `72-8891322`. Submission `6b16bb2a0422a96352e571e3`. Stopped before Review Submit. Evidence `releases/2026/sprint-112/stories/895865-doh-vs-establishment-date/evidence/qa-g22-group/`. Do not reuse. |
| 551283 | BAML Group Startup | QA Hub DOH G2 BAML LLC | Not final | 0 | 12/7 ~1:46 PM | 895865 | `81c1589f-3a29-46f1-9bf3-987d5c5acab9` | **DOH vs establishment PASS** on Employees: H&lt;E error; H=E and H&gt;E allowed. E=`12/02/2026`. EIN `72-8891330`. Submission `6b16fee3edf0c0f7e50f4c92`. Evidence `releases/2026/sprint-112/stories/895865-doh-vs-establishment-date/evidence/qa-g2-baml/`. Stopped before Review Submit. Do not reuse. |
| 551284 | Dynamic:Ascensus G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup | QA SWP 1207 G22 FeeForm RJ3 | Complete | 12 | 12/7 3:48 PM | 882650 | `9d575528-929c-4c7b-9041-846d3b785a55` | **RJ-03** after Aashay RJ blank-PDF fix. Envelope `A12F2C10…`. Text merge PASS (Plan/ID, 0.5%, Section A) but **Option 2 checkbox UNCHECKED** (FAIL; same class as IK Defect 1). Complete, 12 docs. Evidence `.../evidence/RJ-03/`. Do not reuse. |
| 551285 | Dynamic:Ascensus G2.2 IK CoPilot Daily Advisor Sold Fee Based Startup | QA SWP 1207 G22 FeeForm IK3 | Not final (advisor DocuSign) | 0 | 12/7 ~5:57 PM | 882650 | `12db4e63-8a61-47d4-801e-16504852c99a` | **IK-03** Opt2 checkbox retest. Envelope `DFD423C8…`. Fee election 0.50% asset-based. **Option 2 checkbox still UNCHECKED** while `0.5 %` + Section A merge. ADDR-25. Evidence `.../evidence/IK-03/`. Do not reuse. |
| 551286 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1207 G22 FeeForm GRP3 | Not final (advisor DocuSign) | 0 | 12/7 ~6:24 PM | 882650 | `23160a94-773b-48fd-82d5-53085c20bb04` | **GRP-03** blank-merge retest. Envelope `2CF9280D…`. **Blank merge FIXED** (Plan/ID, 0.5%, most Section A) but **Opt2 checkbox UNCHECKED** + **Firm EIN maps firm name** (`QA River Dealer`) instead of `728891345`. ADDR-26. Evidence `.../evidence/GRP-03/`. Do not reuse. |

## 2026-12-08 (story 882650 / task 900867)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 553421 | Dynamic:Ascensus G2.2 IK CoPilot Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm IK4 | Not final (advisor DocuSign) | 0 | 12/8 ~11:15 AM | 882650 | `1f5f8eab-b474-437a-b265-4111be055c48` | **IK-04** Ajay Opt2 checkbox retest. Envelope `B55824A3…`. Fee 0.50% asset-based. **Option 2 checkbox CHECKED** + `0.5 %` + Section A merge (PASS). ADDR-27. Evidence `.../evidence/IK-04/`. Do not reuse. |
| 553422 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm GRP4 | Not final (advisor DocuSign) | 0 | 12/8 ~11:38 AM | 882650 | `b21a95bc-a090-4cbe-9f56-e0978c6da9ba` | **GRP-04** after IK-04 PASS. Envelope `887F2D72…`. **Opt2 checkbox CHECKED** + `0.5 %` + Plan/ID merge (PASS). **Firm EIN still FAIL** (shows `QA River Dealer` not `728891349`). ADDR-28. Evidence `.../evidence/GRP-04/`. Do not reuse. |
| 553425 | Dynamic:Ascensus G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm RJ4 | Complete | 13 | 12/8 ~1:44 PM | 882650 | `9a50c86d-c18f-488a-8490-69871c8e4fa5` | **RJ-04** Opt2 PASS (CHECKED + 0.5%). Firm EIN `728891351` PASS. Advisor+sponsor Complete. Cliff ADVISOR FEE OPTIONS `36731602`. Email PDF `7-QA-RETEST4-RJ-04_plan553425_email-signed.pdf`. Evidence `.../evidence/RJ-04/`. Do not reuse. |
| 553433 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm GRP5 | Not final (advisor DocuSign) | 0 | 12/8 ~4:38 PM | 882650 | `9e6b3b49-9150-44e4-8774-34384fb4a725` | **GRP-05** Firm EIN retest after GRP-04 FAIL. Envelope `75DD2673…`. **Opt2 CHECKED** + `0.5 %`. **Firm EIN PASS** numeric `728891353` (closes firm-name mapping). ADDR-30. Evidence `.../evidence/GRP-05/`. Share GRP-05 PASS PDF. Do not reuse. |
| 553434 | Dynamic:Ascensus G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm RJ5 (abandoned duplicate start) | Not final | 0 | 12/8 ~5:37 PM | 882650 | `06a2f02c-1c82-4639-9ed0-01ea93fe9fdc` | Abandoned — wrong/stale start link. Do not reuse. |
| 553435 | Dynamic:Ascensus G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm RJ5 | Complete | 14 | 12/8 ~6:26 PM | 882650 | `fcc130d8-ff18-417f-abf4-04dcb214ab95` | **RJ-05** advisor+sponsor Complete. Opt2 CHECKED + 0.5%; Firm EIN `728891355`; CRD `6249274`; Acct `88001354`; Employer Name `Swapnil Patil` PASS. ADDR-31. Envelope `43D824D0…`. SQL ADVISOR FEE OPTIONS `00375a95-…`. Evidence `.../evidence/RJ-05/`. Do not reuse. |
| 553436 | Dynamic:Ascensus G2.2 IK CoPilot Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm IK6 | Not final (sponsor phone OTP) | 0 | 12/8 ~7:45 PM | 882650 | `037b2ba6-9d74-46fa-8415-5d9be4bd7513` | **IK-06** Option 1 flat **$2500** advisor PASS (Opt1 checkbox + amount + Section A). Sponsor still blocked on synthetic phone `7175551356` SMS OTP (no code issued); resume shows only Text/Call to `***-***-1356`. ADDR-32. Evidence `.../evidence/IK-06/`. Do not reuse. |
| 553437 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1208 G22 FeeForm GRP6 | Complete | 13 | 12/8 ~9:26 PM | 882650 | `f27b3326-5d7b-4768-a258-3f6367666464` | **GRP-06** Opt2 **0.50%** advisor+sponsor Complete. Advisor PDF: Opt2 checkbox PASS; Firm EIN blank FAIL (expected `728891359`). Welcome 9:26 PM. Envelope `53CE2172-…`. ADDR-33; phone `4435644600`. Evidence `.../evidence/GRP-06/`. Do not reuse. |

## 2026-12-10 (story 901461 / task 904935)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 562224 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc Match | Not final | 0 | 12/10 9:41 AM | 901461 | `775c0d60-8e92-46cd-9267-c81afa35b7c7` | Walk A Safe Harbor Match. Submission `6b1ab9cd0c394d744324e05b`. EIN reserved `72-8891380`. ADDR `120 Dual Doc Way`. Do not reuse. |
| 562228 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc NE | Not final | 0 | 12/10 9:56 AM | 901461 | `3e3a3ee9-68f7-4613-bd45-7c8be3d9e3cf` | Walk B Safe Harbor NonElective. Submission `6b1abd550c394d744324e7d0`. EIN reserved `72-8891381`. ADDR `121 Dual Doc Way`. Do not reuse. |
| 562229 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc NoSH | Not final | 0 | 12/10 10:08 AM | 901461 | `d7ed4647-40bc-41cf-9f07-11c9e1a3e488` | Walk C Safe Harbor No. Recordkeeping date choices missing. Submission `6b1ac0320422a96352e7f589`. EIN reserved `72-8891382`. ADDR `122 Dual Doc Way`. Do not reuse. |
| 562240 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc Match2 | Not final | 0 | 12/10 1:18 PM | 901461 | `03ea575b-26a1-4652-8bce-a2cb6b3c7cb7` | Retest after Erik fix. Safe Harbor Yes Basic Match. Submission `6b1aecba04a2a1493d35613f`. EIN `72-8891401`. ADDR `130 Dual Doc Way`. Do not reuse. |
| 562244 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc NE2 | Not final | 0 | 12/10 ~3:07 PM | 901461 | `4293accb-e3ed-44d0-86e3-43705aeb57fb` | Fresh NonElective confirmation after retest. Submission `6b1af43e0422a96352e82a18`. EIN `72-8891402`. ADDR `131 Dual Doc Way`. Do not reuse. |
| 562245 | BAMLDailyGroup Startup | QA SWP 1210 DualDoc NoSH2 | Not final | 0 | 12/10 ~3:20 PM | 901461 | `1aac4c45-d8ca-4486-9652-314025848d8a` | Fresh Safe Harbor No first-arrival check. Submission `6b1b072d0c394d744325350b`. EIN `72-8891403`. ADDR `132 Dual Doc Way`. Do not reuse. |
| 562247 | BAMLDailyIKNoAdv Startup | QA SWP 1210 DualDoc IK | Not final | 0 | 12/10 ~3:50 PM | 901461 | `45643ca1-ccb6-456b-8b4d-481825e34d68` | BAML Individual(k) regression after Dual Doc fix. Submission `6b1b0feeedf0c0f7e511ce35`. EIN `72-8891404`. ADDR `140 Dual Doc Way`. Do not reuse. |
| 562248 | Dynamic:Ascensus G2.2 Group Direct Sold None Startup | QA SWP 1210 DualDoc G22 Match | Not final | 0 | 12/10 ~4:02 PM | 901461 | `0c28b183-8e77-4b37-a27b-247622a0837d` | Group 2.2 regular Dual Document walk. Submission `6b1b120f0422a96352e8469d`. EIN `72-8891405`. ADDR `141 Dual Doc Way`. Do not reuse. |
| 562249 | Dynamic:Ascensus G2.2 Group Direct Sold None Startup | QA SWP 1210 DualDoc G22 NoSH | Not final | 0 | 12/10 ~4:15 PM | 901461 | `c9ef9f32-a918-4cc7-9417-0bb94b46cda0` | Fresh Group 2.2 Safe Harbor No first-visit walk. Submission `6b1b15aeedf0c0f7e511d600`. EIN `72-8891406`. ADDR `142 Dual Doc Way`. Do not reuse. |
| 562250 | Dynamic:Ascensus G2.2 Group Direct Sold None Startup | QA SWP 1210 DualDoc G22 NE | Not final | 0 | 12/10 ~4:38 PM | 901461 | `903c3f98-7309-4060-ae8b-06a7244fa0bf` | Fresh Group 2.2 NonElective walk. Submission `6b1b1a8404a2a1493d358e20`. EIN `72-8891407`. ADDR `143 Dual Doc Way`. Do not reuse. |

## 2026-12-11 (story 901461 / task 905304)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 563325 | BAMLDailyGroup Startup | QA SWP 1211 DualDoc Match | Not final | 0 | 12/11 ~1:00 PM | 901461 | `0209d2f0-15af-4083-9f06-517cef0712db` | Dec 11 regular Match walk after Dual Document update. Submission `6b1c378aedf0c0f7e5126d69`. EIN `72-8891408`. ADDR `144 Dual Doc Way`. Tax year end 12/31. Do not reuse. |

## 2026-12-09 (story 882650 / task 900867)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 554532 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1209 G22 FeeForm GRP7 | Not final (advisor DocuSign) | 0 | 12/9 ~9:41 AM | 882650 | `fde662e8-1a78-44af-ab75-bc343c0b3717` | **GRP-07** Firm EIN retest after GRP-06 blank FAIL. Envelope `73312B9A-…`. Opt2 CHECKED + `0.5%`. **Firm EIN PASS** numeric `728891361`. ADDR-34; RIA EIN `72-8891361` / acct `88001360`; phone `4435644600`. Evidence `.../evidence/GRP-07/`. Do not reuse. |
| 554698 | Dynamic:Ascensus G2.2 IK CoPilot Daily Advisor Sold Fee Based Startup | QA SWP 1209 G22 Locked IK8 | Not final (DocuSign prepare / workflow error) | 0 | 12/9 ~11:04 AM | 882650 | `8423fa12-3f10-450e-8a8b-7c2e2969b5dc` | **LOCKED-IK-08** post-lock sanity. Opt2 0.50% elected; hung ~98% Preparing documents / workflow error; **0 Docs**. ADDR-35; RIA EIN `72-8891370` / acct `88001370`. Evidence `.../evidence/LOCKED-IK-08/`. Do not reuse. |
| 554834 | Dynamic:Ascensus G2.2 Essentials Group Newport Daily Advisor Sold Fee Based Startup | QA SWP 1209 G22 Locked GRP8 | Not final (advisor DocuSign) | 0 | 12/9 ~12:16 PM | 882650 | `465d27c6-caec-456e-ab73-7f92a0d06512` | **LOCKED-GRP-08** locked-template Opt2. Envelope `85E32853-…`. **Opt2 CHECKED + 0.5%**; **Firm EIN PASS** `728891372`; signing_complete. ADDR-36; dealer EIN `72-8891372` / acct `88001371`. Evidence `.../evidence/LOCKED-GRP-08/`. Do not reuse. |
| 554835 | Dynamic:Ascensus G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup | QA SWP 1209 G22 Locked RJ8 | Not final (advisor DocuSign) | 0 | 12/9 ~12:41 PM | 882650 | `7d30f516-15e6-4d03-8734-f6cdd2d0b547` | **LOCKED-RJ-08** locked-template Opt2. Envelope `4AB9283C-…`. **Opt2 CHECKED + 0.5%**; **Firm EIN PASS** `728891374`; signing_complete → You're All Set. ADDR-37; dealer EIN `72-8891374` / acct `88001373`. Evidence `.../evidence/LOCKED-RJ-08/`. Do not reuse. |
| 554836 | Dynamic:Ascensus G2.2 IK CoPilot Daily Advisor Sold Fee Based Startup | QA SWP 1209 G22 Locked IK9 | Not final (DocuSign prepare / workflow error) | 0 | 12/9 ~1:06 PM | 882650 | `ba1e1464-7ef7-489d-b1d8-b280e9da4b88` | **LOCKED-IK-09** redo of IK-08. Opt2 0.50% + Review Fee Collection PASS (EIN `728891376` / acct `88001375`). Hung ~98% Preparing documents → workflow error (`Requested workflow is not part of the application`); **0 Docs**. ADDR-38. Submission `6b1998250422a96352e748c6`. Evidence `.../evidence/LOCKED-IK-09/`. Do not reuse. |
| 554837 | Dynamic:Ascensus G2.2 (accidental) | — | Not final | 0 | 12/9 ~1:24 PM | 882650 | `5f37173c-adab-4044-85f5-89a7ecca1c65` | Accidental start during IK-09 recovery. Do not reuse. |
| (none yet) | Dynamic:Ascensus G2.2 IK (abandoned resume) | — | Not final | 0 | 12/9 ~1:25 PM | 882650 | `6fbe1d47-fa0b-4109-8e34-d06d5019b495` | Get started from IK-09 mail opened new landing instead of resume. Abandoned at advisor landing. Do not reuse. |

## 2026-12-08 (story 895287 / task 901682)

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 553430 | BAML Group Startup | (a11y header check only) | Not final | 0 | 12/8 ~2:58 PM | 895287 | `a97a8b2b-949c-4392-a2cc-d45e611be38c` | Stopped on Your Business after pre-onboarding. Validated AI85/AI87 progress bars in QA DOM. Submission `6b18612004a2a1493d33cb79`. Evidence `.../895287-high-severity-accessibility/evidence/`. Do not reuse. |
| (none yet) | BAML Group Startup (abandoned entry) | — | Not final | 0 | 12/8 ~3:10 PM | 895287 | `1fb0c8ff-4d8c-4c07-aba6-0ff2723644bf` | Accidental initialize while capturing entry screenshot. No plan id yet. Do not reuse. |

## 2026-12-04 overnight KB atlas

| Plan | Product | Business | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 550728 | Ascensus Balance Forward | QA KB Atlas Press | **Final / Complete** | 4 | 12/4 6:09 PM | KB atlas | `3502ba8b-2347-4ead-a77a-8bfe2930768e` | Full advisor→sponsor→DocuSign→Welcome atlas. Submission `6b13480d0422a96352e46889`. EIN `72-8891301`. Screenshots 01–15 in `knowledge/onboarding-kb/doe/group1/screenshots/`. |
| 550729 | BAML Individual(k) / BAMLDailyIKNoAdv | QA KB Merrill Press | Not final (3 docs after You're all set) | 3 | 12/4 6:32 PM | KB atlas | `3efff8bb-a141-421c-a5cc-3740c47adb05` | Full Merrill IK atlas through DocuSign → You're all set. Submission `6b134ae0edf0c0f7e50dec85`. EIN `72-8891302`. Screenshots 01–27 + `FIELDS-BAML-IK.md`. Do not reuse. |
| 550730 | Dynamic:Ascensus G2.2 Sales Portal IK Daily Fee Based | QA KB Sales Portal Press | Not final (DocuSign prep hung ~98%) | 0 | 12/4 6:41 PM | KB atlas | `229920da-7b0c-4f37-a572-e09f5a9ca817` | Full advisor+client spines through Almost done → document loader. Submission `6b134f7cedf0c0f7e50df519`. EIN `72-8891315`. Dealer CRD `6249274` ≠ advisor `7310482`. Screenshots 01–24 + `FIELDS-IK-DAILY-FEE.md`. Do not reuse. |
| 550734 | Ascensus Daily Fee Based (`AscensusDailyFBIk`) | QA KB Daily Fee Press | Final / Complete | 7 | 12/4 7:35 PM | KB atlas | `6557ac4f-c2da-42bf-844d-8150b4ebf17a` | **Full advisor→sponsor→DocuSign→Welcome** atlas. Submission `6b135c200422a96352e48532`. Envelope `587c2388-59f5-8fca-81c3-58f7a1c2043c`. EIN `72-8891316`. Fund VFIAX; fee 0.5%; ACH `011000138`/`333555222`. Dealer CRD `7310482` ≠ advisor `6249274`. RK fee = Invoice me. Screenshots 01–30 in `screenshots-ascensus-daily-fb/` + `FIELDS-ASCENSUS-DAILY-FB.md`. Do not reuse. |
| 550735 | Ascensus Daily Level Comp (`AscensusDailyLCIk`) | QA KB Level Comp Press | **Final / Complete** | 5 | 12/4 7:58 PM | KB atlas | `57dd691c-0734-4eba-8395-80b10f39b4c1` | **Full advisor→sponsor→DocuSign→Welcome** atlas. Submission `6b13616e04a2a1493d31c099`. Envelope `64fe279b-bc7e-8d86-80eb-c83e5cc40404`. Advisor Finish → You're all set (no fee/DocuSign). Fund **AAARX**. EIN `72-8891318`. ADDR-20. ACH `011000138`/`333555222` · Invoice me. Sponsor packet: 3101 + 10531 + RK AscensusDailyLCIK + ACH Contrib. Screenshots 01–19 + `FIELDS-ASCENSUS-DAILY-LC.md`. Do not reuse. |
| 550736 | Victory Individual(k) (`AmundiDailyIk`) | QA KB Iris Cove Press (display; ADDR-21 Victory Way) | **Not final** — advisor done; sponsor pending | 0 | 12/4 8:15 PM | KB atlas | `e4016ef0-473a-4401-a0a9-a13d745838d9` | Submission `6b1365a60c394d744321875e`. DB `OpportunityCreatedInSalesforce`. Fund **AOBLX**. Dealer `7310482` ≠ advisor `6249274`. EIN `72-8891320`. Screenshots 01–08 + `FIELDS-VICTORY.md` (2026-12-07). **Next:** sponsor mail → DocuSign → Welcome. Do not reuse if abandoned. |

## 2026-11-11 and 2026-11-12 (story 867081, task 889305)

These are recorded in full in `releases/2026/sprint-110/stories/867081-sponsor-complete-email/`.

| Plan | Product | Business | State | Notes |
| --- | --- | --- | --- | --- |
| 536668 | Ameriprise Balance Forward | QA Muffin Shop | Complete | Welcome matches template B |
| 536669 | J.P. Morgan Balance Forward | QA Harbor Books | Complete | Welcome matches template B |
| 536670 | Pershing Balance Forward | QA Lake Bakery | Complete | Welcome matches template B. DB `PlanId` column is blank, so use `ArkPlanId` |
| 536671 | Ascensus Balance Forward | QA Market Press | Complete | Welcome 7:14 PM, template B |
| 536869 | Ascensus Balance Forward retry | QA Pine Studio | Complete | Welcome 9:12 AM, template B |
| 536878 | Ascensus IK Direct, Group 2.2 | QA Oak Supply | Complete (blank state, 4 documents) | Welcome 11:25 AM, template A |

## 2026-11-18 and 2026-11-19 (Copilot sessions)

No record of what these runs were meant to test was saved. Only the four plans marked 875477 appear in `releases/2026/sprint-111/stories/875477-recordkeeping-effective-date/investigation.md`. The rest are reconstructed from the DB and Outlook. Purpose is blank where it is not known.

| Plan | Product | State | Docs | Updated (DB) | Story | Onboarding id | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 541160 | Dynamic:Ascensus (Group 2.2 Sales Portal) | (blank) | 0 | 11/18 6:58 AM | | `b02ded4b-9751-421b-8ac0-8dcad0b0934d` | Not final |
| 541162 | Pershing | SponsorDataSaved | 0 | 11/18 7:33 AM | | `8aa36176-256e-4862-9ca7-dd76ddc16d28` | Not final |
| 541163 | Pershing | Final | 4 | 11/18 8:25 AM | | `526904ae-58f3-48dc-ade8-b12f53b0b38a` | Complete |
| 541164 | Pershing | OpportunityCreatedInSalesforce | 0 | 11/18 8:48 AM | | `a507117a-967c-4192-add7-10ac0db7ec83` | Not final |
| 541165 | J.P. Morgan | PlanIdInArkCreated | 0 | 11/18 9:23 AM | | `aa77559b-f056-45fa-8213-f5f37a98b734` | Not final |
| 541166 | Ameriprise | PlanIdInArkCreated | 0 | 11/18 9:26 AM | | `bee330ee-f776-401e-b3a9-5724a4e125ee` | Not final |
| 541167 | Pershing | PlanIdInArkCreated | 0 | 11/18 9:27 AM | | `92216379-cb6c-4e4d-bcc4-a5ae7dee23c5` | Not final |
| 541168 | Ameriprise | OpportunityCreatedInSalesforce | 0 | 11/18 9:58 AM | 875477 | `54451489-9862-4c8e-929e-fc36bb393052` | **Not final.** The investigation counted it as reaching "You're all set!". It never reached Final. No later update in about a day |
| 541169 | J.P. Morgan | Final | 4 | 11/18 10:05 AM | 875477 | `cf6ba4d3-30be-47d4-8742-e20a85e19afd` | Complete |
| 541170 | Pershing | Final | 4 | 11/18 10:07 AM | 875477 | `58036759-0c31-4139-98e1-dc584aea1976` | Complete |
| 541171 | Ascensus Balance Forward | PlanIdInArkCreated | 0 | 11/18 10:09 AM | | `b57bde4d-2db4-4e33-a01e-765865e85054` | Not final. Same minute as 541172 |
| 541172 | Ascensus Balance Forward | Final | 4 | 11/18 10:09 AM | 875477 | `f68feffa-334f-46a7-bf72-c7181607deac` | Complete. The investigation's working control |
| 541173 | Ameriprise | OpportunityCreatedInSalesforce | 0 | 11/18 1:18 PM | | `0f00f256-3a33-4e42-9b1e-5fb6ddde3fe9` | Not final |
| 541174 | J.P. Morgan | OpportunityCreatedInSalesforce | 0 | 11/18 1:24 PM | | `81d34a46-9751-47d9-b5c3-f9f59d8c4358` | Not final |
| 541175 | J.P. Morgan | Final | 4 | 11/18 1:27 PM | | `37c21c20-c41c-46ca-a144-0ae485305a2e` | Complete |
| 541293 | J.P. Morgan | Final | 4 | 11/18 3:08 PM | | `a277fda1-e68b-477e-8edb-4f6567146091` | Complete |
| 541311 | Ameriprise | PlanIdInArkCreated | 0 | 11/18 3:45 PM | | `c945d8b4-505c-41fe-8a30-7396f0eaeffc` | Not final |
| 541352 | Pershing | OpportunityCreatedInSalesforce | 0 | 11/19 8:59 AM | | `9be13792-338f-4316-82a5-fd554661010c` | Not final |
| 541353 | J.P. Morgan | Final | 4 | 11/19 9:02 AM | | `43fd9546-2cb7-4896-8580-4d03e36d0234` | Complete |
| 541354 | Ameriprise | OpportunityCreatedInSalesforce | 0 | 11/19 9:38 AM | | `6cd4d6bb-3a4b-4a31-81f9-ab8c0387e657` | Not final |
| 541355 | Ameriprise | Final | 4 | 11/19 9:41 AM | | `89097987-f3fe-4159-91e6-075e88bbc9a1` | Complete |
| 541356 | State Farm Daily | Final | 5 | 11/19 9:41 AM | | `d0da1889-bbc5-4b78-949e-faf68c772ec4` | Complete. Five documents, not four |
| 541357 | Ameriprise | Final | 4 | 11/19 9:57 AM | | `b2c6f1f5-fc9b-4e24-8fa7-f128536704f9` | Complete. Welcome 10:02 AM, `QA Ameriprise LLC IK Plan: 541357`, `Dear Donald Duck`, template B, sentence says Ameriprise |
| 541358 | Ameriprise | Final | 4 | 11/19 10:05 AM | | `3703cc3d-8259-4103-8b77-d49f85e48e3c` | Complete. Mail not read |
| 541359 | Ameriprise | Final | 4 | 11/19 10:12 AM | | `02d009ff-e082-4fde-8cce-7a511f5c9b09` | Complete. Acme Corporation LLC, a transfer. Welcome, Confirmation, and `Ascensus Request for Prior Plan Information - 541359` all arrived 10:20 AM. Welcome is template B, sentence says Ameriprise |
| 542636 | Ascensus Balance Forward | Final | 4 | 11/20 3:35 PM | 879035 | `21448846-45a5-4739-9e7e-ba9ff6ce757d` | Complete. LogRocket retest G1-A Transfer, QA Aspen Forge. Advisor 3:34 to 3:36 PM, sponsor 3:41 to 3:47 PM EST |
| 542637 | Ascensus Balance Forward | Final | 4 | 11/20 4:48 PM | 879035 | `f604c629-12b3-4191-8ae7-aeca799399b8` | Complete. LogRocket retest G1-B Startup (existing plan No), QA Birch Harbor, client Casey Marlowe. Advisor 4:48 to 4:51 PM, sponsor 4:52 to 4:58 PM EST. Welcome and Confirmation emails 4:58 PM |
| 542638 | Ameriprise Balance Forward | Final | 4 | 11/20 5:02 PM | 879035 | `2c13f306-9c3a-4482-a52d-60cb04dedac4` | Complete. LogRocket retest G1-C Transfer (existing plan Yes, 01/01/2022, seq 001), QA Cedar Ridge, client Avery Lindqvist. Advisor 5:02 to 5:05 PM, sponsor 5:04 to 5:11 PM EST. Welcome email 5:10 PM |
| 542639 | Ameriprise Balance Forward | Final | 4 | 11/20 5:12 PM | 879035 | `20d2fab7-9647-4f47-b0e8-e1d93b2300e0` | Complete. LogRocket retest G1-D Startup (existing plan No, Partnership), QA Dune Harbor, client Rowan Pellegrini. Advisor 5:12 to 5:14 PM, sponsor 5:15 to 5:21 PM EST. Welcome email 5:21 PM |
| 542640 | J.P. Morgan Balance Forward | Final | 4 | 11/20 5:29 PM | 879035 | `0ce6e931-0972-4614-9d49-d66f1f634de1` | Complete. LogRocket retest G1-E Transfer (existing plan Yes, LLC), QA Elmwood Point, client Quinn Harrowgate. Advisor 5:26 to 5:31 PM, sponsor 5:32 to 5:38 PM EST. Advisor Confirmation email 5:38 PM with Client Number |
| 542641 | J.P. Morgan Balance Forward | Final | 4 | 11/20 5:41 PM | 879035 | `377b39de-8a46-4a24-a46e-d70a8a34a4d1` | LogRocket retest G1-F Startup (existing plan No, S Corporation), QA Fernbrook Landing, client Elliot Vandermeer. Advisor 5:40 to 5:43 PM, sponsor 5:44 to 5:48 PM EST |
| 542642 | Ascensus Daily Level Comp | Not final (OpportunityCreatedInSalesforce) | 0 | 11/20 5:50 PM | 879035 | `513eb92c-2ae6-4493-8cd9-c07967b356e0` | LogRocket retest G1-G Transfer (existing plan Yes, LLC), QA Gullwing Terrace, client Marcus Delacroix-Boyd. Stopped at the sponsor Funding page (needs routing and account number, no approved fixture). Advisor 5:50 to 5:56 PM, sponsor 5:58 to 6:03 PM EST |

Counts at 11:30 AM on 2026-11-19, for plans from 541160 through 541359: 12 Complete, 13 Not final.

## How to add a plan

1. Write the row when the plan id first appears (the confirmation screen, the Welcome mail, or `Get-QaPlanStates.ps1`).
2. Fill product, story, and onboarding id. Do not write an SSN, a token, an OTP, or a password.
3. At the end of the session, refresh the state column and mark each unfinished plan as Not final.


| 542643 | BAMLDailyIKNoAdv | Not final | 0 | 3b7225a0-5976-41e9-88f3-f96e3ca97602 | 2026-11-20 | Abandoned at phone OTP (test phone). Retest G2-A |
| 542644 | BAMLDailyIKNoAdv | Not final | 0 | f84cebef-48d4-45cf-a84a-9794f2c45d70 | 2026-11-20 | Funding + resume DocuSign prepare hung. Do not continue. Retest G2-A QA Heronsgate Studio |
| 542645 | AmundiDailyIk | Final | 5 | dbc86985-8676-4b5b-a83f-4fc056c00ba3 | 2026-11-20 | Complete end to end. Retest G1-H QA Iris Cove Partners (Victory). Funding used QA test bank fixture. 5 docs |
| 542646 | BAMLDailyIKNoAdv | (blank) / 3 docs | 3 | f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4 | 2026-11-20 | G2-A restart. You're all set + DocuSign done ~8:15 PM. Not Final yet at 8:21 PM. QA Heronsgate Studio 2 |
| 549350 | Ascensus Balance Forward | CreateOpportunityInSalesforceSubmitted | 0 | 12/01 9:43 AM | 879035 | `e042aa9a-bc1b-4164-add9-c5b33923eeb1` | LogRocket retest 2026-12-01 G1 Transfer. QA SWP 1201 Ascensus BF Transfer. Advisor Finish ~9:43 AM EST |
| 550158 | Dynamic:Ascensus (Group 2.2 IK CoPilot Daily Advisor Sold Fee Based Startup) | Complete (blank state, 8 docs) | 8 | 12/3 1:30 PM (Cliff/SQL Complete) | 882650 | `da1ba645-709e-4704-95a3-a5366cfd852a` | Complete end-to-end (`IK-01`). Client `QA SWP 1203 G22 FeeForm IK`, CRD `6249274` / Dealer `7310482`. Welcome (`1:16 PM`, Template A), Completed Docs email (`1:18 PM`, 7 PDFs), & Cliff `EDMS_QA` (Doc `36570232` `ADVISOR FEE OPTIONS` + 7 others, 8 in SQL). PDF matches `Rev. 9/2026`; Option 2 checkbox unchecked defect logged. |
| 550163 | Dynamic:Ascensus (Group 2.2 Group Essentials Daily Advisor Sold Fee Based Startup) | Complete (blank state, 15 docs) | 15 | 12/3 3:33 PM | 882650 | `4b27dc89-2f0e-4331-9f03-2b15e45c95b0` | Complete end-to-end (`GRP-01`). Client `QA SWP 1203 G22 FeeForm Group`, CRD `6249274` / Dealer `7310482`. Welcome (`3:33 PM`), Completed Docs email (`3:32 PM`), Cliff `EDMS_QA` Doc `36575099` (`ADVISOR FEE OPTIONS`, 3 pp). Template matches `Rev. 9/2026`; CRITICAL DEFECT: ALL data-merge iTag fields and checkboxes (Plan Name/ID, Option 2, Sec A, Sec B 3(38), Sec C Display, names) are blank across Advisor DocuSign, Sponsor DocuSign, and Cliff archive. |
| 550164 | Dynamic:Ascensus (Group 2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based Startup) | Complete (blank state, 7 docs; CommandId 6 Final 5:53 PM) | 7 | 12/3 5:46 PM | 882650 | `146e8ab2-0092-4856-bc87-ec643542a86c` | Complete end-to-end (`RJ-01`). Client `QA SWP 1203 G22 FeeForm RJ`, `ADDR-13`. Envelope `66FC2741-70C0-859D-8019-3ECDFAC7032C`. Sponsor signed 5:53 PM (`signing_complete`). Completed Docs email 5:53 PM (`Advisor Fee Option Form.pdf`), Welcome 5:54 PM. Cliff `EDMS_QA` `4/4 COMPLETE`, Doc `36578083` (`ADVISOR FEE OPTIONS`, 2 pp). Template is `h.PAI Raymond James iTags (Rev. 9/2026)`. DEFECT: Plan Name, Plan ID, Option 1, Option 2 `0.5%`, and Section A are blank on sponsor DocuSign, completed email, and Cliff. Section B 3(38) checkbox is checked. Both signatures stamped `12/3/2026`. |
| 550172 | Dynamic:Ascensus (Group 2.2 IK Daily Advisor Sold Fee Based Startup) | Complete (blank state, 8 docs) | 8 | 12/3 6:21 PM | 882650 | `85e96009-0fff-4809-9046-3e1ee2f9dc79` | IK-02, retest 2 of story 882650 with every fee-form value populated (0.5%, Dealer, Dealer EIN, account no., address line 2, RIA payment contact not same as dealer). Client `QA SWP 1203 G22 FeeForm IK2`. Advisor from CRD 6249274 = A. Reiley Crosby. ADDR-14. Result: Option 2 checkbox still UNCHECKED although 0.5% and Section A merged. Evidence `evidence\IK-02\`. |
| 550174 | Dynamic:Ascensus (Group 2.2 Essentials Group Daily Advisor Sold Fee Based Newport Startup) | Complete (blank state, 7 docs) | 7 | 12/3 6:44 PM | 882650 | `5e8a7214-caf5-43dd-888e-46c02fa40e3b` | GRP-02, retest 2 of story 882650 with every fee-form value populated (0.5% asset-based, dealer, dealer EIN, account no., address line 2, RIA payment contact, advisor phone entered as (714) 307-4266). Client `QA SWP 1203 G22 FeeForm Group2`. ADDR-15. Result: every iTag field and checkbox blank again (Plan Name, Plan ID, Option 2 and its %, Section A). Evidence `evidence\GRP-02\`. Two extra start mails (6:26 and 6:27 PM) came from repeated Generate clicks; the 6:26 PM onboarding was never opened and will stay Not final. |
| 550175 | Dynamic:Ascensus (Group 2.2 Raymond James 3(38) Daily Advisor Sold Fee Based Startup) | Complete (blank state, 7 docs) | 7 | 12/3 7:05 PM | 882650 | `77d4b943-331e-4fb5-8306-1566db8532f3` | RJ-02, retest 2 of story 882650 with every fee-form value populated (0.5% asset-based, QA Locust Dealer, dealer CRD 7310482, RIA payment contact with EIN and account no., advisor CRD 6249274 kept at CRD defaults incl. phone). Client `QA SWP 1203 G22 FeeForm RJ2`. ADDR-16. Envelope 91B72411-F9C6-855A-81EF-6278BEC603B5. Result: Plan Name, Plan ID, Option 1, Option 2 and its %, and all Section A blank again; 3(38) checked. Evidence `evidence\RJ-02\`. Completed mail 7:10 PM, Welcome 7:11 PM. |







| 563327 | BAMLDailyGroup Startup | QA SWP 1211 DualDoc Simple | Not final | 0 | 12/11 ~1:30 PM | 901461 | `2845154e-7d81-40e8-95aa-3061bf2c5e98` | Dec 11 SIMPLE IRA replace-with-SH regression. Submission `6b1c40ac0422a96352e8f205`. EIN `72-8891409`. ADDR `145 Dual Doc Way`. priorSimple replace with SH. Do not reuse. |
