# Observations and recommendations - 2026 sprint 111 / 893804-ist-hide-models-portfolio-edit-on-review-screen

Everything here is from something that was run or read. Anything else is marked "unverified".

## 1. Defects (candidates for the tester to file)

None against story 893804.

## 2. Observations

| Id | Story | Observation | Why it matters | Evidence |
| --- | --- | --- | --- | --- |
| O-1 | 893804 / 894170 | A Takeover (`installationType = Transfer`) on CC 160 created with `planType = null` fails at Non-Liquid Assets. The step POST returns 500 `No Gateway Result Found`, label `Check planType="Cash Balance"`, path `exclusive-gateway-15`. A CC 23 Takeover passes the step. A CC 160 Takeover with `planType = 401(k)` passes it. The workbook row for CC 160 has a blank plan type. | The Takeover scenarios in task 894170 cannot reach Review unless the create call carries a plan type. The studio and the sheet do not supply one for CC 160. Not related to the Edit button. | `evidence/10-takeover-cc160-no-plantype-no-gateway-result-error.png` |
| O-2 | 893804 | With models skipped, the Model Portfolios block still shows, marked "Complete", with no Edit. | The story says hide Edit only. The block staying visible matches that. Product may want the block gone later. | `evidence/08-...`, `09-...`, `13-...` |
| O-3 | 893804 | CC 161 (ML 3(38), pick-one list) has `skipModelsCustomML = yes`, but QA stamps model NotAllowed and default Fixed. The workbook says Custom and Custom. Review has no Models section. The create API cannot select rows 161 to 172. The code is assigned after the advisor picks an ML fund list in the UI. | Either the workbook or QA is stale. Not a failure of this story. | `evidence/06-...`, `07-...` |
| O-4 | 894170 | A Takeover with exactly 1,000,000 shows models (`skipModelsCustomML = no`). | The task says under and over only. | `evidence/15-...` |
| O-5 | 894170 | `POST /investments` accepts a duplicate `salesProposalId`. Six strays exist with proposal id 31100. | A test slip made them. They cannot be disabled through the API. | README section 6 |
| O-6 | 893804 | The pre-fix screen was not reproduced. QA already carries the fix. Task 894168 "Promote to Dev2 and QA" is Done. | There is no before and after. The check is against the stated rule only. | none |

## 3. Recommendations

| Id | Recommendation | Reason | Suggested owner | Effort guess |
| --- | --- | --- | --- | --- |
| R-1 | Confirm the 1,000,000 boundary and write it into the story. | O-4. | PO / Erik | S |
| R-2 | Confirm which CC rows can carry `skipModelsCustomML = yes`, and fix the CC 161 data. | O-3. | Dev | S |
| R-3 | Add `planType` to the CC 160 Takeover create data in the studio, or make the workflow answer a missing plan type with a clear message. | O-1. | QA tooling / Dev | S |
| R-4 | Walk Scenario 5 once by hand to Review. | The Yes branch needs three models built. | QA | M |

## 4. Test coverage gaps

| Area | Why not covered | Risk of leaving it |
| --- | --- | --- |
| Scenario 5 on Review | Building three models by hand. The fund search modal flaked in the second attempt. | Low. The Models question and the Create model portfolios screen both appeared. Scenario 4 proves Edit shows when the flag is no. |
| `skipModelsCustomML` values other than yes and no | QA has no way to set the flag. | Low to medium. AC2 says "unset or another value". |
| Direct URL to a Models step when the flag is yes | Not in the story. | Low. |
| Submit on Review | The agent never submits. | None for this story. |

## 5. Automation candidates

| Case | Why it is a good candidate | Needs |
| --- | --- | --- |
| TC-001 to TC-004 | Same walk, four inputs. The check is the Edit button on one section. | A create helper that sends `estimatedAssets`, `installationType` and `planType`. |

## 6. Questions raised

Carried to the release README, section 8, and written out in `questions-for-erik.md`.
