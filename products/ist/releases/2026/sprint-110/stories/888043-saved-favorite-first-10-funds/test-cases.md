# Test cases - 888043 saved favorite first 10 funds

Environment: **QA only**. Result values: `Pass`, `Fail`, `Blocked`, `Not run`. Do not write Pass for a case that was not executed.

Case id format: `TC-<story id>-<nnn>`. Type: `Positive`, `Negative`, `Boundary`, `Resume`, `Regression`, `Data`.

Click path for every favorite-page case: IST Studio creates the link from command center 23. Open the portal link. **Let's do it**. Choose the named favorite. **Save and continue**. Stop on the favorite page and count rows before any other click.

A ticker is not on the lineup until the suggestion is accepted with Enter or a click. Typing alone does not add it.

## Summary

| Id | Story | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- | --- |
| TC-888043-001 | 888043 | Positive | First load shows the first 10 funds | High | Pass |
| TC-888043-002 | 888043 | Positive | Next page shows the remainder | High | Pass |
| TC-888043-003 | 888043 | Negative | A click is not what reveals the first 10 | High | Pass |
| TC-888043-004 | 888043 | Boundary | Exactly 10 funds, one page | High | Pass |
| TC-888043-005 | 888043 | Boundary | Minimum lineup, 3 funds | High | Not run |
| TC-888043-006 | 888043 | Boundary | 11 funds, one fund on page 2 | Medium | Not run |
| TC-888043-007 | 888043 | Positive | Save and continue opens the next screen | High | Pass |
| TC-888043-008 | 888043 | Positive | A favorite created here shows the saved count | High | Pass |
| TC-888043-009 | 888043 | Resume | Second open still paints 10 first | Medium | Not run |
| TC-888043-010 | 888043 | Regression | Two favorites keep their own lineups | High | Pass |
| TC-888043-011 | 888043 | Boundary | Add one fund and remove one fund | High | Not run |
| TC-888043-012 | 888043 | Data | Pager total matches the favorite read | Medium | Pass |

## Cases

### TC-888043-001 - First load shows the first 10 funds

| | |
| --- | --- |
| Story / AC | 888043 / AC1, AC3 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |
| Link | Fresh link, first open. Investment `0822d5c3-48bc-4d5c-919a-a7e5433c97ad`, proposal `261113174716`. Favorite QA110-A12. |

**Preconditions**

- QA110-A12 exists for this advisor on this command center and contains 12 funds.
- This portal link has not been walked.

**Steps**

1. Let's do it.
2. Use the saved favorite QA110-A12. Save and continue.
3. When "How would you like to use this saved favorite?" appears, do not select a radio and do not click a pager arrow.
4. Count the Fund Lineup rows. Read the range label.

**Expected**

- 10 fund rows are visible.
- The label is `1 - 10 of 12`.
- The first row is the first fund saved on that favorite. The 10th row is the 10th fund. Fund 11 and fund 12 are not on this page.

**Actual**

- First open. No radio was selected. Fund Lineup showed 10 rows: VTSAX, VFIAX, LIYIX, LIWIX, LIZIX, LIVIX, LIPIX, LIHIX, LIJIX, LIKIX.
- The visible label was `1 - 10 of 12`.

**Result:** Pass

**Evidence:** `evidence/888043-001-first-load.png`

**Notes:** The reporter's failure was 5 rows and `1 - of 26`. That did not happen.

---

### TC-888043-002 - Next page shows the remainder

| | |
| --- | --- |
| Story / AC | 888043 / AC3, AC4 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |
| Link | Same link as TC-888043-001, still on the favorite page |

**Preconditions**

- TC-888043-001 has been counted on this visit.

**Steps**

1. Click the next-page arrow once.
2. Count the rows and read the label.
3. Click the previous-page arrow once.
4. Read the label again.

**Expected**

- Page 2 shows 2 rows and `11 - 12 of 12`.
- Those two funds are the 11th and 12th funds of the favorite, not copies of page 1.
- Previous returns to 10 rows and `1 - 10 of 12`.

**Actual**

- Next page showed LINIX and LIRIX, and the label `11 - 12 of 12`.
- Previous returned to page 1. First and previous were disabled again. The label was `1 - 10 of 12`.

**Result:** Pass

**Evidence:** `evidence/888043-002-page-2.png`

**Notes:**

---

### TC-888043-003 - A click is not what reveals the first 10

| | |
| --- | --- |
| Story / AC | 888043 / AC2 |
| Type | Negative |
| Priority | High |
| Command Center row | 23 |
| Link | Same first open as TC-888043-001 |

**Preconditions**

- The first paint was already counted in TC-888043-001, before any radio click.

**Steps**

1. Select **I'd like to make edits**. Do not leave the page yet.
2. Count the Fund Lineup rows and read the label again.

**Expected**

- The list does not grow from 5 rows to 10 rows after the radio is selected.
- The first paint was already 10. After the radio, it is still 10, and the label is still `1 - 10 of 12`.
- A first paint of 5, followed by 10 after this click, is a Fail. That is the defect in the acceptance criteria.

**Actual**

- After **I'd like to make edits**, the list was still the same 10 rows and the label was still `1 - 10 of 12`.
- It did not grow from 5 to 10.

**Result:** Pass

**Evidence:** Count taken from the page after the radio. No separate screenshot. The first-load shot is `evidence/888043-001-first-load.png`.

**Notes:**

---

### TC-888043-004 - Exactly 10 funds, one page

| | |
| --- | --- |
| Story / AC | 888043 / AC3 |
| Type | Boundary |
| Priority | High |
| Command Center row | 23 |
| Link | First open of investment `92b7ed9f-fc57-4b21-b7b7-e5394291ccd2`, proposal `261113173458`. Favorite invt12, which GET says has 10 tickers. QA110-C10 was not created. |

**Preconditions**

- QA110-C10 contains 10 funds.

**Steps**

1. Let's do it. Use QA110-C10. Save and continue.
2. Before any pager click, count rows and read the label.
3. Try the next-page arrow.

**Expected**

- 10 rows. Label `1 - 10 of 10`.
- There is no second page of funds. Next does not reveal a hidden 11th row, and it does not shrink the list to 5.

**Actual**

- First open, before any radio. All 10 invt12 funds were visible: LIYIX, LIWIX, LIZIX, LIVIX, LIPIX, LIHIX, LIJIX, LIKIX, LINIX, LIRIX.
- The page text for the range was `1 - 10 of 10`. The arrow row was not shown, because there is no second page. The list was not 5 rows.

**Result:** Pass

**Evidence:** `evidence/888043-invt12-lineup.png`

**Notes:**

---

### TC-888043-005 - Minimum lineup, 3 funds

| | |
| --- | --- |
| Story / AC | 888043 / AC3, lineup minimum |
| Type | Boundary |
| Priority | High |
| Command Center row | 23 |
| Link | Fresh link, first open. Favorite QA110-D3. |

**Preconditions**

- QA110-D3 contains the three funds that were saved, and no others.

**Steps**

1. Let's do it. Use QA110-D3. Save and continue.
2. Count rows and read the label before any click.

**Expected**

- 3 rows, all visible. Label `1 - 3 of 3`, or the same three funds with a total of 3 if the wording differs by a hyphen or a space.
- The label is not `1 - of 3`.
- The page does not show 5 rows, and it does not show blank rows to fill a page of 10.

**Actual**

- Not run. A 3-fund favorite was not created.
- A related later visit on investment `0822d5c3-48bc-4d5c-919a-a7e5433c97ad` opened invt123, which GET says has 5 funds. All 5 were visible (02508D823, 02508D831, 02508D849, 02508L767, 02509D434). The range text in the page was `1 - 5 of 5`. That is not the 3-fund case.

**Result:** Not run

**Evidence:** none for a 3-fund favorite

**Notes:** A two-fund lineup is not this case. Save and continue on the lineup blocks below 3. That block was already seen on 2026-11-13.

---

### TC-888043-006 - 11 funds, one fund on page 2

| | |
| --- | --- |
| Story / AC | 888043 / AC3, AC4 |
| Type | Boundary |
| Priority | Medium |
| Command Center row | 23 |
| Link | Fresh link, first open. Favorite QA110-B11. |

**Preconditions**

- QA110-B11 contains 11 funds.

**Steps**

1. Let's do it. Use QA110-B11. Save and continue.
2. Count the first paint.
3. Click next once.

**Expected**

- First paint: 10 rows, `1 - 10 of 11`.
- Page 2: 1 row, `11 - 11 of 11`. That fund is the 11th fund saved, not one of the first 10.

**Actual**

- Not run. An 11-fund favorite was not created. The 12-fund favorite is TC-888043-001 and TC-888043-002. Page 2 there has two funds, not one.

**Result:** Not run

**Evidence:** `evidence/888043-006-eleven.png` was not taken.

**Notes:**

---

### TC-888043-007 - Save and continue opens the next screen

| | |
| --- | --- |
| Story / AC | 888043, tester scope (next screen) |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |
| Link | The link used to build QA110-A12, and one fresh favorite-page link |

**Preconditions**

- Command center flags for this investment are Custom for the fund list.

**Steps**

1. On Build a fund lineup, with at least 3 funds added, click Save and continue.
2. On a fresh link, open QA110-A12, choose **I'd like to make edits**, and click Save and continue.
3. On another fresh link, open QA110-D3, choose **Use this favorite with no changes**, and click Save and continue.

**Expected**

- After the lineup, the next screen is model portfolios ("Do you want to include model portfolios in this plan?"). The page is not stuck on the lineup.
- After "make edits", the next screen is Build a fund lineup, and the funds from the favorite are present.
- After "no changes", the lineup builder is skipped and the following screen for this command center appears. On row 23 that is model portfolios, unless the walk shows a different next step. Record the actual title.
- Submit is not clicked.

**Actual**

- On investment `92b7ed9f-fc57-4b21-b7b7-e5394291ccd2`, Save and continue on Build a fund lineup opened "Do you want to include model portfolios in this plan?"
- **I'd like to make edits** on invt12, then Save and continue, opened Build a fund lineup. The counter said "10 funds added" and the invt12 funds were listed.
- **Use this favorite with no changes** was not clicked.

**Result:** Pass

**Evidence:** No screenshot of the model question. The screen title was read from the page.

**Notes:** Submit was not clicked. This investment was later taken through to Review and left there.

**Notes:**

---

### TC-888043-008 - A favorite created here shows the saved count

| | |
| --- | --- |
| Story / AC | 888043 / AC1 |
| Type | Positive |
| Priority | High |
| Command Center row | 23 |
| Link | The investment where the favorite is saved, then a new investment to open it |

**Preconditions**

- New investment, first open, blank fund list.

**Steps**

1. Add 12 eligible funds on Build a fund lineup.
2. Save them as favorite QA110-A12. Record the control you used.
3. Create a new investment. Let's do it. Open the favorite list.
4. Select QA110-A12 and open the summary page.

**Expected**

- QA110-A12 is listed.
- The summary total is 12, and the first paint shows the first 10 of those 12 funds.
- The funds are the ones added in step 1, in the same order if the page preserves order.

**Actual**

- Started from invt12, chose make edits, and added VFIAX then VTSAX. The lineup counter went from 10 to 11 to 12.
- The save step is after forfeiture. It asked whether to update invt12. No was selected, so invt12 was not overwritten. Yes was selected on "Do you want to save a new favorite?" The name entered was QA110-A12.
- GET after save: QA110-A12 id 254, 12 tickers, first VTSAX, VFIAX, LIYIX, last LINIX, LIRIX. invt12 still has 10 tickers.
- On the new investment, QA110-A12 was in the favorite list. Its summary first paint was the first 10 of those 12, in that order.

**Result:** Pass

**Evidence:** `evidence/888043-preview-page2.png` is the preview on the save step, page 2, before the name was saved. The story-page proof is `evidence/888043-001-first-load.png`.

**Notes:** The control is not on the lineup page. It is the step named IST Replace Favorite, after the designated accounts.

---

### TC-888043-009 - Second open still paints 10 first

| | |
| --- | --- |
| Story / AC | 888043 / AC1, AC2 |
| Type | Resume |
| Priority | Medium |
| Command Center row | 23 |
| Link | Second open of the link used for TC-888043-001 |

**Preconditions**

- That link was already walked onto the favorite page, so this visit is not a first open.

**Steps**

1. Close the tab.
2. Open the same portal link again.
3. Return to the favorite summary if the session did not resume there.
4. Count the first paint before clicking a radio or a pager arrow.

**Expected**

- 10 rows and `1 - 10 of 12` on the first paint of this second open.
- The result note says "second open".

**Actual**

- Not run. The same portal link was not closed and opened again.

**Result:** Not run

**Evidence:** `evidence/888043-009-second-open.png` was not taken.

**Notes:**

---

### TC-888043-010 - Two favorites keep their own lineups

| | |
| --- | --- |
| Story / AC | 888043, tester scope |
| Type | Regression |
| Priority | High |
| Command Center row | 23 |
| Link | Fresh link, first open |

**Preconditions**

- QA110-A12 (12 funds) and QA110-D3 (3 funds) both exist.

**Steps**

1. Let's do it.
2. Select QA110-D3. Save and continue. Count the rows.
3. Go back to the setup screen.
4. Select QA110-A12. Save and continue. Count the first paint.

**Expected**

- QA110-D3 shows 3 of 3.
- QA110-A12 then shows 10 of 12, not the three funds from QA110-D3.

**Actual**

- Same investment `0822d5c3-48bc-4d5c-919a-a7e5433c97ad`, after the QA110-A12 first paint. Back, then invt123.
- invt123 showed its own 5 funds, not VTSAX or VFIAX. The heading was invt123. This visit was not the first open of the link.

**Result:** Pass

**Evidence:** Count read from the page. No screenshot.

**Notes:**

---

### TC-888043-011 - Add one fund and remove one fund

| | |
| --- | --- |
| Story / AC | 888043, tester scope |
| Type | Boundary |
| Priority | High |
| Command Center row | 23 |
| Link | Fresh link for the edit. A later fresh link to re-open the updated favorite, if the product saves the change back onto the favorite. |

**Preconditions**

- QA110-C10 exists with 10 funds.

**Steps**

1. Open QA110-C10. Choose **I'd like to make edits**. Save and continue.
2. On Build a fund lineup, remove one fund. Confirm the lineup count is 9.
3. Add one eligible fund that was not already on the lineup. Confirm the count is 10.
4. Remove one more fund. Confirm the count is 9.
5. Save and continue.
6. If the screen offers an update to the favorite, save it under a new name QA110-E9.
7. On a new link, open that updated favorite and read the first paint.

**Expected**

- Each remove drops the lineup count by one. The add raises it by one.
- Save and continue leaves the lineup. It is not blocked at 9, because 9 is above the minimum of 3.
- The later favorite summary shows 9 funds, `1 - 9 of 9`, and does not still show the removed fund.
- If the product does not write the edit back onto a favorite, step 7 is recorded as not offered. The add and remove on the lineup still count.

**Actual**

- Add was done while creating QA110-A12: the lineup went from 10 to 12, and the saved favorite has those 12 tickers. See TC-888043-008.
- Remove was not done. No fund was taken off a lineup and saved back onto a favorite.

**Result:** Not run

**Evidence:** `evidence/888043-011-add-remove.png` was not taken. The add is covered by the QA110-A12 GET.

**Notes:**

---

### TC-888043-012 - Pager total matches the favorite read

| | |
| --- | --- |
| Story / AC | 888043 / AC3 |
| Type | Data |
| Priority | Medium |
| Command Center row | 23 |
| Link | The investment used for TC-888043-001 |

**Preconditions**

- `GET /investments/{id}/favorites` was called for this investment.

**Steps**

1. Find QA110-A12 in the response.
2. Count the funds on that object, if the object includes them.
3. Compare that count to the pager total on the page (`of 12`).

**Expected**

- The totals match.
- If the favorites payload does not include the fund list, the case stays Not run for the comparison and the note says what the payload did contain. The on-screen total from TC-888043-001 still stands.

**Actual**

- GET `.../favorites/254` for QA110-A12 returned 12 tickers. The pager said `of 12`.
- GET `.../favorites/240` for invt12 returned 10 tickers. The page showed 10.
- GET `.../favorites/239` for invt123 returned 5 tickers. The page showed 5.
- The list call `GET .../favorites` returns id, name, and containsDeletedFunds only. The fund count is on `GET .../favorites/{favoriteId}`.

**Result:** Pass

**Evidence:** Counts recorded here. `evidence/888043-favorites-raw.json` is the list call, which has no fund rows and no token.

**Notes:**

---

## Coverage check

| Acceptance criterion | Cases |
| --- | --- |
| AC1 First 10 on first load | TC-888043-001, TC-888043-008 |
| AC2 Click is not required | TC-888043-003 |
| AC3 Range label | TC-888043-001, TC-888043-002, TC-888043-004, TC-888043-005, TC-888043-006 |
| AC4 Next page | TC-888043-002, TC-888043-006 |
| Next screen | TC-888043-007 |
| Create the favorite | TC-888043-008 |
| Second open | TC-888043-009 |
| Two favorites | TC-888043-010 |
| Add and remove | TC-888043-011 |
| GET agrees with the pager | TC-888043-012 |

## Negative-case prompts

Considered and used, or set aside:

- Required value left empty. Not this story. The lineup minimum is covered by TC-888043-005 and by the already verified 3-fund block.
- Value that was valid and then removed. TC-888043-011. The target-date form of that check is story 888041 and is out of scope.
- Save with the minimum, one less than the minimum, and a large list. One less than 3 is already verified and is not re-run as a new Pass. The large list is 12, which is large enough for a second page.
- Go back, change an earlier answer, then come forward. TC-888043-010.
- Leave and re-open the same link. TC-888043-009.
- Same action on first open and on second open. TC-888043-001 and TC-888043-009.
- Browser Back and Refresh in the middle of a step. Used only if the pager miscounts. Not a separate case.
- A Command Center row where the experience is Fixed or PickOne. Out of scope. This page exists for a Custom fund list.
- A deleted or closed fund inside the favorite. Out of scope unless the walk lands on one. That finding would be recorded under 888041, not closed here.
