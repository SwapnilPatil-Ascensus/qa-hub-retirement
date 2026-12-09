# Test cases - 2026 sprint 111 / 889482-ist-edit-button-from-review-page-is-erroring-out

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`. Do not write Pass for a case that was not executed.

Case id format: `TC-<story id>-<nnn>`. Type: `Positive`, `Negative`, `Boundary`, `Resume`, `Regression`, `Data`.

## Summary

| Id | Story | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| TC-889482-001 | 889482 | Positive | Fixed / Custom default / NotAllowed models (CC 105) | High | Pass |
| TC-889482-002 | 889482 | Positive | Fixed / Custom default / Fixed models (CC 196) | High | Pass |
| TC-889482-003 | 889482 | Positive | Fixed / Fixed target default / PickOne models (CC 42) | Critical | Pass |
| TC-889482-004 | 889482 | Positive | PickOne / Custom default / Custom models (CC 307) | High | Blocked |
| TC-889482-005 | 889482 | Positive | Fixed / Fixed individual default / PickOne models (CC 107) | High | Not run |
| TC-889482-006 | 889482 | Positive | Fixed / Fixed target default / Custom models (CC 38) | High | Pass |
| TC-889482-007 | 889482 | Positive | Custom / Custom default / NotAllowed models (CC 241) | High | Pass |
| TC-889482-008 | 889482 | Positive | PickOne / Fixed managed default / NotAllowed models (CC 200) | High | Not run |
| TC-889482-009 | 889482 | Positive | PickOne / Fixed target date / Fixed models (CC 14) | High | Not run |
| TC-889482-010 | 889482 | Negative | Browser Back and Forward after Edit navigation | Medium | Pass |
| TC-889482-011 | 889482 | Resume | Close and reopen the same QA link | Medium | Not run |

## Cases

For TC-001 through TC-009, use a fresh link for that case. Before walking, verify the GET reports the intended code and flags. If create fails for an unrelated reason, try a listed alternate for that same combination and record both IDs and the reason. On each Review screen, record every Edit button shown; click each one, verify its destination and absence of an error, then return to Review without changing the saved selection. Do not click Submit.

### TC-889482-001 - Fixed / Custom default / NotAllowed models (CC 105)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 105 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 105 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; suppressed sections have no Edit button.

**Actual**
- Reached Review. The only visible Edit button was Plan Default; it opened the expected Plan Default section without an error.

**Result:** Pass
**Evidence:** `evidence/889482-001-review.png`, `evidence/889482-001-edit-destination.png`
**Notes:** Alternate: none supplied.

---

### TC-889482-002 - Fixed / Custom default / Fixed models (CC 196)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 196 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 196 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- Reached Review. The visible Plan Default Edit button opened its expected section without an error.

**Result:** Pass
**Evidence:** `evidence/889482-002-review.png`, `evidence/889482-002-edit-destination.png`
**Notes:** Alternate: CC 197.

---

### TC-889482-003 - Fixed / Fixed target default / PickOne models (CC 42)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC2, AC3 |
| Type | Positive |
| Priority | Critical |
| Command Center row | 42 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match Fixed fund list, Fixed target default, and PickOne model experience.

**Steps**
1. Complete the flow supported by CC 42 and reach Review.
2. Locate the Model Portfolios section and click Edit.
3. Verify the model-selection page opens without an error; return to Review.
4. Click each other Edit button shown and verify its corresponding section; return to Review after each.

**Expected**
- The Model Portfolios Edit button and all other visible Edit buttons route to their corresponding sections without an error. Saved selections remain intact.

**Actual**
- Reached Review. Model Portfolios Edit opened the Pick One model-selection page without an error. IST Back and Save and continue returned to Review with the saved selections intact.

**Result:** Pass
**Evidence:** `evidence/889482-003-review.png`, `evidence/889482-003-model-edit.png`, `evidence/889482-003-edit-destination.png`
**Notes:** Alternate: CC 249.

---

### TC-889482-004 - PickOne / Custom default / Custom models (CC 307)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 307 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 307 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- The created record returned blank command-center/experience flags and no fund list, so the intended experience could not be exercised. Supplied alternatives CC 308, 309, 47, and 55 showed PENDING FILE.

**Result:** Blocked
**Evidence:** No screenshot captured; the returned flags and missing fund list were recorded during execution.
**Notes:** Proposal `261118161140`; investment `3a5c997a-dd35-480d-9379-ea72cfa93645`. Do not treat this malformed record as a test of the Edit route.

---

### TC-889482-005 - Fixed / Fixed individual default / PickOne models (CC 107)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 107 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 107 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- Created the CC 107 record with Cash Balance plan type and selected the 3% ICR model portfolio. The flow stopped at the Cash Balance investment-allocation screen; Review and its Edit buttons were not reached.

**Result:** Not run
**Evidence:** No screenshot captured; execution stopped before Review.
**Notes:** Proposal `261118162259`; investment `1f9e85c2-5ee1-437f-ab34-3eae387d4869`. Allocation was not completed; no Submit was clicked. Alternate: CC 112.

---

### TC-889482-006 - Fixed / Fixed target default / Custom models (CC 38)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 38 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 38 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- Reached Review. Model Portfolios Edit opened its expected model-inclusion section without an error.

**Result:** Pass
**Evidence:** `evidence/889482-006-review.png`, `evidence/889482-006-edit-destination.png`
**Notes:** Proposal `261118161350`; investment `d0abb2d3-4501-40be-b844-0638ce86a753`. Custom model setup showed missing model columns and 0% allocations; this was recorded separately as an observation. Alternates: CC 81, 82, 83, or 246.

---

### TC-889482-007 - Custom / Custom default / NotAllowed models (CC 241)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 241 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 241 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; suppressed sections have no Edit button.

**Actual**
- Reached Review. Fund Lineup, Plan Default, and Designated Investment Account Edit buttons each opened the expected section without an error and returned to Review.

**Result:** Pass
**Evidence:** `evidence/889482-007-review.png`, `evidence/889482-007-edit-fund-lineup.png`, `evidence/889482-007-edit-plan-default.png`, `evidence/889482-007-edit-designated-account.png`
**Notes:** Proposal `261118161733`; investment `8c85a75d-8fb0-40e0-99c9-6bfcb34a9f03`. Alternates: CC 243, 274, 215, or 90.

---

### TC-889482-008 - PickOne / Fixed managed default / NotAllowed models (CC 200)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 200 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 200 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- Not exercised.

**Result:** Not run
**Evidence:** None; not exercised.
**Notes:** Alternates: CC 201, 204, or 205.

---

### TC-889482-009 - PickOne / Fixed target date / Fixed models (CC 14)

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 14 |
| Link | Fresh link, first open |

**Preconditions**
- QA API reachable; fresh link; GET flags match the test combination.

**Steps**
1. Complete the flow supported by CC 14 and reach Review.
2. Click every Edit button that appears, verify the corresponding section opens without an error, and return to Review.

**Expected**
- All visible Edit buttons route to their corresponding sections without an error; saved selections remain intact.

**Actual**
- Not exercised.

**Result:** Not run
**Evidence:** None; not exercised.
**Notes:** Alternates: CC 297, 218, or 219.

---

### TC-889482-010 - Browser Back and Forward after Edit navigation

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC2 |
| Type | Negative |
| Priority | Medium |
| Command Center row | 42 |
| Link | Same link as TC-889482-003; second open |

**Preconditions**
- TC-889482-003 has reached Review; keep the link in memory only.

**Steps**
1. Click Model Portfolios Edit and confirm the model-selection page.
2. Use the IST Back control, then Save and continue (Forward) to return to Review.
3. Exercise browser Back and browser Forward once each; record the actual destination after each action.

**Expected**
- No error prompt or broken route is shown. Returning to Review retains the saved selections; any browser-history behavior is recorded distinctly from the IST Back/Forward controls.

**Actual**
- On CC 42, IST Back and Save and continue returned to Review. Browser Back then returned to the account page; browser Forward returned to Review after the app finished loading. No error appeared and the saved selections remained present.

**Result:** Pass
**Evidence:** No screenshot captured; observed during the CC 42 walkthrough.
**Notes:** Do not click Submit. If browser history exits the tokenized flow, reopen only the same QA link.

---

### TC-889482-011 - Close and reopen the same QA link

| | |
| --- | --- |
| Story / AC | 889482 / AC1, AC2 |
| Type | Resume |
| Priority | Medium |
| Command Center row | 42 |
| Link | Same link as TC-889482-003; intentional second open |

**Preconditions**
- TC-889482-003 reached Review and saved progress on CC 42; keep the URL in memory only.

**Steps**
1. Close or leave the portal page without submitting.
2. Reopen the exact same QA link in the browser.
3. Record the screen/state resumed, verify no error, and use the Model Portfolios Edit button if it is available after resume.
4. Return to Review and stop without Submit.

**Expected**
- The same link resumes the saved investment flow without an error; the Model Portfolios Edit route remains correct where shown.

**Actual**
- Not exercised.

**Result:** Not run
**Evidence:** None; not exercised.
**Notes:** Never copy the tokenized URL into this record or evidence.

## Execution summary

Six cases passed, one was blocked by test data, and four were not run. No Edit-route defect was observed in the cases exercised. This is a partial QA result, not a full-matrix sign-off.

---

## Coverage check

| Acceptance criterion | Cases |
| --- | --- |
| AC1 | TC-889482-001–011 |
| AC2 | TC-889482-003, TC-889482-010, TC-889482-011 |
| AC3 | TC-889482-001–009 |

