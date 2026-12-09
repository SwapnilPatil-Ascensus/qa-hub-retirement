# IST LogRocket masking — status (2026-11-22 evening + Review UI re-verify)

## How links were made

`ISTAppAutomation\\scripts\\New-ScenarioLinks.ps1 -Keys … -ShowLinks`  
Stored only in `%TEMP%\\ist-scenario-links.json`.

## Walked (Review reached, no Submit)

| Key | Proposal | Monkey | Download a copy | Status |
| --- | --- | --- | --- | --- |
| C23 | 261122174357 | Back | Review only (PDF not re-pulled this pass) | Done |
| M7 | 261122174401 | Edit PickOne set | Review only | Done |
| M8 | 261122174407 | Back | Review only | Done |
| H189 | 261122174410 | Back | Review only | Done |
| M6 | 261122180802 | Back | Review only | Done |
| S1 | 261122180806 | Back | Review only | Done |
| M4 | 261122180755 | Back | Review only | Done |
| M1 | 261122180743 | Back | **PDF saved** | Done + **expanded UI** |
| M2 | 261122180748 | Back + Transfer None / Liquidate | **PDF saved** | Done + **expanded UI** |
| M3 | 261122180752 | Back + Transfer | **PDF saved** | Done |
| S4 | 261122180809 | Back + Transfer | **PDF saved** | Done |
| B1 | 261122180813 | Back + Transfer (1M boundary) | **PDF saved** | Done + **expanded UI** |

## Review UI re-verify (night)

Collapsed Review shots were insufficient. Expanded all accordions on **B1**, **M2**, **M1**.  
See `REVIEW-UI-EXPANDED.md`. Result: **UI Pass** (funds / No / Liquidate labels only). Network Fail unchanged.

## Blocked

| Key | Proposal | Issue |
| --- | --- | --- |
| M5 | 261122180759 | **Data mismatch** modal — unable to proceed |

## Download a copy (Review)

| Key | Evidence |
| --- | --- |
| M1 | `downloads/M1-Investment-summary.pdf`, `screenshots/M1-Download-a-copy-clicked.png` |
| M2 | `downloads/M2-Investment-summary.pdf`, `screenshots/M2-Download-a-copy-clicked.png` |
| M3 | `downloads/M3-Investment-summary.pdf`, `screenshots/M3-Review-stop-before-Submit.png` |
| S4 | `downloads/S4-Investment-summary.pdf`, `screenshots/S4-Review-stop-before-Submit.png` |
| B1 | `downloads/B1-Investment-summary.pdf`, `screenshots/B1-Review-stop-before-Submit.png` |

## LogRocket

| Item | Detail |
| --- | --- |
| Session A (restart ~5:24 PM) | `6-01a2055c-0454-7801-9af1-716b77058a5a` — C23/M7/M8/H189 |
| Session B (expand ~6:08 PM) | `6-01a20584-fd84-7391-9a1b-10ebe22fa90e` — list **QA 893804 B1 261122180813 (+17 more)**; covers M1–M6, S1, M2–M3, S4, B1 |
| Network | **Fail** — advisor name / email / businessName in `nonPersistedData` / `investmentData` |
| Review UI expanded | **Pass** — B1/M2/M1 |
| Docs | `README.md`, `COVERAGE.md`, `REVIEW-UI-EXPANDED.md`, `LOGROCKET-NOTES.md`, `TFS-COMMENT-DRAFT.md` |
| **Deliverables** | `deliverables/IST-LogRocket-2026-11-22.docx` · `IST-STEPS-what-we-did.docx` · HTML/PDF · `comment-889913-ist-PASTE.md` |
| **Meeting** | `../../meeting-2026-11-23/03-IST-findings-for-meeting.docx` |

## Pending

Swapnil pastes the TFS comment. M5 remains blocked (Data mismatch — not a masking defect).
