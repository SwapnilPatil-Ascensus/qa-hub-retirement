# IST LogRocket — coverage detail (2026-11-22)

Links created with `New-ScenarioLinks.ps1` (TEMP only). Walks stop before Submit.

## Shape coverage vs library

| Shape bucket | Keys walked | Notes |
| --- | --- | --- |
| Custom fund + Custom models question | C23, M1 | Models answered **No**. M1 + **Download a copy** PDF |
| Fixed fund + PickOne models | M7 | Monkey: Edit → Global Market → Global Tilt |
| PickOne fund + Fixed models | M8 | Cetera Passive |
| PickOne fund + PickOne models (ML) | M4 | ML-103 lineup; Back from Review |
| Fixed fund + Fixed models | M6 | Creative Planning CC 41 |
| Hybrid QDIA | H189 | Trigger 40 + Yes auto-change |
| Hide-models / skip models (893804) | S1 | CC 160 Startup; models step skipped in nav |
| Transfer Custom | M2 | Non-liquid **None of these** → Liquidate → Review + **Download** |
| ML Transfer models shown | M3, S4 | Models question shown (No) → Transfer → Review + **Download** |
| Assets boundary 1M | B1 | Transfer path → Review + **Download** |
| Mesirow Fixed/Custom | M5 | **Blocked** — Data mismatch modal on open |

## Walked this session (expand pass — evening)

| Key | Proposal | Monkey | Download | Screenshot / PDF |
| --- | --- | --- | --- | --- |
| M6 | 261122180802 | Back from Review | — | `M6-Review-stop-before-Submit.png` |
| S1 | 261122180806 | Custom 3 funds → Review + Back | — | `S1-Review-stop-before-Submit.png` |
| M4 | 261122180755 | PickOne ML lineup → Review + Back | — | `M4-Review-stop-before-Submit.png` |
| M1 | 261122180743 | Blank lineup 3 funds → models No → Review + Back | **Yes** | `M1-Review-…`, `downloads/M1-Investment-summary.pdf` |
| M2 | 261122180748 | Transfer None + Liquidate → Review + Back | **Yes** | `M2-Review-…`, `downloads/M2-Investment-summary.pdf` |
| M3 | 261122180752 | ML Transfer → Review + Back | **Yes** | `M3-Review-…`, `downloads/M3-Investment-summary.pdf` |
| S4 | 261122180809 | ML Transfer models shown → Review + Back | **Yes** | `S4-Review-…`, `downloads/S4-Investment-summary.pdf` |
| B1 | 261122180813 | 1M boundary Transfer → Review + Back | **Yes** | `B1-Review-…`, `downloads/B1-Investment-summary.pdf` |

## Review UI expanded re-verify (night)

| Key | Expanded sections | UI finding |
| --- | --- | --- |
| B1 | Fund / Models / Plan Default / Designated / Transfer | Tickers + **No** + funds + None/Liquidate — **no advisor PII** |
| M2 | Same (Transfer focus shot) | Same pattern |
| M1 | Same (Custom models focus) | Same pattern |

Detail + file list: `REVIEW-UI-EXPANDED.md`. Network Fail still primary.

## Earlier restart (same day)

| Key | Proposal | Monkey |
| --- | --- | --- |
| C23 | 261122174357 | Back |
| M7 | 261122174401 | Edit model set |
| M8 | 261122174407 | Back |
| H189 | 261122174410 | Back |

## Download a copy — what was verified

On Review, **Download a copy** produces an Investment summary PDF (`%PDF-`). Exercised end-to-end on **M1, M2, M3, S4, B1** this evening (screenshots + files under `downloads/`). Earlier Review walks (C23/M4/M6/M7/M8/S1/H189) reached Review with Back; PDF re-pull not repeated for those keys in this pass.

## Remaining / blocked

| Key | Status |
| --- | --- |
| M5 | Blocked — Data mismatch |
| All other planned keys | Walked |

Recreate if TEMP cleared:  
`.\scripts\\New-ScenarioLinks.ps1 -Keys M1,M2,M3,S4,B1 -ShowLinks`
