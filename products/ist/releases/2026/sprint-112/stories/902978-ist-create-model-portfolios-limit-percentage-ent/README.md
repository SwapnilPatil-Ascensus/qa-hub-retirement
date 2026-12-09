# 2026 sprint 112 / 902978 — Create model two decimal place limit

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-12-08 |
| Tester | Swapnil Patil |
| Status | Draft — story created in TFS; fix not walked yet |
| Overall verdict | Pending (discovery evidence captured; cases Not run until fix is in QA) |
| TFS | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902978 |

## 1. Scope

| Id | Type | State | Sprint | Title | Verdict |
| --- | --- | --- | --- | --- | --- |
| [902978](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902978) | Product Backlog Item | New | Sprint 112 | IST Create Model Portfolios — Limit percentage entry to two decimal places | Pending |

Source of truth is TFS. Raw pull: `source/902978/`. Nothing in this folder updates TFS.

## 2. Documents

| Document | What it is |
| --- | --- |
| [story-902978.md](story-902978.md) | Problem, AC, gaps |
| [00-links-and-criteria.md](00-links-and-criteria.md) | CC 23 vs 288, criteria |
| [test-cases.md](test-cases.md) | TC-902978-001 … 005 |
| [observations.md](observations.md) | Discovery notes |
| [evidence-index.md](evidence-index.md) | Screenshot map |
| [tfs-story-content.html](tfs-story-content.html) | Description / AC paste helpers with story id |
| `evidence/` | Discovery screenshots (no token) |

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 0 |
| Fail | 0 |
| Blocked | 0 |
| Not run | 5 |

Discovery already shows the defect: typing `20.12999999` is allowed; on blur it chops to `20.12%`.

## 4. Observations

- OBS-1: Excess decimals accepted, then chopped.
- OBS-2: Separate from Fixed Review (901542).
- OBS-3: Jodi Morris — hard stop at two decimals while typing.

## 5. Next

1. Wait for development / QA promotion.
2. Walk TC-902978-001 … 005 on Custom CC 23 and Mercer Fixed CC 288 for regression.
3. Build HTML + Word QA report and refresh Stories Home.
