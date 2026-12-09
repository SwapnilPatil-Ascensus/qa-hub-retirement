# Paste into TFS task 889913 — IST LogRocket (Swapnil pastes; agent does not post)

IST LogRocket masking (QA `smallbusinessonboarding-qa`).

**How links were created:** `ISTAppAutomation` → `New-ScenarioLinks.ps1` from saved payloads. Tokens only in `%TEMP%\ist-scenario-links.json`.

**Criteria:** Distinct shapes (Custom / Fixed / PickOne fund / PickOne models / Hybrid QDIA / Transfer / hide-models / 1M boundary). Forward to Review, then Back (Edit+change on M7). No Submit.

**Walked to Review (12):** C23, M1, M2, M3, M4, M6, M7, M8, S1, S4, B1, H189.  
**Download a copy (Review PDF):** M1, M2, M3, S4, B1.  
**Review UI re-verify:** Expanded all Review accordions on B1, M2, M1 in product — funds/tickers/Yes-No/transfer labels only. **LogRocket Review replay (B1 + M1 samples): field values Masked** (labels OK; no advisor PII on Review UI).  
**Blocked:** M5 Data mismatch on open.

**LogRocket Network: Fail** — workflow POST `nonPersistedData` / `investmentData` shows advisor first/last name, advisor email, and business name in cleartext (same Unqork Network ask as DOE). Sessions: `6-01a2055c-…` (restart) and `6-01a20584-…` (evening expand, B1 +17). Do not paste the email here.

**Deliverables:** `logPocket_Automation/releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/retest-2026-11-22-ist/deliverables/`  
(`IST-LogRocket-2026-11-22.docx` · `IST-STEPS-what-we-did.docx` · HTML/PDF companions). Meeting: `meeting-2026-11-23/03-IST-findings-for-meeting.docx`.
