# Test cases - 2026 sprint 111 / 893804-ist-hide-models-portfolio-edit-on-review-screen

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`. Every result below is from a run on 2026-11-19. Nothing was submitted.

Case id format: `TC-893804-<nnn>`. Acceptance criteria are numbered in `story-893804.md`: AC1 flag yes hides Models Edit, AC2 flag not yes behaves as today, AC3 other sections unchanged.

## Summary

| Id | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- |
| TC-893804-001 | Positive | S1 Startup, estimated assets 500,000 | High | Pass |
| TC-893804-002 | Positive | S2 Startup, estimated assets 2,000,000 | High | Pass |
| TC-893804-003 | Positive | S3 Takeover, estimated assets 500,000 | High | Pass |
| TC-893804-004 | Negative | S4 Takeover, 2,000,000, choose No | High | Pass |
| TC-893804-005 | Negative | S5 Takeover, 2,000,000, choose Yes | High | Not run (Review step) |
| TC-893804-006 | Regression | CC 23 baseline, flag no, Models Edit visible | High | Pass |
| TC-893804-007 | Regression | Other Review sections keep Edit when the flag is yes (AC3) | High | Pass |
| TC-893804-008 | Positive | CC 160 first walk with no estimated assets (Startup) | Medium | Pass |
| TC-893804-009 | Resume | Edit round trip on another section, return to Review | Medium | Pass |
| TC-893804-010 | Resume | Refresh and reopen on Review | Medium | Pass |
| TC-893804-011 | Back/Forward | Browser Back and Forward, Startup, baseline and Takeover | High | Pass |
| TC-893804-012 | Boundary | Takeover with exactly 1,000,000 | Medium | Pass (see O-4) |
| TC-893804-013 | Data | CC 161 pick-one list, no Models section | Low | Pass (see O-3) |
| TC-893804-014 | Data | Takeover on CC 160 with no plan type | Medium | Observation (see O-1) |

## Cases

### TC-893804-001 - S1 Startup, estimated assets 500,000

| | |
| --- | --- |
| Story / AC | 893804 / AC1 (task 894170, Scenario 1) |
| Type | Positive |
| Command Center row | 160 (ML -FAS) |
| Link | Fresh link, first open. Investment `fbd1cffc-6389-4276-b101-9e16db4d67d7` |

**Steps**
1. Create the investment with `installationType = Startup` and `estimatedAssets = 500000`.
2. Open the link, press Let's do it, add VFIAX, VTSAX and VBTLX, continue.
3. Confirm the workflow variable and the stepper, then walk to Review. Do not press Submit.

**Expected:** `skipModelsCustomML = yes`. No Model Portfolios steps. On Review, no Edit on Model Portfolios.

**Actual:** The variable was `yes`. The stepper had no Model steps. Review showed Model Portfolios "Complete" with no Edit. Fund Lineup, Plan Default and Designated Investment Account(s) kept Edit.

**Result:** Pass
**Evidence:** `evidence/08-s1-startup-500k-review-models-no-edit.png`

---

### TC-893804-002 - S2 Startup, estimated assets 2,000,000

| | |
| --- | --- |
| Story / AC | 893804 / AC1 (Scenario 2) |
| Type | Positive |
| Command Center row | 160 |
| Link | Fresh link, first open. Investment `dd60507c-311f-49a5-baac-48e664f737b5` |

**Steps:** As TC-001 with `estimatedAssets = 2000000`.

**Expected:** Models not offered. No Models Edit on Review.

**Actual:** Variable `yes`, no Model steps, Models "Complete" with no Edit, other sections kept Edit.

**Result:** Pass
**Evidence:** `evidence/09-s2-startup-2m-review-models-no-edit.png`

---

### TC-893804-003 - S3 Takeover, estimated assets 500,000

| | |
| --- | --- |
| Story / AC | 893804 / AC1 (Scenario 3) |
| Type | Positive |
| Command Center row | 160 |
| Link | Fresh link. Investment `2a787071-7d23-4554-9962-93599e0bd641` (plan type 401(k), see O-1) |

**Steps**
1. Create with `installationType = Transfer`, `estimatedAssets = 500000`, `planType = 401(k)`.
2. Walk Fund Lineup, Plan Default, Forfeiture and AFCA, Save Favorite (No), Non-Liquid Assets (None of these), Plan Asset Conversion: Custom (Liquidate and re-enroll), then Review.

**Expected:** Models not offered. No Models Edit on Review.

**Actual:** Variable `yes`. The stepper listed 13 steps with no Model steps and four Transfer steps. Review showed Model Portfolios "Complete" with no Edit. Fund Lineup, Plan Default, Designated Investment Account(s) and Transfer Plan Details kept Edit.

**Result:** Pass
**Evidence:** `evidence/13-s3-takeover-500k-review-models-no-edit.png` (top of Review)

---

### TC-893804-004 - S4 Takeover, 2,000,000, choose No

| | |
| --- | --- |
| Story / AC | 893804 / AC2 (Scenario 4) |
| Type | Negative |
| Command Center row | 160 |
| Link | Fresh link. Investment `40402a50-f125-4f3a-98fc-5457ee7a8609` |

**Steps:** Create with Transfer, 2,000,000, plan type 401(k). Walk to the Models question. Choose No. Continue to Review.

**Expected:** Models offered. Models Edit shown on Review.

**Actual:** Variable `no`. The stepper had Model steps. "Do you want to include model portfolios in this plan?" appeared with Yes and No. After No, Review showed Model Portfolios "Complete" with an Edit button.

**Result:** Pass
**Evidence:** `evidence/11-s4-takeover-2m-models-question-shown.png`, `evidence/14-s4-takeover-2m-models-no-review-models-edit-visible.png`

---

### TC-893804-005 - S5 Takeover, 2,000,000, choose Yes

| | |
| --- | --- |
| Story / AC | 893804 / AC2 (Scenario 5) |
| Type | Negative |
| Command Center row | 160 |
| Link | Investment `08309bf5-8a31-4d1d-be0a-0aa4d0076b1c` (no plan type), then `5899eee8-870a-4a47-9199-bc2f1c860850` |

**Expected:** Models offered. Choose Yes, build the models, Review shows Models Edit.

**Actual:** The Models question appeared and Yes opened "Create model portfolios" ("You must include at least three models", each column totalling 100%). The Review screen was **not reached**. The second attempt stopped at the fund lineup because the fund search modal stopped filtering.

**Result:** Not run (Review step). The first half passed.
**Evidence:** `evidence/12-s5-takeover-2m-create-model-portfolios.png`
**Notes:** Needs one manual pass: three models, 100% per column, a rebalance frequency, then Review.

---

### TC-893804-006 - CC 23 baseline, flag no

| | |
| --- | --- |
| Story / AC | 893804 / AC2 |
| Type | Regression |
| Command Center row | 23 |
| Link | Fresh link. Investment `5a620f94-f9af-4b5e-9672-fbb3afcc17ec` |

**Expected:** Behaves as today. Models steps present, Models Edit visible.

**Actual:** Variable `no`. The stepper had the Model steps. All four Review sections had Edit.

**Result:** Pass
**Evidence:** `evidence/05-cc23-baseline-review-models-edit-visible.png`

---

### TC-893804-007 - Other sections unchanged (AC3)

| | |
| --- | --- |
| Story / AC | 893804 / AC3 |
| Type | Regression |

**Actual:** With the flag yes, Fund Lineup, Plan Default, Designated Investment Account(s) and, on a Takeover, Transfer Plan Details all keep Edit. Only the Models block lost Edit.

**Result:** Pass
**Evidence:** `evidence/04-cc160-review-all-sections.png`, `evidence/08-...`, `evidence/09-...`, `evidence/13-...`

---

### TC-893804-008 - CC 160 first walk, no estimated assets

| | |
| --- | --- |
| Type | Positive |
| Link | Fresh link. Investment `0eca231c-ea17-408f-b1ec-dba95bb127bf` |

**Actual:** Variable `yes`. Plan Default had no model option. Review showed no Models Edit.

**Result:** Pass
**Evidence:** `evidence/01-cc160-first-open-landing.png`, `evidence/02-cc160-plan-default-no-model-option.png`, `evidence/03-cc160-review-top-models-no-edit.png`

---

### TC-893804-009 - Edit round trip

**Steps:** On a CC 160 Review, click Edit on another section, make no change, return to Review.

**Actual:** Models Edit stayed hidden. No Model step appeared.

**Result:** Pass
**Evidence:** `evidence/04-cc160-review-all-sections.png`

---

### TC-893804-010 - Refresh and reopen

**Steps:** On a CC 160 Review, refresh the page. Open the same investment again.

**Actual:** Models Edit stayed hidden after the refresh and after the reopen.

**Result:** Pass
**Evidence:** `evidence/03-cc160-review-top-models-no-edit.png`

---

### TC-893804-011 - Browser Back and Forward

| | |
| --- | --- |
| Type | Back/Forward |
| Links | CC 160 Startup, CC 23, and the Takeover 1,000,000 investment `cbffd2ec-89c6-4857-8c9f-73903e39fa8e` |

**Steps**
1. CC 160 Startup and CC 23: Back and Forward one step, and Back three then Forward three.
2. (Covered by step 1 for CC 23.)
3. Takeover 1,000,000: from Review, Back once (Plan Asset Conversion: Custom), Back again, then Forward twice.

**Expected:** Steps in order. On CC 160 with the flag yes, no Models screen is ever visited. Models Edit unchanged when Review returns.

**Actual:** Order was correct on all three. No Models screen on CC 160. After Forward the Takeover Review had Models Edit, same as before.

**Result:** Pass
**Evidence:** `evidence/15-b1-takeover-1m-review-after-forward-models-edit-visible.png`
**Notes:** The second Back from the first Transfer step left the investment and opened an older URL in the same browser tab. That is a test-tab effect, not a story issue.

---

### TC-893804-012 - Takeover with exactly 1,000,000

| | |
| --- | --- |
| Type | Boundary |
| Link | Fresh link. Investment `cbffd2ec-89c6-4857-8c9f-73903e39fa8e` |

**Expected:** The task says under 1,000,000 skips and over 1,000,000 offers models. Exactly 1,000,000 is not stated.

**Actual:** Variable `no`. Models question shown. Chose No. Review showed Models Edit.

**Result:** Pass (matches "not under"). Needs Erik to confirm.
**Evidence:** `evidence/15-b1-takeover-1m-review-after-forward-models-edit-visible.png`

---

### TC-893804-013 - CC 161 pick-one list

| | |
| --- | --- |
| Type | Data |
| Link | Investment `bebc9b0f-e924-4a59-9b77-11cd9dcadc7d` |

**Actual:** Variable `yes`. Plan Default required a fixed selection. Review had no Models section at all, because QA stamps model NotAllowed.

**Result:** Pass. Recorded as O-3.
**Evidence:** `evidence/06-cc161-fixed-default-required-selection.png`, `evidence/07-cc161-review-no-models-section.png`

---

### TC-893804-014 - Takeover with no plan type

| | |
| --- | --- |
| Type | Data |
| Link | Investments `00690623-8626-4787-be7b-ebbf6c3f492e`, `3508735b-0e2c-469e-8580-e883e5f170a2`, `08309bf5-8a31-4d1d-be0a-0aa4d0076b1c` |

**Actual:** At Non-Liquid Assets, Save and continue returned HTTP 500: `No Gateway Result Found`, label `Check planType="Cash Balance"`, path `exclusive-gateway-15`. "None of these" and "Bonds" both failed. A CC 23 Takeover passed the same step, and a CC 160 Takeover created with `planType = 401(k)` passed it.

**Result:** Observation (O-1). Not a story defect.
**Evidence:** `evidence/10-takeover-cc160-no-plantype-no-gateway-result-error.png`

---

## Coverage check

| Acceptance criterion | Cases |
| --- | --- |
| AC1 flag yes hides Models Edit | TC-001, 002, 003, 008, 009, 010, 011 |
| AC2 flag not yes behaves as today | TC-004, 005, 006, 012 |
| AC3 other sections unchanged | TC-007 |
