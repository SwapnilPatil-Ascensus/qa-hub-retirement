# Evidence index — LogRocket masking (879035)

Readable folder names. Open the **LogRocket** URL in the [coverage matrix](meeting-2026-11-23/02-QA-REVIEW-coverage-matrix.md) to watch the video.

## Retest 2026-12-01

| Pack | Scenario | Result |
| --- | --- | --- |
| `retest-2026-12-01-group1/evidence/AscensusBF-Transfer/` | Group 1 Ascensus BF Transfer | Pass · [deliverables](retest-2026-12-01-group1/deliverables/) |
| `retest-2026-12-01-group2/evidence/BAML-IK/` | Group 2 BAML IK | **Pass** · [deliverables](retest-2026-12-01-group2/deliverables/) · LR Tab 2 [session](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23271-9c90-7fc6-a92c-271590f55f36/0/2e258f7e-8946-4bbf-9756-819172682ad3) |
| `retest-2026-12-01-group2/evidence/Solo/` | ShareBuilder SoloK purchase | Welcome/LR pending |
| `retest-2026-12-01-group2/evidence/ShareBuilder-Group-AddEmployee/` | Add employee | Deferred (no card) |
| `retest-2026-12-01-group22/` | Group 2.2 Sales Portal A/B/C | **Pass** · [deliverables](retest-2026-12-01-group22/deliverables/) · LR [session](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a232cb-ad63-7e77-b1df-81b738074535/0) |
| `retest-2026-12-01-ist/` | IST P1 shapes + Review expand + C23 Submit | **Pass** (businessName OK) · [deliverables](retest-2026-12-01-ist/deliverables/) · LR [expand/submit](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23338-b712-70a3-9304-bf32c311fbf8/0) |

## Group 1 + BAML (`retest-2026-11-20/evidence/`)

| Folder | Scenario |
| --- | --- |
| `Group1-Ascensus-BalanceForward-Transfer` | Plan 542636 |
| `Group1-Ascensus-BalanceForward-Startup` | Plan 542637 |
| `Group1-Ameriprise-Transfer` | Plan 542638 |
| `Group1-Ameriprise-Startup` | Plan 542639 |
| `Group1-JPMorgan-BalanceForward-Transfer` | Plan 542640 |
| `Group1-JPMorgan-BalanceForward-Startup` | Plan 542641 |
| `Group1-Ascensus-Daily-Transfer` | Plan 542642 |
| `Group1-Amundi-Daily-Transfer` | Plan 542645 |
| `Group2-BAML-IndividualK` | BAML live evidence |
| `LR-session-*` | Screenshots keyed by LogRocket session id |

## ShareBuilder (`retest-2026-11-22-sharebuilder/evidence/`)

| Folder | Scenario |
| --- | --- |
| `Group2-ShareBuilder-SoloPlus-LLC-Cove` | Plan 542647 |
| `Group2-ShareBuilder-SoloPlus-SoleProp-Transfer` | Plan 542648 |
| `Group2-ShareBuilder-Group-WithEmployees` | Plan 542649 |
| `Group2-ShareBuilder-Spouse-CoveredIn-SoleProp` | Covered in Sole Prop |

## Group 2.2 (`retest-2026-11-22-group22/evidence/`)

| Folder | Scenario |
| --- | --- |
| `Group22-Ascensus-IK-Direct-BF-Startup-SalesPortal` | Start email from Sales Portal |
| `Group22-Ascensus-IK-Direct-BF-Startup-LogRocket` | Replay screenshots (masked / CLEARTEXT) |
| `Group22-Ascensus-IK-Direct-BF-Startup-Welcome` | Outlook Welcome template A |

## IST (`retest-2026-11-22-ist/`)

| Path | Use |
| --- | --- |
| `screenshots/` | Review / Download / LR Network evidence |
| `screenshots/*-EXPANDED.png` | Night re-verify — Review accordions expanded (B1/M2/M1) |
| `REVIEW-UI-EXPANDED.md` | Expanded UI findings table |
| `downloads/` | Investment summary PDFs (M1/M2/M3/S4/B1) |
| `deliverables/IST-LogRocket-2026-11-22.docx` | Detailed findings + screenshots |
| `deliverables/IST-STEPS-what-we-did.docx` | Steps / category / coverage tables |
| `deliverables/comment-889913-ist-PASTE.md` | TFS paste for 889913 |

## Meeting docs

`meeting-2026-11-23/` — legend, DOE stand-up, QA coverage matrix, **`03-IST-findings-for-meeting`**.
