# 905777 — Glidepath / QDIA age band update (research)

**To:** Aashay Bhargava · **From:** Swapnil Patil · **Date:** 2026-12-18  
**Type:** Research (app not in QA yet) · TFS read-only  
**Story:** [905777](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/905777)  
**Analysis task:** [909063](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909063)  
**Future QA task:** [909067](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909067)  
**Parent epic:** [809070](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/809070) Group 2.2

---

## 1. What changed (business)

QDIA (Qualified Default Investment Alternative) **birth-year age bands** and the **“as of”** date move **one year** so sponsors and participants see the updated glidepath defaults.

| Item | New (per AC) |
| --- | --- |
| Sub-header | **as of 1/1/2027** |
| Income | 1900 – 2022 |
| Conservative | 2023 – 2031 |
| Moderate | 2032 – 2041 |
| Growth | 2042 – 2051 |
| Aggressive | 2052 – (no upper) |

**Baseline in QA KB (pre-change):** Group 2.2 atlas captured sub-header **as of 1/1/2026** and the prior band table on the fund-lineup QDIA confirmation screen (`knowledge/onboarding-kb/doe/group2.2/`).

**Submission / data blob:** Age bands and `portfoliosmodelid_code` in onboarding data must match UI and generated notices (per 909063).

---

## 2. Product scope (from PBI acceptance criteria)

### Individual(k) — **on-screen QDIA table only** (no QDIA Notice PDF per AC)

| # | Product | Lineup variants to cover |
| --- | --- | --- |
| 1 | Ascensus Essentials **Fee Based** | a. Hybrid · b. Passive |
| 2 | Ascensus Essentials **Level Commission** | a. 25 bps · b. 50 bps |
| 3 | **American Funds** | a. 0 bps · b. 25 bps |

### Group — **on-screen QDIA table + QDIA Notice PDF**

| # | Product | Lineup variants |
| --- | --- | --- |
| 1 | Ascensus Essentials Fee Based | Hybrid · Passive |
| 2 | Ascensus Essentials Level Commission | 25 bps · 50 bps |

**Not in Group AC list:** American Funds Group path, Raymond James, One Digital, ShareBuilder — but **909063 lists PDFs** for RJ, One Digital, and ShareBuilder sleeves. Treat PDFs as in-scope for PAS/template work; **confirm which Sales Portal products** attach each PDF at QA time.

---

## 3. Affected screens (Unqork — Group 2.2)

Story AC: *“The screen can be found in both the **advisor** and **sponsor** workflow.”*

| # | Workflow | Screen / step | What to verify |
| --- | --- | --- | --- |
| A1 | Advisor | **Fund List** (Hybrid / Passive / 25BPS / 50BPS / American Funds tabs per product) | Correct tab loads for create criteria |
| A2 | Advisor | **Fund lineup confirmation** after selection (e.g. “You’ve selected the Hybrid 3(38) fund lineup”) | Sub-header **as of 1/1/2027** + five band rows match AC |
| A3 | Advisor | **Review advisor information** (and any fund summary on review) | QDIA table still correct if shown |
| S1 | Sponsor | **Fund lineup / QDIA** if sponsor path exposes the same module (confirm on promote — advisor may pre-set lineup) | Same text and bands as advisor |
| S2 | Sponsor | **Review client / Review** prior to Almost done | Any embedded QDIA summary |
| — | Either | **Almost done → Preparing the documents** | Not a band screen; verify **QDIA Notice PDF** (Group only) appears in Completed Docs / DocuSign packet |
| — | Either | **DocuSign** (Group) | Open packet; find QDIA Notice; table + sub-header match |
| — | Either | **Completed Docs email** | Attachment name and PDF content for Group plans |

**Reference screenshots (current 1/1/2026 baseline):**  
`evidence/reference-screens/06-fund-lineup.png`, `07-fund-lineup-qdia.png` (copied from onboarding KB Dec 2026 atlas).

**Out of scope for this PBI (unless product says otherwise):**

- Group 1 partner landings (different fund/QDIA UX).
- Group 2 BAML / ShareBuilder **simulator** purchase path (ShareBuilder **QDIA PDFs** are listed in 909063 — flag for G2 or legacy ShareBuilder kit).
- **IST** Partner Dashboard Plan Default screen (Investment Summary PDF) — separate product; not named in 905777. Revisit only if G2.2 starts routing through IST for these Essentials products.

---

## 4. PDF templates (task 909063)

Dev analysis lists **10** template files (PAS / Cliff generation). Normalize for QA library:

| # | Template file (909063) | Likely product / notes |
| --- | --- | --- |
| 1 | `CoPilot25bpsQDIA.pdf` | Essentials Level Commission 25 bps |
| 2 | `CoPilot50bpsQDIA.pdf` | Essentials Level Commission 50 bps |
| 3 | `CoPilotHybridFeeQDIA.pdf` | Essentials Fee Based Hybrid |
| 4 | `CoPilotPassiveFeeQDIA.pdf` | Essentials Fee Based Passive |
| 5 | `CoPilotRaymondJamesQDIA.pdf` | Raymond James sold paths |
| 6 | `CopilotOneDigitalQDIA.pdf` | One Digital (casing differs in TFS) |
| 7 | `SharebuilderBalancedQDIA.pdf` | ShareBuilder sleeve |
| 8 | `SharebuilderConservativeQDIA.pdf` | ShareBuilder sleeve |
| 9 | `SharebuilderGrowthQDIA.pdf` | ShareBuilder sleeve |
| 10 | `SharebuilderModerateQDIA.pdf` | ShareBuilder sleeve |

**Group-only rule (905777 AC):** QDIA **Notice** PDF applies to **Group**, **not** i(k). For i(k) QA: UI + data blob only; do **not** fail i(k) on missing notice in DocuSign.

**Suggested `pdf-library/` layout when QA starts:** one folder per template above with BEFORE (1/1/2026) / AFTER (1/1/2027) captures from Cliff, email, and DocuSign — same pattern as story 882650.

---

## 5. Data / API touchpoints

| Field / artifact | Where |
| --- | --- |
| `portfoliosmodelid_code` | Called out in 909063 — validate in Unqork submission / onboarding payload matches selected lineup |
| QDIA band arrays | Must align with on-screen table after save |
| `dbo.Document` | Row for QDIA Notice (Group) — label per PAS mapping |
| Cliff `DOCUMENT_MANAGEMENT` | PEK / PLAN EST KIT — index QDIA notice with adoption, fee, RK docs |
| Completed Docs email | Group packet includes notice PDF |

---

## 6. Gaps and questions for Aashay / Ian

| # | Gap | Recommendation |
| --- | --- | --- |
| G1 | **American Funds** in i(k) AC but **no** AF-named PDF in 909063 | Expected if notice N/A for i(k); confirm AF uses shared CoPilot hybrid/passive templates only |
| G2 | **Income** band on UI vs ShareBuilder PDF set (Balanced/Conservative/Moderate/Growth — no “Income” PDF name) | Map Income row to correct fund sleeve in PAS; verify PDF table includes Income row |
| G3 | **Raymond James + One Digital** PDFs vs slim Group AC (Essentials only) | Add QA smoke for RJ / One Digital Group or IK if those templates ship in same release |
| G4 | **ShareBuilder** four PDFs | Confirm whether G2 ShareBuilder onboarding still generates these notices or only CoPilot Essentials |
| G5 | **Sponsor** screen parity | Document exact sponsor module ID/path when dev promotes — advisor-only testing misses AC |
| G6 | **IST CC 189 Hybrid QDIA** | Related Review header stories (890148) — not same as DOE band table; avoid conflating in test report |
| G7 | **Effective date 1/1/2027** vs plan effective / recordkeeping dates | Unrelated to 901461 dual-doc; no coupling unless same sprint regression suite |

---

## 7. Suggested QA matrix (for 909067)

Minimum paths:

1. **IK · Fee Based · Hybrid** — advisor QDIA screen + submission blob (no notice PDF).
2. **IK · Fee Based · Passive** — same.
3. **IK · Level · 25 bps** — same.
4. **IK · American Funds · 0 bps** — same.
5. **Group · Fee Based · Hybrid** — advisor + sponsor QDIA screen + notice in email/Cliff.
6. **Group · Level · 50 bps** — same.

Optional breadth: RJ, One Digital, ShareBuilder PDF spot-check per 909063 list.

---

## 8. Local artifacts

| File | Purpose |
| --- | --- |
| `905777-QDIA-Age-Band-Research-Report.html` / `.docx` | Interactive report for Aashay |
| `analysis.md` | Screen ↔ PDF traceability |
| `test-cases.md` | Draft cases for 909067 |
| `source/905777`, `source/909063` | TFS read-only exports |

No TFS mutations from this workspace.