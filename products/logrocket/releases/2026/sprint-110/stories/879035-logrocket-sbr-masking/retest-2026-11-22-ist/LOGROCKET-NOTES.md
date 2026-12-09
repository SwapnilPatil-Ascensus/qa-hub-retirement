# IST LogRocket notes — 2026-11-22 (restart + evening expand)

## Sessions

| Field | Session A (restart) | Session B (evening expand) |
| --- | --- | --- |
| Project | `smallbusinessonboarding-qa` | same |
| Session id | `6-01a2055c-0454-7801-9af1-716b77058a5a` | `6-01a20584-fd84-7391-9a1b-10ebe22fa90e` |
| List title | QA 890148 Hybrid QDIA CC189 261122174410 (+13 more) | **QA 893804 B1 261122180813 (+17 more)** |
| Started | ~5:24 PM EST | ~6:08 PM EST |
| Duration | ~32 min | ~56 min |
| Covers | C23, M7, M8, H189 | M1–M6, S1, M2, M3, S4, B1 (and M5 open attempt) |

## UI (replay)

- CSS assets warning on these sessions (styles may not render fully).
- Session / identify names show **business name cleartext** (expected for list matching; still note for product if identify should mask).
- Review **Download a copy** exercised in product UI; PDF saved locally under `downloads/` (M1/M2/M3/S4/B1). Network filter for `pdf` returned 0 rows in Session B (download may be blob / non-URL-named).
- **Review accordion re-verify (product UI, night):** Expanded Fund Lineup / Model Portfolios / Plan Default / Designated / Transfer on **B1, M2, M1**. Read-only values = tickers/fund names, models **No**, Transfer **None of these** / **Liquidate & re-enroll**. No advisor name/email in those fields. See `REVIEW-UI-EXPANDED.md`.
- **Review in LogRocket (sample check):** Session B B1 Review + night session `6-01a205d4-…` M1 Review — **field values Masked** in replay (gray/blank). Labels / Complete / Edit visible. Evidence: `LR-SessionB-B1-Review-UI.png`, `LR-night-M1-Review-UI.png`.

## Network (Fail — same bar as DOE)

Expanded `POST …/workflow/ist/step/landingpage/…/next` → Request Body → `nonPersistedData` / `investmentData`:

| Field (key) | Verdict |
| --- | --- |
| `advisorFirstName` | **Cleartext Fail** |
| `advisorLastName` | **Cleartext Fail** |
| `advisorEmailAddress` | **Cleartext Fail** (do not paste value) |
| `businessName` | **Cleartext Fail** |
| investment / submission ids | OK to keep |

**Reconfirmed on Session B** — M2 landingpage POST  
`…/landingpage/submission/6b037efafad1b764c05f9d62/next` (200). Keys present in Request Body; email shape cleartext.

Screenshots:

- `screenshots/LR-IST-Network-nonPersistedData-CLEARTEXT.png` (Session A)
- `screenshots/LR-IST-evening-Network-landingpage-M2.png` (Session B — request open; crop before sharing outside QA)

Same Unqork Network model as DOE: UI may Lorem / hide; Network still carries PII in workflow bodies.

## Walks covered

See `COVERAGE.md` / `STATUS.md`. No Submit on any.
