# Observations - 888043 saved favorite first 10 funds

Everything here is from something that was run or read. Mark anything else as "unverified".

## 1. Defects (candidates for the tester to file)

The agent drafts. The tester files in TFS. Nothing here is filed automatically.

| Id | Story | Severity | Title | Steps (case id) | Expected | Actual | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| | | | None from the cases that were run. | | | | |

The reported failure (5 rows and `1 - of 26` on the first paint) was not seen.

## 2. Observations

| Id | Story | Observation | Why it matters | Evidence |
| --- | --- | --- | --- | --- |
| O-1 | 888043 | When the favorite has more funds than one page, the range label is visible. QA110-A12 showed `1 - 10 of 12`, then `11 - 12 of 12`. | This is the fix the story describes. | `evidence/888043-001-first-load.png`, `evidence/888043-002-page-2.png` |
| O-2 | 888043 | When every fund fits on one page, the arrow row is not shown. invt12 (10) showed all 10 rows. The text `1 - 10 of 10` was in the page and not painted. invt123 (5) showed all 5, with `1 - 5 of 5` in the page and not painted. | A one-page favorite does not look like the developer's two-page screenshot. The count of rows was still right. | `evidence/888043-invt12-lineup.png` |
| O-3 | 888043 | Saving a favorite is not on the lineup page. After forfeiture, the step asks whether to update the favorite you started from. No keeps that favorite. A second question asks whether to save a new name. | Editing invt12 and choosing Yes would have replaced invt12. No was chosen. invt12 still has 10 tickers. | GET after the save |
| O-4 | 888043 | The lineup builder has its own page-size control: 10, 25, or 50. That is not the favorite-summary pager. | A test that only changes "Funds per page" on Build a fund lineup does not test this story. | Seen on the lineup screen |
| O-5 | 888043 | The same preview pager appears on the save-new-favorite step, before the name is saved. It showed `11 - 12 of 12` for LINIX and LIRIX. | The component is shared with the story page. It is not a second story. | `evidence/888043-preview-page2.png` |
| O-6 | 888043 | Captured shots show a dark content area. The fund rows and the range label were still readable. The reporter's TFS screenshot is a light page. | Unverified as a product defect. It may be this browser's capture. Do not file it from these shots alone. | `evidence/888043-001-first-load.png` |

## 3. Recommendations

| Id | Recommendation | Reason | Suggested owner | Effort guess |
| --- | --- | --- | --- | --- |
| R-1 | Paste the 890089 comment as a pass of the first-load defect. Do not mark the task ready to close until you accept the four cases that were not run, or you run them. | AC1 through AC4 passed on the paths that were walked. A 3-fund favorite, an 11-fund favorite, a remove, and a second open were not run. | QA | S |
| R-2 | If a one-page favorite must show `1 - N of N` on screen, ask Matheus. The text is in the page today and the arrows are hidden. | The bug screenshot showed a visible broken label. The fix screenshots are two-page favorites. | Dev | S |
| R-3 | Keep invt12. It was not overwritten. QA110-A12 (id 254) is the new 12-fund favorite for this advisor on code 23. | A later test can reopen QA110-A12 without building the lineup again. | QA | S |

## 4. Test coverage gaps

| Area | Why not covered | Risk of leaving it |
| --- | --- | --- |
| A favorite with 3 funds | Not created. Building one means another full walk to the save step. | Low for this defect. A 5-fund favorite showed all 5. The bug needs more than 10 funds. |
| A favorite with 11 funds | Not created. The 12-fund favorite already puts two funds on page 2. | Low. The "one fund on page 2" shape was not seen. |
| Remove a fund and save the favorite again | Add was done. Remove was not. | Low for the display bug. The lineup count did follow the two adds. |
| Second open of the same link | The link was not closed and opened again. | Low. The first paint was already 10, before any click. A second open could still differ. It was not checked. |
| Use this favorite with no changes | Not clicked. Make edits did open the lineup. | Low for this story. The next screen after the lineup was the model question. |
| The original favorite "EI VRPA Fav" | It is not on this advisor's list. | Medium only if the fix was limited to one product. Code 23 used the same page and the same pager. |
| Submit | Out of scope. | None. Review was reached on the first investment and Submit was not clicked. |

## 5. Automation candidates

| Case | Why it is a good candidate | Needs |
| --- | --- | --- |
| TC-888043-001 and TC-888043-002 | The check is a count and a label, and QA110-A12 now exists. | A new investment per first open, then the favorite page, before any radio click. |

## 6. Questions raised

| # | Question | Status |
| --- | --- | --- |
| Q1 | Must QA use "EI VRPA Fav" or another command center? | Still open. This run used command center 23. |
| Q2 | Which click was the old refresh? | Answered for this build. The first paint was already 10. Selecting the radio did not change the count. |
| Q3 | Do the other sections page the same way? | Plan Default, models, and the designated accounts were on the page. Their values were filled in. Their pagers were not counted. Unverified. |
