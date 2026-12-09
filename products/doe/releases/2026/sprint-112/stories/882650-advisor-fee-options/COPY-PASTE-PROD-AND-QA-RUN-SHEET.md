# Story 882650 — Copy-Paste Test Data & Manual Execution Sheet (QA & Production)

Follows `Docs/PROD-TEST-DATA-STANDARD.md` and `Docs/DOE-LINKS-DEV-QA-PRO.md`.  
Covers all **3 forms** in Story `882650` (`IK-01`, `GRP-01`, `RJ-01`) — verified from `source/882650/story.md` that **no other documents changed** in this story.

> **Before running in PRODUCTION (`PRO`), verify 4 critical guardrails:**
> 1. **Wait for QA Fix & PRO Deployment**: As of `2026-12-03`, `IK-01` failed `TC-882650-005` (**Option 2 checkbox unchecked** across DocuSign/Email/Cliff) and TFS Task `900869` (*Add task to pro deployment*) is `To Do`. Run PRO only after Aashay confirms the fix and PRO deployment.
> 2. **CRD Lookup Overwrites Email (Do NOT Email a Real Advisor in PRO!)**: Whenever CRD lookup fills firm details, it overwrites the email box with the firm's email on file. **ALWAYS retype `swapnil.patil@ascensus.com` before clicking Continue / Generate.**
> 3. **Banking / Funding in PRO**: Group 2.2 Fee-Based Sponsor onboarding includes a Banking step. **NEVER** enter a real personal checking account in PRO. Confirm the approved test/bypass banking details with Erik Youdal or Aashay before submitting Sponsor banking in PRO.
> 4. **PRO Cleanup Required**: Write down every created 6-digit PRO Plan ID (`3xxxxx`), Offering, and `IK` or `Group`, and email **Rebecca Wichner** (`Rebecca.Wichner@retsupport.com`, see `releases/2026/sprint-111/prod-checkout-trakit-29415/08-cleanup-email.md`) after checkout so Operations inactivates the test plans.

---

## 1. Entry URLs & Sales Portal Picks (All 3 Forms)

| Environment | Sales Portal URL (Group 2.2) | Who Opens It |
| --- | --- | --- |
| **QA** | `https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` | Swapnil / Agent |
| **PRODUCTION (PRO)** | `https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` | **Swapnil ONLY** (Agent never opens PRO) |

### Sales Portal Dropdown Selections per Form

| Form Case | Plan Type | Partner | Valuation | Channel / Distribution | Compensation | Fiduciary Provider | Plan Status | Expected Revised `Rev. 9/2026` PDF |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **Plan 1 (`IK-01`)** | `Individual(k) Plan` | `Ascensus` | `Daily` | `Advisor Sold` | `Fee Based` | *(N/A)* | `Startup` | `Individual(k) Advisor Fee Options and Elections CP iTags (Rev. 9/2026)` (2 pgs) |
| **Plan 2 (`GRP-01`)** | `Group Plan` | `Ascensus` | `Daily` | `Advisor Sold` | `Fee Based` | **Ascensus / Non-RJ** (not Raymond James) | `Startup` | `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)` (3 pgs, NO AFCA Opt 3/4 or Sec C/D) |
| **Plan 3 (`RJ-01`)** | `Group Plan` | `Ascensus` | `Daily` | `Advisor Sold` | `Fee Based` | **Raymond James** | `Startup` | `UFE Advisor Fee Options and Elections h.PAI Raymond James iTags (Rev. 9/2026)` (2 pgs, Sec B `3(38)` pre-checked `☒`) |

Referral source (when asked on Sales Portal): `Google / web search`.  
Click **Generate welcome email** **once** (wait ~60s and check Inbox before ever re-clicking).

---

## 2. Universal Swapnil Fields (Copy-Paste Everywhere)

| Field | Copy-Paste Value | Notes |
| --- | --- | --- |
| First Name | `Swapnil` | Advisor, Dealer Contact, Sponsor, Owner |
| Last Name | `Patil` | |
| Email (every role) | `swapnil.patil@ascensus.com` | **Always retype after CRD lookup!** |
| Phone (masked `(XXX) XXX-XXXX`) | `(714) 307-4266` | |
| Phone (digits only) | `7143074266` | |
| Advisor / Dealer Street | `1 Test Drive` | |
| Advisor / Dealer City / State / Zip | `Harrisburg`, `Pennsylvania` (`PA`), `17110` | Type state name and click from dropdown |
| Establishment Date | `01/01/2018` | `MM/DD/YYYY` |
| Tax Year End | `12/31` | Pick December 31 from list |
| Owner Birth Date | `01/01/1980` | |
| Business Type | `LLC` | |
| Prior Non-IRA Plan / Taxes / Other Participants | `No` / `Yes` / `No` | Standard Startup defaults |
| Option 2 Asset-Based Fee Rate | `0.50` | Formats as `0.5 %` on PDF |
| Option 1 Flat Dollar Fee (if testing Opt 1) | `500` | Formats as `$ 500` on PDF |

---

## 3. CRD Numbers — Rules & Fallback If CRD Fails in PRO

Group 2.2 enforces two rules seen in QA (`IK-01` Plan `550158`):
1. **Advisor CRD lookup overwrites the Advisor Email field** -> immediately retype `swapnil.patil@ascensus.com`.
2. **Dealer CRD cannot equal Advisor CRD** (`"Dealer CRD cannot be equal to Advisor CRD."`).

| Step | What to Try First | If Rejected / Lookup Fails / Collides |
| --- | --- | --- |
| **1. Advisor CRD (PRO default)** | Try standing test CRD **`009211`** (per `PROD-TEST-DATA-STANDARD.md`). If leading zeros strip, try **`9211`**. | If PRO rejects `009211`/`9211` or shows no match, try QA-verified CRD **`6249274`** (resolves `GREENSPRING ADVISORS, LLC` — **immediately retype `swapnil.patil@ascensus.com` after lookup!**). |
| **2. Dealer CRD (must be DIFFERENT from Advisor CRD)** | Try QA-verified distinct Dealer CRD **`7310482`** (or `009211` if Advisor used `6249274`). | Enter synthetic Dealer Firm Name `QA SWP <MMDD> Dealer`, address `1 Test Drive, Harrisburg, PA 17110`, phone `(714) 307-4266`, and distinct Dealer EIN (`72-999<MMDD>`). **If CRD lookup hard-blocks continuing without a second registered PRO CRD**, stop (max 2 tries) and ask **Aashay Bhargava / Erik Youdal** for a second approved PRO test CRD. |
| **3. Manual Advisor Firm Name (if CRD is optional / manual)** | `QA SWP <MMDD> Ascensus Advisors` (or `QA SWP <MMDD> RJ Advisors` for RJ) | Address: `1 Test Drive, Harrisburg, PA 17110`. |

---

## 4. Unique-Number Generator Formula (Per Plan & Retest)

Replace `<MMDD>` with the 4-digit run date (examples below use **`1204`** for **Dec 4**; change `1204` -> e.g. `1205` if you run Dec 5).  
Replace `<P>` with the plan slot (`1`, `2`, `3`, and `4..9` for retests). **Never reuse an EIN, Business Name, or Street across plans.**

| Plan Slot | Business Name | Sponsor Street, City, State, Zip | Unique Sponsor EIN | Synthetic SSN (**PRO** = `999`, **QA** = `900`) | Unique Account # | NAICS | Unique Dealer EIN (distinct from Sponsor!) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **Plan 1 (`IK-01`)** | `QA SWP 1204 Ascensus G22 IK` | `1 Fake Drive`, `Raleigh`, `North Carolina` (`NC`), `27601` | `27-9991204` | PRO: `999-01-1204`<br>*(QA: type area `900` on screen)* | `99912041` (Dealer Acct `88001204`) | `541511` | `72-9991204` |
| **Plan 2 (`GRP-01`)** | `QA SWP 1204 Ascensus G22 Group` | `2 Fake Drive`, `Portland`, `Oregon` (`OR`), `97201` | `36-9991204` | PRO: `999-02-1204`<br>*(QA: type area `900` on screen)* | `99912042` (Dealer Acct `88011204`) | `541810` | `74-9991204` |
| **Plan 3 (`RJ-01`)** | `QA SWP 1204 RJ G22 Group` | `3 Fake Drive`, `Charlotte`, `North Carolina` (`NC`), `28202` | `45-9991204` | PRO: `999-03-1204`<br>*(QA: type area `900` on screen)* | `99912043` (Dealer Acct `88021204`) | `512110` | `76-9991204` |

### Spare / Retest Pool (Use immediately if `"Is this the right EIN?"` pops up or you retest!)

> **EIN Collision Rule**: If `"Is this the right EIN?"` ever appears, **NEVER** submit the call/email follow-up — click **Go Back** and pick the next spare EIN below!

- **Spare Sponsor EINs**: `38-9991204`, `62-9991204`, `71-9991204`, `58-9991204`, `84-9991204`, `92-9991204`
- **Spare Dealer EINs**: `73-9991204`, `75-9991204`, `77-9991204`
- **Spare PRO Synthetic SSNs**: `999-04-1204`, `999-05-1204`, `999-06-1204`, `999-07-1204` *(note: area `999` is never issued; in QA use area `900` on screen only)*
- **Spare Streets (never P.O. Box)**:
  - `4 Fake Drive, Madison, Wisconsin (WI), 53703`
  - `5 Fake Drive, Boise, Idaho (ID), 83702`
  - `6 Fake Drive, Columbus, Ohio (OH), 43215`
  - `7 Fake Drive, Tampa, Florida (FL), 33602`
- **Spare Business Names**: `QA SWP 1204 Spare One`, `QA SWP 1204 Spare Two`, `QA SWP 1204 Retest IK`
- **Spare Account Numbers**: `99912044`, `99912045`, `99912046`

---

## 5. What to Verify on Each Form (3-Channel Checklist: DocuSign, Completed Email, & Cliff)

1. **All 3 Forms (`IK-01`, `GRP-01`, `RJ-01`)**:
   - DocuSign packet -> Completed Email PDF (`Advisor Fee Option Form.pdf`) -> Cliff (`EDMS_QA` in QA) all show `Rev. 9/2026` & `Copyright ©2026 Ascensus, LLC.`
   - Option 2 calculation reads `"average daily balance of the Plan"` (NOT `"total market value... last business day"`).
   - `(pro rata based on/upon account balance)` and `"payment is issued"` (NOT `"a check is issued"`).
   - Section A `Payment Information` has NO `*` markers and NO `"*Check this box if the Advisor information..."`.
   - **Defect Re-check (`TC-882650-005` / `006`)**: Verify the **selected Option 1 or Option 2 checkbox IS checked (`☑`)**, rate/dollar amount is populated, and `Advisor's Firm Phone Number` is accurate.
   - **Signing (`Section C`)**: Both `ADVISOR SIGN HERE` & `EMPLOYER SIGN HERE` tags work; completed PDF drops `"In Process"` watermark and stamps both `Swapnil Patil` signatures + date.
2. **Form-Specific Checks (`GRP-01` & `RJ-01`)**:
   - **`GRP-01` (Ascensus Group)**: Exactly **3 pages** (NOT 4). **Options 3 & 4 (AFCA) and Sections C & D (AFCA shortfall/forfeiture) are completely gone**. Section A (`Payment Info`) sits on Page 1. Page 2 has `B. 3(38) Investment Manager` and `C. Display of Advisor Fees Agreement`. Footer: `UFE Advisor Fee Options and Elections iTags (Rev. 9/2026)`.
   - **`RJ-01` (Raymond James Group)**: Exactly **2 pages**. No `Automated Advisor Fee Processing` opt-out box, no `Display of Advisor Fees`, **Section B `3(38) Investment Manager` checkbox is pre-checked `☒`**, and Page 2 employer line reads `Employer Name`. Footer: `UFE Advisor Fee Options and Elections h.PAI Raymond James iTags (Rev. 9/2026)`.

---

## 6. PRO Post-Run Recording & Operations Cleanup

Record each finished plan below (IDs only — never paste OTPs, passwords, or DocuSign URLs with tokens):

| Form | PRO Plan ID (`3xxxxx`) | Offering | IK or Group | Start Time | Finish Time |
| --- | --- | --- | --- | --- | --- |
| `IK-01` | | `Dynamic:Ascensus` | `IK` | | |
| `GRP-01` | | *(Group offering shown in Welcome mail)* | `Group` | | |
| `RJ-01` | | *(RJ Group offering shown in Welcome mail)* | `Group` | | |

After all plans are signed, email Operations (**To:** `Rebecca.Wichner@retsupport.com`, Pankaj Dubey, Sherry Neal, Kathleen Jackson; **Cc:** Megan Lair, Jodi Morrison, Nic Kopetsky, Russ Holm, Aashay Bhargava) using the `08-cleanup-email.md` template so all `QA SWP <MMDD>` plans are inactivated in PRO.
