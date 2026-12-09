# State of work (LogRocket)

Updated 2026-12-09 (~1:40 PM EST — **879035 COMPLETE · In Production · PRO Pass**).

## Board (TFS read-only)

| Id | Title | State |
| --- | --- | --- |
| 879035 | LogRocket Set up for SBR Client flow tracking | **COMPLETE / In Production** — QA Pass + PRO Pass 2026-12-09 |
| 887606 | QA Testing Group 1 | **Done** |
| 887607 | QA Testing Group 2 | **Done** |
| 887608 | QA Testing Group 2.2 and Sale Portal | **Ready to close** — paste in `retest-2026-12-01-group22/deliverables/` |
| 889913 | QA Testing IST | **Ready to paste** — pack `retest-2026-12-01-ist/deliverables/` · **Pass** |

## PRO checkout (2026-12-09) — complete

| Case | Result | Notes |
| --- | --- | --- |
| PRO-G2-S BAML IK Startup | **Pass** | Plan **313477** · onboarding `073b1b58-…` · LR [baml User](https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bbe-2589-7adf-ac98-a616d7164562/0) · Replay Pass through DocuSign |
| Live G1 / IST / Refer spot-checks | **Pass** | Group1LRTestSponsorBusiness · Velocity Motorcars · Favorites PRO TEST — blocked, no cleartext |
| Himanshu pack (G1 / G2 S+T / G2.2 S+T) | **Pass / Complete** | Swapnil: PRO working; logged in ROLL TO PRO report |
| LR project `-pro` | **Live** | Sessions under `smallbusinessonboarding-pro` |

- Report: `releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/879035-LogRocket-ROLL-TO-PRO-QA-Report.html`
- Scrub log: `…/roll-to-pro-2026-12-09/PRO-LIVE-SCRUB-NOTES.md`
- TFS paste (Swapnil only): `…/879035-tfs-comment.html`
- Stories Home: **IN PRODUCTION** / archived tags on 879035

## Hard rules

- Masking audits historically used QA project `smallbusinessonboarding-qa`. PRO validation uses `smallbusinessonboarding-pro`.
- Agent never opens Ascensus PRO hosts. LogRocket dashboard OK after SSO.
- Do not update TFS. Draft comments; Swapnil pastes.
- Never copy cleartext SSN, account, OTP, password, or portal token into story docs.
