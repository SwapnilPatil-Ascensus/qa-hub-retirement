# Paste into TFS task 889913 — IST (LogRocket masking)

LogRocket masking retest — IST (Investment Selection Tool). QA project **smallbusinessonboarding-qa**. Update 23 Nov 2026.

## Status table

| Item | Status | Notes |
| --- | --- | --- |
| Shapes walked to Review (no Submit) | **Done — 12** | C23, M1, M2, M3, M4, M6, M7, M8, S1, S4, B1, H189 |
| Download a copy (Review PDF) | **Done** | M1, M2, M3, S4, B1 |
| Review UI (product — accordions expanded) | **Pass** | B1 / M2 / M1 — funds/tickers / Yes-No / Liquidate labels only; no advisor PII on Review |
| Review UI in LogRocket replay | **Pass — Masked** | B1 + M1 samples: field values masked/blank; labels / Complete / Edit visible |
| Blocked | **M5** | Data mismatch on open — not walked |
| Network tab (`nonPersistedData` / `investmentData`) | **Fail — Open Aashay / Matt** | Advisor first/last name, advisor email, businessName cleartext in workflow POST (same Unqork Network ask as DOE) |

## LogRocket sessions

| Session | When | Link |
| --- | --- | --- |
| A (restart) | ~5:24 PM EST · ~32 min · C23/M7/M8/H189 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a2055c-0454-7801-9af1-716b77058a5a/0 |
| B (evening expand) | ~6:08 PM EST · ~56 min · M1–M6/S1/M2/M3/S4/B1 (+17) | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a20584-fd84-7391-9a1b-10ebe22fa90e/0 |

Network Fail reconfirmed on Session A + Session B (M2 `landingpage` … `/next` Request Body). Do not paste advisor email in comments.

## Bottom line

IST Review UI masking Pass. Open Fail: **Network Request Body** advisor name/email/businessName → Aashay / Matt. Leave task in To Do — tested; not moving to In Progress before vacation.
