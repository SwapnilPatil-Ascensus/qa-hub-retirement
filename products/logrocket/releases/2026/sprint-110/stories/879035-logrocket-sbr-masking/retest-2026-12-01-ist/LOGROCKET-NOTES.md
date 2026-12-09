# IST LogRocket notes — 2026-12-01

## Sessions

| Field | Morning walks | Expand / Download / Submit |
| --- | --- | --- |
| Project | `smallbusinessonboarding-qa` | same |
| Session id | `6-01a2331f-64c3-71c3-ae97-53f6dd76a4ed` | `6-01a23338-b712-70a3-9304-bf32c311fbf8` |
| List title | QA 893804 B1 261201144012 (+13) | Investments Advisor (+3) |
| Started | 2:40:25 PM EST | 3:08:04 PM EST |
| Covers | C23–B1 walks to Review | C23 expand+Download+**Submit**; M2 expand+Download |

## Business name

**OK / accepted** — Swapnil confirmed with team: business name in Logs / identify is fine. Not a Fail.

## Review expand (product UI)

| Shape | Expanded panels | Read-only check |
| --- | --- | --- |
| C23 | Fund Lineup, Model Portfolios, Investment Allocation, Plan Default, Designated, Transfer | Tickers VBTLX/VTSAX/VFIAX; models question; FFR labels |
| M2 | Same + Transfer Plan Details | Tickers; transfer method section visible |

Evidence: `evidence/C23-Custom/02-review-EXPANDED.png`, `03-…`, `evidence/M2-Transfer/01-review-EXPANDED.png`

## Download a copy

Triggered on C23 and M2. LR: `Clicked on Download a copy` + `ruleTriggerReviewPdfDownload`. PDFs saved under `downloads/*-Investment-summary.pdf` (from browser `.tmp`).

## Submit (C23 E2E)

Product UI reached **Submitted!** (`istsubmission`) with confirmation copy. Notes: `evidence/C23-Custom/04-SUBMITTED-notes.md`. LR events: `Clicked on Submit`.

## Masking / Network

- Replay: CSS assets warning; Review sections often hatch-masked in player.
- Logs: `businessName` present — **accepted**.
- Logs filter `advisorEmail`: no hits this scrub.
- Network table: 0 rows again in UI (waterfalls only).

## Verdict

**Pass** (business name OK; expand/download/submit exercised and logged). Hold any remaining Network deep-dive for Swapnil reconfirm tomorrow if needed.
