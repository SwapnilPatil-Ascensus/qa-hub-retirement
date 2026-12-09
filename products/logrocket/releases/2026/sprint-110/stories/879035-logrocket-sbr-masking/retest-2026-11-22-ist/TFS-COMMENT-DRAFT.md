# Draft TFS comment — task 889913 (IST LogRocket) — do not post from agent

Prefer paste file: `deliverables/comment-889913-ist-PASTE.md` (same text below).

---

IST LogRocket masking (QA `smallbusinessonboarding-qa`).

**How links were created:** `ISTAppAutomation` → `New-ScenarioLinks.ps1` from saved payloads. Tokens only in `%TEMP%\ist-scenario-links.json`.

**Criteria:** Distinct shapes (Custom / Fixed / PickOne fund / PickOne models / Hybrid QDIA / Transfer / hide-models / 1M boundary). Forward to Review, then Back (Edit+change on M7). No Submit.

**Walked to Review (12):** C23, M1, M2, M3, M4, M6, M7, M8, S1, S4, B1, H189.  
**Download a copy (Review PDF):** M1, M2, M3, S4, B1.  
**Review UI re-verify:** Expanded all Review accordions on B1, M2, M1 — UI shows funds/tickers/Yes-No/transfer labels only (no advisor PII in Review UI).  
**Blocked:** M5 Data mismatch on open.

**LogRocket Network: Fail** — workflow POST `nonPersistedData` / `investmentData` shows advisor first/last name, advisor email, and business name in cleartext (same Unqork Network ask as DOE). Sessions: `6-01a2055c-…` (restart) and `6-01a20584-…` (evening expand, B1 +17). Do not paste the email here.

**Deliverables:** `retest-2026-11-22-ist/deliverables/` (`IST-LogRocket-2026-11-22.docx` · `IST-STEPS-what-we-did.docx` · HTML/PDF). Meeting: `meeting-2026-11-23/03-IST-findings-for-meeting.docx`.
