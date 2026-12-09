# 879035 / 889913 — IST LogRocket masking package

**Product:** IST (Investment Selection Tool) QA  
**LogRocket project:** `smallbusinessonboarding-qa` only  
**Package date:** 2026-11-22 (restart + expanded library coverage)  
**Do not update TFS from the agent.** Draft comments only — Swapnil pastes.

---

## 1. How we create the links

IST sessions are **not** created in this repo. They are created in **ISTAppAutomation** from saved payloads, then reviewed here for LogRocket masking.

### Tool

```powershell
cd C:\Development\workspace\ISTAppAutomation
.\scripts\New-ScenarioLinks.ps1 -List
.\scripts\New-ScenarioLinks.ps1 -Keys C23,M7,M8,H189,M1,M2,M4,M6,S1 -ShowLinks
.\scripts\New-ScenarioLinks.ps1 -Show   # reprint last run
```

| Rule | Detail |
| --- | --- |
| Host | QA only — `internal-api-qa.ascensus.com` |
| What the script does | Loads `Docs\\scenarios\\payloads\\<key>.json`, assigns a new 12-digit `salesProposalId`, POSTs investment, GETs portal link |
| Where links live | **`%TEMP%\\ist-scenario-links.json` only** — never commit tokens / portal URLs |
| Advisor on payload | Swapnil Patil (email on payload — do not paste into story docs) |
| Stop | **Do not Submit** unless Swapnil says finish that investment |

Catalog of keys and shapes: `ISTAppAutomation\\Docs\\SCENARIO-LIBRARY.md`.  
Review shape matrix (65 shapes): `ISTAppAutomation\\Docs\\scenarios\\combos\\REVIEW-COMBOS.md` (P1 = has models step).

---

## 2. Criteria — what we pick and why

| Priority | Criteria | Why for LogRocket |
| --- | --- | --- |
| **P1** | Distinct **experience shape** (Custom / Fixed / PickOne fund / PickOne models / Hybrid QDIA / Transfer / hide-models rules) | Different Unqork steps → different Network POSTs and UI surfaces |
| **P1** | At least one walk with **Back** or **Edit** then change earlier answer | Monkey / regression path (known PickOne model-set bug on CC 42) |
| **P2** | Install type Startup vs Transfer; assets boundary (B1) | Transfer Plan Details + hide-models Edit rules (893804) |
| **Out of scope this pass** | DocuSign; Submit; every one of 65 REVIEW-COMBOS rows | Masking bar is the same Unqork Network model; sample shapes prove the ask |

**Mask bar (same as DOE):** advisor name, email, business name, and any K1/K2 PII must not appear cleartext in UI **or** Network request bodies. OK to keep: investment id, proposal id, CC code, tickers as operational labels (confirm with team).

---

## 3. What we tested (monkey / Back / path types)

| Test type | What we did |
| --- | --- |
| **Happy path to Review** | Landing → lineup → models (or skip) → plan default → FFR → (favorite) → Review; **no Submit** |
| **Back from Review** | Review → Back → Save and continue → Review again |
| **Edit / change earlier answer** | M7: Edit Model Portfolios → change PickOne set Global Market → Global Tilt → back to Review |
| **Custom fund build** | C23 / S1: blank list + Browse funds (VFIAX / VTSAX / VBTLX) |
| **PickOne fund set** | M8 Cetera Passive; M4 ML Core TargetDate lineup |
| **PickOne models** | M7 Global Market then Global Tilt |
| **Fixed models / Fixed lineup** | M6 Creative Planning Fixed path |
| **Hybrid QDIA** | H189 trigger age + Yes auto-change default |
| **Hide-models / skip path** | S1 (CC 160 Startup) — models step skipped in nav |
| **Transfer** | M2 / M3 / S4 / B1 — Non-liquid None + Liquidate → Review |
| **Download a copy** | M1, M2, M3, S4, B1 — Review PDF saved under `downloads/` |
| **Blocked / mismatch** | M5 opened with **Data mismatch** modal — recorded, not forced |

---

## 4. Coverage matrix (library keys)

| Key | Shape (intent) | Proposal (restart / expand) | Walk | Monkey | Download | LogRocket |
| --- | --- | --- | --- | --- | --- | --- |
| C23 | Custom / Custom / Custom (R07) | 261122174357 | **Done** Review | Back | — | Session A |
| M7 | Fixed fund · PickOne models (R11) | 261122174401 | **Done** Review | Edit + change model set | — | Session A |
| M8 | PickOne fund · Fixed models (R27) | 261122174407 | **Done** Review | Back | — | Session A |
| H189 | Fixed · Hybrid QDIA (R50) | 261122174410 | **Done** Review | Back | — | Session A |
| M6 | Fixed fund · Fixed models | 261122180802 | **Done** Review | Back | — | Session B |
| S1 | ML 3(21) Startup — hide models Edit | 261122180806 | **Done** Review | Back | — | Session B |
| M4 | ML PickOne fund · PickOne models | 261122180755 | **Done** Review | Back | — | Session B |
| M1 | Custom models (7-col) | 261122180743 | **Done** Review | Back | **PDF** | Session B |
| M2 | Custom Transfer | 261122180748 | **Done** Review | Back | **PDF** | Session B |
| M3 | ML Transfer models shown | 261122180752 | **Done** Review | Back | **PDF** | Session B |
| M5 | Mesirow Fixed/Custom | 261122180759 | **Blocked** Data mismatch | — | — | Session B (open only) |
| S4 | ML Transfer — models Edit shown | 261122180809 | **Done** Review | Back | **PDF** | Session B |
| B1 | ML Transfer assets = 1,000,000 boundary | 261122180813 | **Done** Review | Back | **PDF** | Session B |

Details: `COVERAGE.md`, `STATUS.md`, `LOGROCKET-NOTES.md`.

---

## 5. LogRocket verdict

| Area | Result |
| --- | --- |
| Session A | `6-01a2055c-0454-7801-9af1-716b77058a5a` (Hybrid QDIA +13) |
| Session B | `6-01a20584-fd84-7391-9a1b-10ebe22fa90e` (B1 +17; ~56 min) |
| **Network** | **Fail** — workflow POST Request Body `nonPersistedData` / `investmentData`: `advisorFirstName`, `advisorLastName`, `advisorEmailAddress`, `businessName` cleartext (reconfirmed Session B) |
| UI identify / list | Business name cleartext in identify events (expected for matching; still note) |
| Download a copy | Product PDF captured for M1/M2/M3/S4/B1 |
| Evidence | `screenshots/LR-IST-Network-*-CLEARTEXT.png`, `LR-IST-evening-Network-landingpage-M2.png`, `downloads/*-Investment-summary.pdf` |

Same Network ask as DOE Group 1 / 2 / 2.2 (`blobData` / submission bodies).

---

## 6. Files in this folder

| File | Purpose |
| --- | --- |
| `README.md` | This file — how links are made, criteria, what tested |
| `COVERAGE.md` | Full matrix + walk notes per key |
| `STATUS.md` | Live status |
| `LOGROCKET-NOTES.md` | Session id + Network expand notes |
| `TFS-COMMENT-DRAFT.md` | Paste-ready comment for 889913 |
| **`deliverables/`** | **HTML / Word / PDF** detailed report + steps tables + `comment-889913-ist-PASTE.md` (same pattern as Group 1/2/2.2) |
| Meeting brief | `../../meeting-2026-11-23/03-IST-findings-for-meeting.docx` |
| `WALK-C23.md` | Detailed C23 Custom path |
| `screenshots/` | Walk + LR Network evidence |

---

## 7. Hard rules

- QA LogRocket project only.
- Never paste portal tokens, OTP, cleartext SSN, account, or email into story docs.
- Never Submit unless asked.
- Agent does not update TFS.
