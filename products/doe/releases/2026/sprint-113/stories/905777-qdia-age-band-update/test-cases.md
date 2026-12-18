# Test cases — 905777 (draft for QA task 909067)

App not verified in QA on 2026-12-18. Execute after **909066 Promote to QA**.

## Legend

| Priority | Meaning |
| --- | --- |
| P1 | Required for story sign-off |
| P2 | Breadth / PDF template coverage |
| P3 | Optional regression |

---

## UI — QDIA age table

| ID | Priority | Product | Path | Steps (summary) | Expected |
| --- | --- | --- | --- | --- | --- |
| TC-905777-001 | P1 | IK · Fee Based · Hybrid | Advisor Fund List | Select Hybrid → confirmation | Sub-header **as of 1/1/2027**; bands per AC |
| TC-905777-002 | P1 | IK · Fee Based · Passive | Advisor | Select Passive → confirmation | Same table |
| TC-905777-003 | P1 | IK · Level · 25 bps | Advisor | 25BPS tab/lineup → confirmation | Same table |
| TC-905777-004 | P1 | IK · Level · 50 bps | Advisor | 50BPS → confirmation | Same table |
| TC-905777-005 | P1 | IK · American Funds · 0 bps | Advisor | AF 0 bps → confirmation | Same table |
| TC-905777-006 | P1 | IK · American Funds · 25 bps | Advisor | AF 25 bps → confirmation | Same table |
| TC-905777-007 | P1 | Group · Fee Based · Hybrid | Advisor + Sponsor | Complete both workflows to QDIA screen | Same table advisor **and** sponsor |
| TC-905777-008 | P1 | Group · Fee Based · Passive | Advisor + Sponsor | Same | Same |
| TC-905777-009 | P1 | Group · Level · 25 bps | Advisor + Sponsor | Same | Same |
| TC-905777-010 | P1 | Group · Level · 50 bps | Advisor + Sponsor | Same | Same |

## Data blob

| ID | Priority | Steps | Expected |
| --- | --- | --- | --- |
| TC-905777-020 | P1 | After SCR-03 save, inspect submission / onboarding API payload | Age bands match UI; `portfoliosmodelid_code` present and consistent |
| TC-905777-021 | P2 | Re-open plan at Fund List; bands unchanged | No regression to 1/1/2026 text |

## PDF — Group QDIA Notice only

| ID | Priority | Template / path | Expected |
| --- | --- | --- | --- |
| TC-905777-030 | P1 | Group Hybrid → full docs | Notice PDF: sub-header + table match AC |
| TC-905777-031 | P1 | Group Passive | Same |
| TC-905777-032 | P1 | Group 25 bps | `CoPilot25bpsQDIA.pdf` content |
| TC-905777-033 | P1 | Group 50 bps | `CoPilot50bpsQDIA.pdf` content |
| TC-905777-034 | P2 | RJ product | `CoPilotRaymondJamesQDIA.pdf` |
| TC-905777-035 | P2 | One Digital | `CopilotOneDigitalQDIA.pdf` |
| TC-905777-036 | P2 | ShareBuilder paths | Four Sharebuilder*QDIA.pdf variants |

## Negative / i(k)

| ID | Priority | Steps | Expected |
| --- | --- | --- | --- |
| TC-905777-040 | P1 | IK Hybrid through DocuSign / email | **No** QDIA Notice requirement (AC); other docs unchanged |
| TC-905777-041 | P3 | G2 BAML Group (if band UI exists) | Document OBS if screen absent — out of AC product list |

## Regression

| ID | Priority | Steps | Expected |
| --- | --- | --- | --- |
| TC-905777-050 | P2 | Fund List Continue / Save after band screen | No blocker |
| TC-905777-051 | P3 | Advisor fee flow (882650) on same plan | Fee PDF unaffected |