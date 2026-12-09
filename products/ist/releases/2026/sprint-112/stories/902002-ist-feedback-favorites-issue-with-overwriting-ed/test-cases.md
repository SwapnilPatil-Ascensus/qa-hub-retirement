# Test cases - 2026 sprint 112 / 902002

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`.  
Updated **2026-12-08** after task 902595 (AC4 control + non-elig).

## Summary

| Id | Story / task | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| TC-902002-001 | 902002 / 902307 | Resume | Second open after favorite edits skips Use Saved Favorite | High | Pass |
| TC-902002-002 | 902002 / 902307 | Positive | Fund lineup edits preserved on reopen (10 funds) | High | Pass |
| TC-902002-003 | 902002 / 902307 | Positive | First open still offers favorite path | High | Pass |
| TC-902002-004 | 902002 / 902595 | Boundary | Use favorite with no changes → reopen still offers favorites | Medium | **Pass** |
| TC-902002-005 | 902002 | Regression | Walk reaches Review; Submit not clicked | Medium | Pass |
| TC-902595-A | 902595 | Positive | No-changes reopen still shows blank vs favorite | High | Pass |
| TC-902595-B | 902595 | Positive | Same investment before exception still allows favorites | Medium | Pass |
| TC-902595-C | 902595 | Positive | After exception fund, reopen skips favorite selection | High | Pass |
| TC-902595-D | 902595 | Regression | Edit-path skip still Pass (902307) | Medium | Pass |

## Cases

### TC-902002-001 - Second open skips Use Saved Favorite

| | |
| --- | --- |
| Story / AC | 902002 / AC1, AC3 |
| Type | Resume |
| Priority | High |
| Command Center row | 23 |
| Link | investment `5ece3e3b-dcc8-4c05-bbc4-5e9e428e3d0b` (proposal `261207141103`) |

**Preconditions**
- Favorite applied on first open; fund lineup edited; progress saved past lineup.

**Steps**
1. Close / reopen the same investment (loadingpage → landing).
2. Click Let's do it.
3. Observe next route and page text.

**Expected**
- No "Use a Saved Favorite" / "Start with a blank fund list".
- Lands on fund lineup (or equivalent post-favorite step).

**Actual**
- Reopen showed landing only. After Let's do it, route was `istfundlineupopenarc`. No favorite-choice text. Confirmed again on a third open in the same session.

**Result:** Pass  
**Evidence:** `evidence/01-second-open-landing-only.png`, `evidence/01b-second-open-skips-to-fund-lineup.png`

---

### TC-902002-002 - Edits preserved on reopen

| | |
| --- | --- |
| Story / AC | 902002 / AC1 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |

**Expected**
- Fund lineup still shows the edited funds (not blank / not overwritten by a re-applied favorite).

**Actual**
- Fund lineup showed **10 funds added** (BlackRock LifePath Index series LIYIX…LINIX) after the skip.

**Result:** Pass  
**Evidence:** `evidence/01b-second-open-skips-to-fund-lineup.png`

---

### TC-902002-003 - First open still shows favorite choice

| | |
| --- | --- |
| Story / AC | 902002 / AC2 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |

**Actual**
- First open of this CC23 walk presented the favorite application path before fund lineup edits (invt12 / Use Favorite flow). Story skip only applied after edits on later opens. Reconfirmed on 902595 first open.

**Result:** Pass  
**Evidence:** Walk notes; 902595 first-open path to invt12.

---

### TC-902002-004 - Use favorite with no changes (control)

| | |
| --- | --- |
| Story / AC | 902002 / AC4 · task 902595 |
| Type | Boundary |
| Priority | Medium |
| Investment | `e6e1576e-65fd-4106-a9bf-13b7dbbc71f3` (proposal `261208145056`) |

**Steps**
1. Use saved favorite → **Use this favorite with no changes** → continue to Review; no Submit.
2. Reopen → Let's do it.

**Expected**
- Favorite vs blank choice **still shown**.

**Actual**
- Reopen showed *How would you like to set up your fund lineup…* with blank list + Use a saved favorite (invt12 selectable).

**Result:** Pass (was Not run on 2026-12-07)  
**Evidence:** `evidence/902595-A1-review-after-no-changes.png`, `evidence/902595-A2-reopen-favorite-choice-still-shown.png`

---

### TC-902002-005 - Review without Submit

| | |
| --- | --- |
| Story / AC | Standing IST rule |
| Type | Regression |
| Priority | Medium |

**Actual**
- 902307 and 902595 both reached `istreview` ("Review the plan"). Submit was not clicked.

**Result:** Pass  
**Evidence:** `evidence/04-review-stop-before-submit.png`, `evidence/902595-A1-review-after-no-changes.png`

---

### TC-902595-A / B - No-changes reopen still allows favorites

Same setup as TC-902002-004. Case B = same investment before exception fund.  
**Result:** Pass  
**Evidence:** `evidence/902595-A2-…`

---

### TC-902595-C - Exception fund skips favorites

| | |
| --- | --- |
| Task | 902595 |
| Type | Positive |
| Investment | `e6e1576e-65fd-4106-a9bf-13b7dbbc71f3` |

**Steps**
1. After Case A/B, add non-eligible fund (`XXXXX` / QA Exception Fund X / Active) via Dashboard or `PUT …/noneligiblefunds`.
2. Reopen → Let's do it.

**Expected**
- Favorite selection skipped; fund lineup shown; exception present.

**Actual**
- Route `istfundlineupopenarc`; no Use Saved Favorite text; 11 funds; XXXXX on page 2 of 2.

**Result:** Pass  
**Evidence:** `evidence/902595-C1-…`, `evidence/902595-C2-…`

---

### TC-902595-D - Edit-path regression

Covered by TC-902002-001 on 2026-12-07. Not re-walked 2026-12-08.  
**Result:** Pass (prior)

---

## Coverage check

| Acceptance / behaviour | Cases |
| --- | --- |
| AC1 edits → skip | TC-902002-001, TC-902002-002 |
| AC2 first open offers favorites | TC-902002-003 |
| AC3 skip after edits | TC-902002-001 |
| AC4 no-changes does not skip | TC-902002-004, TC-902595-A/B |
| Exception fund → skip | TC-902595-C |
| No Submit | TC-902002-005 |
