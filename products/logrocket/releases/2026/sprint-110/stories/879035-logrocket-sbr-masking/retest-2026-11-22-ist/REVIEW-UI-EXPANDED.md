# Review UI — expanded accordion re-verify (2026-11-22 night)

Earlier Review screenshots were **collapsed** (Complete + Edit only). Re-opened B1 / M2 / M1 Review and expanded every accordion.

## Keys re-checked

| Key | Proposal | Sections expanded |
| --- | --- | --- |
| **B1** | 261122180813 | Fund Lineup, Model Portfolios, Plan Default, Designated, Transfer |
| **M2** | 261122180748 | Same (Transfer sample) |
| **M1** | 261122180743 | Same (Custom models sample) |

## What shows when expanded (read-only)

| Section | Visible values | PII / secret? |
| --- | --- | --- |
| Fund Lineup | Tickers + fund names (e.g. VFIAX / VTSAX / VBTLX) | No — operational |
| Model Portfolios | Establish models? **No** | No |
| Plan Default | Plan Default investment = ticker + fund name | No — operational |
| Designated | Forfeiture + AFCA = ticker + fund name | No — operational |
| Transfer Plan Details | Non-liquid = **None of these**; method = **Liquidate & re-enroll** | No — operational labels |

No advisor name, email, SSN, account number, or password in expanded Review UI fields on these three keys.

## Evidence files

- `screenshots/B1-Review-Fund-Lineup-EXPANDED.png`
- `screenshots/B1-Review-Model-Portfolios-EXPANDED.png`
- `screenshots/B1-Review-Plan-Default-EXPANDED.png`
- `screenshots/B1-Review-Designated-EXPANDED.png`
- `screenshots/B1-Review-Transfer-EXPANDED.png`
- `screenshots/M2-Review-Transfer-Designated-EXPANDED.png`
- `screenshots/M1-Review-Models-PlanDefault-EXPANDED.png`
- `screenshots/M1-Review-Designated-Transfer-EXPANDED.png`

(Also copied under `deliverables/images/`.)

## Verdict

- **Review UI (product, expanded):** Pass for masking — only funds / tickers / Yes-No / transfer method labels (no advisor email/name).
- **Review UI (LogRocket replay):** Pass — checked Session B (`6-01a20584-…`, B1 Review) and night session (`6-01a205d4-…`, M1 Review). Section labels show; **field values are Masked** (gray / blank in replay — e.g. models answer, Plan Default investment). Collapsed Review shows Complete/Edit only. CSS assets warning on these sessions.
- **Network Fail:** Unchanged — still the primary IST finding (`nonPersistedData` / `investmentData`).

### LogRocket evidence

- `screenshots/LR-SessionB-B1-Review-UI.png` — B1 Review the plan (collapsed)
- `screenshots/LR-night-M1-Review-UI.png` — M1 Review; values masked
- `screenshots/LR-night-924-Review.png` — Review sections with labels; values blank/masked
