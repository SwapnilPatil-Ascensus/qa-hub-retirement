# LogRocket retest — Group 1 — 2026-12-01

Story **879035**. Prior tasks 887606/887607 are **Done**. This pass re-verifies Network sanitize + UI/popup masking after the fix, before production.

| Field | Value |
| --- | --- |
| Partner | **Ascensus Balance Forward** (one partner; both flows) |
| Flows | **Transfer** then **Startup** |
| QA project | `smallbusinessonboarding-qa` |
| Tester | Swapnil Patil |

## Synthetic data (do not reuse)

| Flow | Business | Client | EIN | Notes |
| --- | --- | --- | --- | --- |
| Transfer | QA SWP 1201 Ascensus BF Transfer | Jordan Hale | 72-12011201 | Existing plan Yes · seq 001 · est 01/01/2020 |
| Startup | QA SWP 1201 Ascensus BF Startup | Riley Chen | 72-12011202 | Existing plan No |

Advisor/sponsor mail: swapnil.patil@ascensus.com · phone (714) 307-4266 · firm QA Cedar Advisors · CRD/dealer 6249274 · SSN area 900 (synthetic).

## Checklist (Matt PII list)

- Screen replay: SSN, DOB, EIN, NAICS, address, bank/accounts, names where applicable — Masked / Empty / Cleartext
- Popups / modals (feedback, before-you-start, any overlay)
- **Network** Request Body / `blobData` — must not show PII cleartext after fix
- Funds / funding labels OK if operational

## LogRocket (Transfer)

https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a2320e-509a-7daf-a516-c096e2ac7f90/0  
Plan **549350** · QA SWP 1201 Ascensus BF Transfer · 12/1/2026 ~9:42 AM

## Status

| Step | Status |
| --- | --- |
| Transfer DOE walk | **Done** |
| Transfer LogRocket UI | **Done — Pass** (EIN empty note; feedback Lorem OK) |
| Transfer Network `blobData` | Not reconfirmed — prior Aashay/Matt open |
| Startup DOE walk | Deferred (moving to Group 2) |
| Deliverables | **Done** — see `deliverables/` (HTML · DOCX · test plan · paste · images) |

## Deliverables (open first)

Folder: [`deliverables/`](deliverables/)

| File | Use |
| --- | --- |
| `Group1-AscensusBF-Transfer-LogRocket-2026-12-01.html` / `.docx` | Full report + screenshots + LR link |
| `STEPS-what-we-did.html` / `.docx` | What we covered / how we tested |
| `test-plan.md` | Cases + results |
| `comment-887606-retest-2026-12-01-PASTE.md` | TFS paste draft |
| `ATTACH-Transfer.md` | Screenshot attach order |
| `images/` | Evidence PNGs for the HTML |

Evidence also under `evidence/AscensusBF-Transfer/`. Startup evidence folder empty on purpose.
