# 2026 sprint 111 / 893804-ist-hide-models-portfolio-edit-on-review-screen - IST QA release record

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-11-19 |
| Tester | Swapnil Patil |
| Status | Testing done. Waiting on answers from Erik. Not posted to TFS. |
| Overall verdict | **Pass with observations.** Scenario 5 reached the Models screen but was not walked to Review, so that one check is Not run. |

## 1. Scope

| Id | Type | State | Sprint | Title | Parent | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| [893804](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/893804) | Product Backlog Item | Committed | Sprint 111 | IST — Hide Models Portfolio Edit on Review Screen when ML skips Models-Prod Issue | | Pass with observations |
| [894170](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/894170) | Task (QA Review) | In Progress | Sprint 111 | QA Review - IST — Hide Models Portfolio Edit on Review Screen when ML skips Models-Prod Issue | 893804 | Pass with observations |

Source of truth for each item is TFS. The raw pull is under `source/<id>/story.md`. Nothing in this folder updates TFS.

## 2. What the story is, in plain words

- Merrill Lynch (ML) plans on Command Center row 160 have a custom rule. Models are allowed only in some cases.
- An Unqork workflow variable, `skipModelsCustomML`, carries that rule. `yes` means "skip models".
- Before this story, the Review screen could still show an Edit button on the Model Portfolios section for a plan that cannot have models. That Edit path made no sense.
- After the story, when `skipModelsCustomML = yes`, the Edit button is hidden in that one section. Nothing else on Review changes.

The rule that task 894170 spells out for Command Center 160:

| Installation | Estimated assets | Models offered? | Review: Models Edit |
| --- | --- | --- | --- |
| Startup | under 1,000,000 | No | Hidden |
| Startup | over 1,000,000 | No | Hidden |
| Takeover (API value `Transfer`) | under 1,000,000 | No | Hidden |
| Takeover | over 1,000,000, choose No | Yes | Shown |
| Takeover | over 1,000,000, choose Yes | Yes | Shown |

## 3. Documents in this release

| Document | What it is |
| --- | --- |
| [story-893804.md](story-893804.md) | Acceptance criteria, gaps, risks, questions |
| [test-plan.md](test-plan.md) | Approach, data, entry and exit criteria |
| [test-cases.md](test-cases.md) | Every case with the actual result and the evidence file |
| [observations.md](observations.md) | What was found beyond pass or fail |
| [task-894170-qa-review-ist-hide-models-portfolio-edit-on-revi.md](task-894170-qa-review-ist-hide-models-portfolio-edit-on-revi.md) | Task 894170 note |
| [894170-qa-review-ist-hide-models-portfolio-edit-on-revi.html](894170-qa-review-ist-hide-models-portfolio-edit-on-revi.html) | Paste-ready comment. Open it and click Copy comment |
| [893804-qa-summary.docx](893804-qa-summary.docx) | Word summary with screenshots |
| [questions-for-erik.md](questions-for-erik.md) | The questions, ready to send |
| `source/` | Raw read-only pulls from TFS |
| `evidence/` | Screenshots. No token is visible in any of them |

## 4. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 12 |
| Fail | 0 |
| Blocked | 0 |
| Not run | 1 (Scenario 5, the Review check only) |
| Observation only | 1 (Takeover create data, see O-1) |

## 5. Defects and observations

No defect against story 893804.

| Id | One line |
| --- | --- |
| O-1 | A Takeover on CC 160 with no plan type fails at Non-Liquid Assets with 500 "No Gateway Result Found" (`Check planType="Cash Balance"`). Test-data gap. Sending a plan type fixes it. |
| O-2 | With models skipped, the Model Portfolios block still shows with "Complete" and no Edit. Matches the story. Confirm that is the intent. |
| O-3 | CC 161 (ML 3(38)) returns model NotAllowed and the Models section is absent. The workbook says Custom. Confirm which is right. |
| O-4 | Exactly 1,000,000 on a Takeover shows models (treated as not under). Confirm. |
| O-5 | The create API accepts a duplicate proposal id. Six unused strays exist from a test slip. |
| O-6 | The pre-fix screen was not reproduced. QA already carries the fix (task 894168 is Done). |

## 6. Test data used

Investment ids and proposal ids only. Never a portal link or token.

| Purpose | Command Center code | Proposal id | Investment id | First opened on |
| --- | --- | --- | --- | --- |
| First walk, Startup, no assets | 160 | 261119122627 | `0eca231c-ea17-408f-b1ec-dba95bb127bf` | 2026-11-19 |
| Baseline, flag no | 23 | 261119122629 | `5a620f94-f9af-4b5e-9672-fbb3afcc17ec` | 2026-11-19 |
| Pick-one list | 161 | 261119122628 | `bebc9b0f-e924-4a59-9b77-11cd9dcadc7d` | 2026-11-19 |
| S1 Startup 500,000 | 160 | 261119132853 | `fbd1cffc-6389-4276-b101-9e16db4d67d7` | 2026-11-19 |
| S2 Startup 2,000,000 | 160 | 261119132856 | `dd60507c-311f-49a5-baac-48e664f737b5` | 2026-11-19 |
| S3 Takeover 500,000, no plan type (hit O-1) | 160 | 261119132859 | `00690623-8626-4787-be7b-ebbf6c3f492e` | 2026-11-19 |
| S4 Takeover 2,000,000, no plan type (hit O-1) | 160 | 261119132901 | `3508735b-0e2c-469e-8580-e883e5f170a2` | 2026-11-19 |
| S5 Takeover 2,000,000, no plan type (Models Yes screen) | 160 | 261119132904 | `08309bf5-8a31-4d1d-be0a-0aa4d0076b1c` | 2026-11-19 |
| B1 Takeover 1,000,000, no plan type | 160 | 261119132907 | `5f886afa-515c-438d-9131-8cf8e2226ab6` | Not opened |
| CC 23 Takeover baseline (isolated O-1) | 23 | 261119135055 | `61b063c9-c2fa-4275-b22b-618004082979` | 2026-11-19 |
| S3b Takeover 500,000, plan type 401(k) | 160 | 261119135841 | `2a787071-7d23-4554-9962-93599e0bd641` | 2026-11-19 |
| S4b Takeover 2,000,000, plan type 401(k), No | 160 | 261119135844 | `40402a50-f125-4f3a-98fc-5457ee7a8609` | 2026-11-19 |
| S5b Takeover 2,000,000, plan type 401(k) | 160 | 261119135846 | `5899eee8-870a-4a47-9199-bc2f1c860850` | 2026-11-19 (stopped at fund lineup) |
| B1b Takeover 1,000,000, plan type 401(k) | 160 | 261119135849 | `cbffd2ec-89c6-4857-8c9f-73903e39fa8e` | 2026-11-19 |

Six unused strays with proposal id `31100` (CC 160, created by a PowerShell slip, never opened): `090295eb-c3cd-48e4-a646-04b129d7cd89`, `af1e2024-9313-49da-ab72-4e56facfd578`, `41b11ab0-c9de-4b8c-a64c-4b8a3d41ff2b`, `638417b5-9e2e-4e0e-93e1-1be9bed95b6f`, `d2ad66ea-3792-4e6b-bf79-83fd9520637b`, `5d69fe8a-362a-4e4a-bcbd-fe85ddbc925d`. There is no API to disable them. Tell whoever cleans QA.

No Submit was clicked on any investment.

## 7. Top recommendations

1. Accept 893804 for Scenarios 1 to 4, the boundary, the CC 23 regression and the Back/Forward checks.
2. Ask Erik the questions in `questions-for-erik.md` before sign-off. Q1, Q2 and Q5 matter most.
3. Walk Scenario 5 to Review once more. It needs three model portfolios built by hand, so it is better done in a single manual pass.
4. Fix or document O-1 so the next tester sends a plan type on CC 160 Takeover rows.

## 8. Open questions

| # | Question | Who can answer | Status |
| --- | --- | --- | --- |
| 1 | Which Command Center rows can have `skipModelsCustomML = yes`? We saw 160 and 161. | Erik | Open |
| 2 | How is the flag derived, and how can QA set it unset or to another value for AC 2? | Erik | Open |
| 3 | Should the Model Portfolios block stay visible as "Complete" when models are skipped? | Erik, product | Open |
| 4 | Is exactly 1,000,000 under or over? We got models shown. | Erik, product | Open |
| 5 | CC 161: QA returns model NotAllowed and default Fixed, the workbook says Custom and Custom. Which is right? | Erik | Open |
| 6 | Should a direct URL to a Models step be blocked when models are skipped? | Erik | Open |
| 7 | Should a Takeover with no plan type fail with a 500, or should the API or workflow reject it earlier? | Erik | Open |

## 9. Sign-off checklist

- [x] Every acceptance criterion maps to at least one test case
- [x] Every story has a positive case and a negative case, or a written reason why not
- [x] All results are actual, not assumed. "Not run" is shown as "Not run"
- [x] No Submit was clicked on Review the plan
- [x] Evidence is saved and tokens are redacted
- [ ] `894170-qa-review-ist-hide-models-portfolio-edit-on-revi.html` is reviewed by the tester before posting
- [ ] You, not the agent, posted the comments and moved the work items

## Retest 2026-11-20 (before the 11:00 AM EST release)

- Verdict: Pass. S1 to S5, B1 and the CC 23 baseline all behave as the story says. Scenario 5 (Takeover 2,000,000, answer Yes) is now walked to Review: Edit is shown on Model Portfolios.
- Evidence: `evidence/16` to `evidence/24`. Summary with screenshots, link-creation steps, test steps and LogRocket session ids: `893804-qa-summary.docx`.
- Links were created with `retest-2026-11-20/New-RetestLinks.ps1` (QA API, sends `estimatedAssets`). IST Studio was not used because it does not send `estimatedAssets`.
- LogRocket today: `6-01a1f953-4988-7373-b29f-364b7f6cb4fe` in project `smallbusinessonboarding-qa`.
- Nothing submitted. No TFS update.
