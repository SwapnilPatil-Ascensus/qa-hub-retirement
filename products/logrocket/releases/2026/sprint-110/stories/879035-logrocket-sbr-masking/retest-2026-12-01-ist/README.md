# 879035 / 889913 — IST LogRocket masking retest (2026-12-01)

**Product:** IST QA  
**LogRocket:** `smallbusinessonboarding-qa` only  
**Do not update TFS.** Draft paste only.

## Scope (same approach as Nov 22)

Distinct **experience shapes** via fresh portal links — not one flow.

| Key | Shape | CC | Proposal |
| --- | --- | --- | --- |
| C23 | Custom / Custom / Custom | 23 | 261201143947 |
| M7 | Fixed fund · PickOne models | 42 | 261201143952 |
| M8 | PickOne fund · Fixed models | 97/98 | 261201143958 |
| H189 | Hybrid QDIA | 189 | 261201144001 |
| M2 | Custom Transfer | 23 | 261201144005 |
| S1 | Hide-models Startup | 160 | 261201144009 |
| B1 | Transfer assets boundary | 160 | 261201144012 |

Links: `%TEMP%\ist-scenario-links.json` only (never in repo).

**Stop before Submit.** Walk to Review; Back/Edit monkey on M7.

## Mask bar

Advisor name, email, business name, and PII must not show cleartext in UI **or** Network POST bodies.
