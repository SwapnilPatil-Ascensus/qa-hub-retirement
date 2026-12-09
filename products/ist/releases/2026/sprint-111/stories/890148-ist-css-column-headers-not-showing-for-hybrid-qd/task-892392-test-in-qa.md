# 892392 - Test in QA

| | |
| --- | --- |
| Type / State | Task / In Progress |
| Sprint | Sprint 111 |
| TFS | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/892392 |
| Parent | 890148 - IST (CSS) - Column Headers not showing for Hybrid QDIA Target Series on Review Screen |
| Raw source | `source/892392/story.md` |

## 1. What the story asks for

Verify that the Target Date Series table on the Review screen for a Hybrid QDIA plan displays its headers. Command Center 189 is identified as an example Hybrid QDIA experience.

## 2. Acceptance criteria

The story's own criteria are not always written as criteria. Number them here so each can be traced to a test.

| # | Criterion | Testable? | Where it came from |
| --- | --- | --- | --- |
| AC1 | Headers are visible on the Target Date Series table on Review for Hybrid QDIA. | Yes | Task description |
| AC2 | Headers match the supplied design: Target date default funds, Ticker, Start year, End year. | Yes | Parent story reference image |

## 3. IST screens and rules touched

| Screen (route step) | Why it is touched | Rule from `docs/IST-SCREEN-REFERENCE.md` |
| --- | --- | --- |
| Review the plan > Plan Default (expanded) | The target-date table is the reported rendering location. | Verify headers and cell alignment; do not Submit. |

Command Center shape: 189 (Hybrid QDIA), if an existing run is available.

## 4. Data and API

- Create payload needed: None; reuse saved QA links only.
- Read endpoints useful for verification: None for this visual check.
- Tables or objects involved: The rendered Target Date Series table on Review.

## 5. Assumptions

- 

## 6. Gaps, ambiguities and questions

| # | Gap | Proposed answer | Ask |
| --- | --- | --- | --- |
| Q1 | No saved link for Command Center 189 was found in the prior runs. | Do not substitute another row for the Hybrid QDIA check; record it as unverified. | No |

Do not guess silently. A guess goes in Assumptions with the word "assumed".

## 7. Risks

| Risk | Likelihood | Impact |
| --- | --- | --- |
| A non-Hybrid row may not render the same table. | Medium | Do not claim a pass for the intended Hybrid QDIA case without CC 189. |

## 8. Test approach for this story

- Positive: Verify header labels and cell alignment on any existing, matching Hybrid QDIA Review link.
- Negative: Not applicable; no invalid input is involved.
- Boundary: Not applicable; values are not edited.
- Resume and first-open versus second-open: Reopen only existing links as needed to inspect Review; no first-open assertion.
- Regression: Check the target-date table on up to two existing Review links and inspect other tables shown there.

## 9. Traceability

| AC | Cases |
| --- | --- |
| AC1 | TC-890148-001 |
| AC2 | TC-890148-001 |

## 10. Child tasks

(none)

