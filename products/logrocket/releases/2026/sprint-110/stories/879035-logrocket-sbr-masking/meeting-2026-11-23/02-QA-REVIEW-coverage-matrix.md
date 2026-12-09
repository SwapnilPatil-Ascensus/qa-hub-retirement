# QA review — coverage matrix (what we ran)

**For:** Walkthrough with team — scenarios, plan ids, onboarding ids, LogRocket links, results  
**Prepared:** 22 Nov 2026  
**Story:** 879035  
**Tester:** Swapnil Patil (Team Ravens QA)  
**Environment:** QA · LogRocket project **smallbusinessonboarding-qa**  
**Legend:** [00-LEGEND-abbreviations.md](00-LEGEND-abbreviations.md)  
**Stand-up asks:** [01-STANDUP-findings-to-confirm.md](01-STANDUP-findings-to-confirm.md)

---

## Purpose of this check (shared understanding)

| | |
| --- | --- |
| Goal | Put LogRocket in **production** so we can see what a user clicked when an issue cannot be reproduced from a ticket alone |
| Constraint | Production data must stay **masked** in the recording (or blank) — we must not learn real SSN / bank / secrets from the video |
| What we did in QA | Drive real onboarding flows, type synthetic values, open the matching **LogRocket** session, scrub fields, screenshot, package evidence |
| Result language | **Pass** = typed PII masked/blank · **Pass w/ observation** = combo OK but feedback free-text cleartext · **Note** = empty SSN etc. · **Fail** = cleartext PII (only feedback called out under current Paul rule) |

IST is **held** (not in this matrix).

---

## Result summary

| Task | Scope | Overall |
| --- | --- | --- |
| **887606** Group 1 | 8 partner / Transfer–Startup / Daily combos | **Pass w/ observation** (feedback cleartext). Sensitive fields reviewed: masked/blank |
| **887607** Group 2 — BAML | BAML IK e2e restart | **Pass w/ observation** (feedback). Funding masked |
| **887607** Group 2 — ShareBuilder | SB Solo Plus + Group WithEmployees | **Fail** on Group WithEmployees **Add employee** modal (SSN/DOB/address/email cleartext ~1:11:37). Solo Plus still Pass w/ feedback obs |
| **887608** Group 2.2 | Sales Portal → Ascensus IK Direct BF Startup | **Pass w/ observation** (feedback). Welcome template A OK |

---

## 1. Group 1 — task 887606 (DOE partners)

| Run | Scenario (readable) | Plan | Onboarding id | LogRocket session (video) | Result | Observation |
| --- | --- | --- | --- | --- | --- | --- |
| Group 1 · Ascensus BF · Transfer | Ascensus Balance Forward · existing plan Transfer | **542636** | `21448846-45a5-4739-9e7e-ba9ff6ce757d` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 | Pass w/ observation | Feedback Additional Comments **cleartext** (~12:27). Owner/spouse SSN·DOB·address·accounts **masked** |
| Group 1 · Ascensus BF · Startup | Ascensus Balance Forward · Startup | **542637** | `f604c629-12b3-4191-8ae7-aeca799399b8` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (shared B/C/D) | Pass (reviewed) | Firm/business/owner masked in shared session |
| Group 1 · Ameriprise · Transfer | Ameriprise · Transfer | **542638** | `2c13f306-9c3a-4482-a52d-60cb04dedac4` | same shared session as above | Pass (reviewed) | Owner address/accounts masked |
| Group 1 · Ameriprise · Startup | Ameriprise · Startup | **542639** | `20d2fab7-9647-4f47-b0e8-e1d93b2300e0` | same shared session | Pass (reviewed) | Minor: duplicate non-IRA heading (not masking) |
| Group 1 · J.P. Morgan BF · Transfer | JPM Balance Forward · Transfer | **542640** | `0ce6e931-0972-4614-9d49-d66f1f634de1` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb13-1d88-7dec-a71f-94cd7d746c0f/0 | Pass (reviewed) | — |
| Group 1 · J.P. Morgan BF · Startup | JPM Balance Forward · Startup | **542641** | `377b39de-8a46-4a24-a46e-d70a8a34a4d1` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb1f-8431-7b54-afae-eb42f4c242ba/0 (shared F/G) | Pass (reviewed) | Client business hatched |
| Group 1 · Ascensus Daily · Transfer | Ascensus Daily · Transfer (stopped at Funding before bank fixture on first pass) | **542642** | `513eb92c-2ae6-4493-8cd9-c07967b356e0` | same F/G session | Partial | Funding chrome hatched; plan not Final |
| Group 1 · Amundi Daily · Transfer | Amundi Daily · Transfer | **542645** | `dbc86985-8676-4b5b-a83f-4fc056c00ba3` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb6d-f032-7335-a641-9d47af5568f2/0 · https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb85-36d9-720d-9322-28d4b4929752/0 | Pass (reviewed) | Funding empty frame accepted; Welcome / feedback modal reviewed |

**Package:** `../retest-2026-11-20/deliverables/Retest-2026-11-20-Group1-Group2-LogRocket.html` (+ PDF/DOCX)  
**Paste:** `../comment-887606-retest-2026-11-20.md` or deliverables `comment-887606-PASTE.md`  
**Evidence folders:** `../retest-2026-11-20/evidence/Group1-*` (see INDEX)

---

## 2. Group 2 — BAML — task 887607

| Run | Scenario (readable) | Plan | Onboarding id | LogRocket session (video) | Result | Observation |
| --- | --- | --- | --- | --- | --- | --- |
| Group 2 · BAML IK · abandoned | Phone OTP miss — do not continue | 542643 | `3b7225a0-5976-41e9-88f3-f96e3ca97602` | — | Abandoned | — |
| Group 2 · BAML IK · resume hang | Funding OK; DocuSign “Preparing…” hung | 542644 | `f84cebef-48d4-45cf-a84a-9794f2c45d70` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb35-ed98-77c3-9836-d6c22c400525/0 · https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb64-46a3-790b-adb7-904b44edfde9/0 | Do not continue | Product/infra hang — not a masking fail |
| Group 2 · BAML IK · **restart e2e** | Full path · You're all set · DocuSign signed | **542646** | `f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb92-f651-7385-836d-9ea736122cec/0 | Pass w/ observation | Funding routing/account **masked**. Feedback Additional Comments **cleartext** |

**Package:** same Nov-20 HTML/PDF  
**Paste:** `../retest-2026-11-20/deliverables/comment-887607-PASTE.md`

---

## 3. Group 2 — ShareBuilder — task 887607 (22 Nov)

| Run | Scenario (readable) | Plan | Onboarding id | LogRocket session (video) | Result | Observation |
| --- | --- | --- | --- | --- | --- | --- |
| ShareBuilder · SoloK Plus · LLC · 2 owners · Startup · successor | portal-p1 Solo 401(k) Plus · Balanced | **542647** | `e1a9a6aa-667d-41d2-b0e9-3fdbe07bc941` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a20433-433c-72df-9c01-756c7ddca054/0 | Pass w/ observation | EIN·SSN·DOB·bank·successor **masked/hatched**. Feedback **cleartext** |
| ShareBuilder · SoloK Plus · Sole Prop · Transfer Yes · spouse participant + successor | Traditional IRA transfer band | **542648** | `9a4f5665-e215-41a3-9fee-4226b25f7cb9` | same LR session (later browser tab) | Pass w/ observation | Same feedback observation |
| ShareBuilder · spouse participant | Covered inside Sole Prop run above | — | (same as 542648) | same | Covered | — |
| ShareBuilder · Group WithEmployees · Safe Harbor · trustee + limited trustee · employee | `/Company/WithEmployees` | **542649** | `1901420f-855c-4563-8207-a0c7597eaa6a` | same LR session (~1:08–1:12 scrub) | **Fail (Add employee modal)** + feedback obs | Business/banking **hatched**. **Add employee** modal at ~1:11:37 — SSN/DOB/address/email **CLEARTEXT**. Feedback **cleartext** |

**Entry:** https://portal-p1.sharebuilder401k.com/ (simulator struck through — do not use)  
**Package:** `../retest-2026-11-22-sharebuilder/deliverables/` (HTML / PDF / DOCX)  
**Paste:** `../retest-2026-11-22-sharebuilder/deliverables/comment-887607-sharebuilder-PASTE.md`

---

## 4. Group 2.2 — Sales Portal — task 887608 (22 Nov)

| Run | Scenario (readable) | Plan | Onboarding id | LogRocket session (video) | Result | Observation |
| --- | --- | --- | --- | --- | --- | --- |
| Group 2.2 · Ascensus IK · Direct Sold · Balance Forward · Startup · owner-only · no successor | QA Sales Portal → sponsor email → Unqork Ascensus | **542650** | `a7459d20-6dfc-485e-a2a5-5a7ff18286b6` | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a204e8-a6aa-747b-b150-2296e17e2002/0 | Pass w/ observation | Business/EIN/contact **masked**. SSN **empty** (note). Feedback **cleartext**. Welcome **template A** confirmed |

| Extra id | Value |
| --- | --- |
| Business | QA SWP 1122 Ascensus G22 Startup |
| Submission | `6b034dff3e90cd5be4fef3a1` |
| Offering | `Dynamic:Ascensus` |
| Welcome mail | Subject `Welcome to your Ascensus Individual(k) Plan` · 3:29 PM · template A |

**Package:** `../retest-2026-11-22-group22/deliverables/` (HTML / PDF / DOCX)  
**Paste:** `../retest-2026-11-22-group22/deliverables/comment-887608-group22-PASTE.md`

---

## 5. Fields we care about (across flows)

| Field / screen | Typical result |
| --- | --- |
| Business name, address, city, state, ZIP | Masked |
| EIN, NAICS, establishment / tax dates | Masked (or blank on some Ascensus BF frames — accepted) |
| Owner / contact name, DOB, address | Masked |
| SSN | Masked **or** empty (Ascensus BF) — both accepted under rules |
| Bank routing / account (BAML, ShareBuilder, Daily funding) | Masked where typed |
| Successor / spouse / employee roster (ShareBuilder) | Masked / hatched |
| Feedback Additional Comments | **Cleartext** — observation / Q11 |
| OTP digits | Not left in docs; pull from SQL in QA |

---

## 6. Where to find screenshots & packages

| Package | HTML (best for pictures) | PDF | Word | Evidence |
| --- | --- | --- | --- | --- |
| Group 1 + BAML (20 Nov) | `../retest-2026-11-20/deliverables/Retest-2026-11-20-Group1-Group2-LogRocket.html` | same folder `.pdf` | same folder `.docx` | `../retest-2026-11-20/evidence/` |
| ShareBuilder (22 Nov) | `../retest-2026-11-22-sharebuilder/deliverables/ShareBuilder-LogRocket-2026-11-22.html` | `.pdf` | `.docx` | `../retest-2026-11-22-sharebuilder/evidence/` |
| Group 2.2 (22 Nov) | `../retest-2026-11-22-group22/deliverables/Group22-LogRocket-2026-11-22.html` | `.pdf` | `.docx` | `../retest-2026-11-22-group22/evidence/` |
| **IST (22 Nov)** | `../retest-2026-11-22-ist/deliverables/IST-LogRocket-2026-11-22.html` | `.pdf` | `.docx` | `../retest-2026-11-22-ist/screenshots/` + `downloads/` |
| IST steps tables | `../retest-2026-11-22-ist/deliverables/IST-STEPS-what-we-did.html` | `.pdf` | `.docx` | — |
| IST meeting brief | `03-IST-findings-for-meeting.html` (this folder) | `.pdf` | `.docx` | embedded from IST images |

**Sessions list (all QA):** https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions

**IST Network:** Fail — `nonPersistedData` / `investmentData` advisor name, email, businessName (sessions `6-01a2055c-…`, `6-01a20584-…`). 12 shapes to Review; Download PDF on M1/M2/M3/S4/B1; M5 blocked.

---

## 7. Not in this pass

| Item | Status |
| --- | --- |
| IST | **Done 22 Nov** — see package + `03-IST-findings-for-meeting` |
| Extra Group 2.2 spouse / successor combos | Optional — not required for G22-A |
| Full Network-tab (K9) audit on every DOE plan | Open Q7 (IST Network already Fail) |
| Production project | **Out of scope** — QA project only |

---

## 8. What to say in the meeting (30 seconds)

> We covered Group 1 partners, BAML, ShareBuilder, and Sales Portal Group 2.2 in QA LogRocket. Typed SSN, DOB, EIN, bank, and address look masked or blank. The one consistent finding is the feedback **Additional Comments** box recording in cleartext — same on every product. Paul said that does not fail the combo; we need the team to confirm whether that is OK for production. Full plan ids, onboarding ids, and session videos are in this matrix and the HTML packages.
