# Agent History, Discoveries & Domain Lessons Log

> Complete consolidated history preserved from the standalone **DOE** (`doe-qa-automation`), **IST** (`ISTAppAutomation`), **LogRocket** (`logPocket_Automation`), and **Retirement KB** repositories before workspace consolidation into `C:\Development\workspace\qa-hub` (Dec 4, 2026).

---

## 1. Chronological Milestone & Discovery Timeline

### Phase 1 — Initial Exploration & Access Onboarding (Nov 5–10, 2026)
- **LogRocket Kickoff (Nov 5):** Established `smallbusinessonboarding-qa` masking definitions (`Masked ███` = Pass, `Blank typed field` = Observation for dev, `Cleartext PII/token` = Fail).
- **KT Recordings Captured (Nov 9):**
  - **Russ Holm (IST KT):** Walked end-to-end **Test BOSS -> Newport Partner Dashboard -> Digital IST Plans -> Command Center -> Copy Link -> IST Wizard**. Taught QA rules: never open two IST sessions in the same browser profile (cache collision), never edit the shared network Command Center Excel file, stop before clicking **Submit** on Review, max ~10 saved favorites per CC code.
  - **Aashay & Emma (DOE + LogRocket KT):** Confirmed both DEV and QA Unqork funnels report into `smallbusinessonboarding-qa`, CRD lookup overwrites & locks advisor fields, EINs must be unique in QA, Advisor completion sends two emails (confirmation + sponsor invite with `onboardingId`).
- **Access & Guardrails Established:**
  - Windows Auth verified for SQL QA (`RDRE1-QDBBEC02,5100`, `Msvc_Onboarding`), TFS read-only (`tfs.ascensus.com:8080/tfs/PSG/Portfolio`), and IST QA API (`internal-api-qa.ascensus.com`).
  - Hard rule locked across all repos: **QA only (agents never open PRO)**, **read-only TFS (draft HTML comments only)**, **zero secrets/tokens/OTPs/999-SSNs saved to files**.

### Phase 2 — DOE Deep Runs & Story Work (Nov 11–20, 2026)
- **Story `867081` (Task `889305`) — Sponsor Complete Welcome Email:**
  - Verified live QA plans (`536668` Ameriprise, `536669` JPM, `536670` Pershing, `536671` Ascensus BF, `536869`, `536878`) and captured `.eml` proofs.
  - **Erik Youdal confirmation (Nov 12):** Group 1 uses **Template B** (`Dear {name}`, fax `218-855-6010`, names investment partner, no Next Steps), while Group 2.2 Sales Portal uses **Template A** (`Welcome to your Ascensus Individual(k) Plan`, Fort Washington Next Steps addresses, no fax).
  - Discovered Angular form quirks: native JS `.value` fails to bind (`browser_type` required), phone masks format on blur, DocuSign demo often requires clicking every "Required - Sign Here" tab before Finish -> Ready to Finish? -> Finish (`event=signing_complete`).
- **Story `875477` (Task `890361`) — Blank `recordkeepingEffectiveDate` (Group 1 Balance Forward IK):**
  - Investigated plans `541168–541172` and `541356–541358`. Task `890361` populated dates in QA (`541168` paused at `OpportunityCreatedInSalesforce`).
- **TrakIT `29415` Production Release Checkout (Nov 20):**
  - Built dedicated `DOE Production Checkout Agent` split: Anita Moturi / Swapnil run PRO manually using `PROD-TEST-DATA-STANDARD` (`QA SWP <MMDD>`, CRD `009211`, `999` SSNs); agent watches Outlook Web only, compares Template B/A, extracts client number for Milind (ARK `recordkeepingEffectiveDate`), and prepares Rebecca Wichner's Operations cleanup email.
  - Built `Open-QaApp.ps1`, `Get-QaPlanStates.ps1`, `Get-QaSql.ps1`, `Get-QaOtp.ps1`, and `PLAN-LEDGER.md`.

### Phase 3 — IST Command Center, Review Combos & Story Suite (Nov 11–23, 2026)
- **IST Studio (`.NET 8`, Port `5088`):** Built local QA-locked investment/link generator enforcing `internal-api-qa.ascensus.com`.
- **Command Center & Pairwise Matrix:** Exported all **314 rows** (`command-center.json`) and condensed them into **65 distinct Review Shapes (`R01..R65`)** with one-click `Make QA link` and payload verification (`Test-ComboMatches.ps1`).
- **IST Stories Verified / Built:**
  - `888043` (Task `890089`): Saved Favorite pagination (`QA110-A12` displays `1–10` on page 1, `11–12` `LINIX`/`LIRIX` on page 2) — **PASS (Archived)**.
  - `888041`: Deleted fund inside saved Target-Date series behaves cleanly on first open, fails on second open — **Scaffolded / Repro Pending**.
  - `889111`: Fund lineup upload cancel cleanup — **Archived Sprint 110**.
  - `889482` (Task `892383`): Edit button from Review across CCs `196, 307, 107, 38, 241` — **OBS (6 PASS, 1 Blocked, reduced scope)**.
  - `890148` (Task `892392`): Hybrid QDIA headers legible at wide viewport, Ticker column absent — **OBS**.
  - `891374` (Task `893196`): Review table column headers CSS — discovered Model Portfolios AG Grid headers hidden in QA (`display:none` & clipped tickers on CC 23 Custom) — **OBS**.
  - `893804` (Task `894170`): Hide Models Edit when `skipModelsCustomML=yes` — **PASS on Nov 20 retest**.
  - `893180`: Revalidated Emma's module promotion scan across DEV/QA/PRO — **PASS (7 candidate modules)**.
- **Local Figma Copy:** Saved `IST-FROM-SPARK` `.fig` and exported PNG reference frames; confirmed read-only design review workflow.

### Phase 4 — LogRocket PII Masking Audit (Nov 6 – Dec 3, 2026)
- **Story `879035` (Tasks `887606`, `887607`, `887608`, `889913`):**
  - Built Python/Playwright audit package (`src/logpocket/`) and ran multi-round visual masking audits across Group 1 (`887606` PASS), Group 2 BAML Individual(k) & Group Add-Employee (`887607` PASS Dec 3), Group 2.2 Sales Portal (`887608` PASS), and IST 7-shape Review masking (`889913` Round 4 PASS Dec 3).
  - Documented AADSTS `53003` Conditional Access rule (must use managed Edge browser, never bypass device policy).

### Phase 5 — Report Standard, Word Headers & Unified QA Hub (Dec 3–4, 2026)
- **Story `882650` (Task `900867`) — Group 2.2 Advisor Fee Options Forms (Rev. 9/2026):**
  - Audited **Individual(k)**, **Essentials Group**, and **Raymond James** across Unqork capture, DocuSign PDF, Email PDF, and Cliff EDMS PDF vs PROD reference (masked in light blue).
  - Verdict: **Template Revision PASS on all 3**, **Field Merge FAIL on all 3** (Option 2 unchecked on IK; blank Plan Name/ID/Options/Section A on Group & RJ). Also discovered live CRD lookup overwrote Advisor Phone/Email fields.
- **Unified Reporting Engine (`QaReport.ps1` + `REPORT-STANDARD.md`):**
  - Single PowerShell model renders both tabbed interactive HTML and Word `.docx` (`0.5 in` margins, embedded screenshots, caption under every image, running header on Pages 2+, and dynamic `Page X of Y` footer on every page).
- **Full Consolidation Into `qa-hub` (Dec 4, 2026):**
  - Combined DOE, IST, LogRocket, and Retirement KB into `C:\Development\workspace\qa-hub` (leaving `qa-automation-kb` untouched), added `stories-home.html` with `Current` / `Archived` tabs, offline Mermaid diagrams, Warm Cream dyslexia theme + Edge Read Aloud support, port series `5090..5095`, `qahub://` launcher, `qahub.localhost` local domain setup, and `AI-REBUILD-BLUEPRINT.md`.
