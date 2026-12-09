# 888043 - Saved favorite shows the first 10 funds

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-11-13 |
| Tester | Swapnil Patil |
| Status | Testing |
| Overall verdict | **Pass with observations.** The first-load defect was not reproduced. Four cases are Not run, so this is not ready to close. |

This file is the map for story 888043 and its QA task 890089. Nothing in this folder is posted to TFS. Open `890089-qa-testing-saved-favorite-first-10-funds.html`, copy the comment, and paste it yourself.

## 1. Scope

| Id | Type | State | Sprint | Title | Parent | Verdict |
| --- | --- | --- | --- | --- | --- | --- |
| [888043](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/888043) | Product Backlog Item | Committed | Sprint 110 | IST Favorites - only displaying "part" of the fund lineup on the "how would you like to use saved favorite" page | 873254 Maintenance/ Enhancements | Pass with observations |
| [890089](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/890089) | Task | In Progress | Sprint 110 | QA Testing | 888043 | Pass with observations |

What the story is, in one line: on **How would you like to use this saved favorite?**, the Fund Lineup must show the first **10** funds on the first paint. The bug showed **5** funds and the label `1 - of 26`.

What happened: favorite **QA110-A12** has 12 funds. The first paint showed **10** and `1 - 10 of 12`. Page 2 showed `11 - 12 of 12`. Selecting a radio did not change the count.

## 2. Documents in this release

Read them in this order when you come back.

| Order | Document | What you use it for |
| --- | --- | --- |
| 1 | This README | Where to go, what was tested, what to paste |
| 2 | [story-888043.md](story-888043.md) | The four acceptance criteria |
| 3 | [task-890089-qa-testing.md](task-890089-qa-testing.md) | Your task. It has no criteria of its own |
| 4 | [test-plan.md](test-plan.md) | What was in scope |
| 5 | [test-cases.md](test-cases.md) | Steps and the actual result of each case |
| 6 | [observations.md](observations.md) | What else was seen, and what was not run |
| 7 | [890089-qa-testing-saved-favorite-first-10-funds.html](890089-qa-testing-saved-favorite-first-10-funds.html) | The comment you paste onto 890089. Open it and copy. |
| 8 | `source/888043/images/` | The reporter's screenshot and the developer's two screenshots |
| 9 | `evidence/` | Shots from this walk. No portal token |

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 8 |
| Fail | 0 |
| Blocked | 0 |
| Not run | 4 |

Not run: a 3-fund favorite, an 11-fund favorite, a second open of the same link, and remove-then-save. The add to 12 was done.

## 4. Defects and observations

- No defect from the cases that were run.
- O-1. A 12-fund favorite shows `1 - 10 of 12` on the first paint, then `11 - 12 of 12`.
- O-2. A one-page favorite lists every fund and does not show the arrow row. The range text is in the page.
- O-3. Saving a new favorite is the step after forfeiture. Choosing Yes on "update invt12" would have replaced invt12. That was not chosen.
- Detail is in [observations.md](observations.md).

## 5. Test data used

Investment ids and proposal ids only. No portal link.

| Purpose | Command Center code | Proposal id | Investment id | First opened on |
| --- | --- | --- | --- | --- |
| Create QA110-A12, walk to Review, do not Submit | 23 | 261113173458 | 92b7ed9f-fc57-4b21-b7b7-e5394291ccd2 | 2026-11-13, first open, spent |
| First paint of QA110-A12, then invt123 | 23 | 261113174716 | 0822d5c3-48bc-4d5c-919a-a7e5433c97ad | 2026-11-13, first open, spent |

| Favorite | Id | Funds | What it showed |
| --- | --- | --- | --- |
| QA110-A12 | 254 | 12 | First paint `1 - 10 of 12`. Page 2 `11 - 12 of 12`. Created in this run. |
| invt12 | 240 | 10 | All 10 visible. Not overwritten. |
| invt123 | 239 | 5 | All 5 of its own funds. |
| QA110-B11, QA110-C10, QA110-D3 | | | Not created. |

## 6. If you repeat this by hand

1. `.\Start-IstStudio.ps1`. Open http://localhost:5088. The pill says **QA API reachable**.
2. Command center **23**. Plan type `401(k)`. Managed account `None`. **Create QA link**. Confirm the GET says `commandCenterCode` 23.
3. Open the link. **Let's do it**. **Use a saved favorite**. Choose **QA110-A12**. **Save and continue**.
4. On **How would you like to use this saved favorite?**, count the Fund Lineup rows **before** you click a radio or a pager arrow.
5. Pass is 10 rows and `1 - 10 of 12`. Next page is LINIX and LIRIX and `11 - 12 of 12`.
6. Fail is 5 rows, or a label like `1 - of 12`, on that first paint.
7. Stop before **Submit**.

QA110-A12 already exists for `swapnil.patil@ascensus.com` on code 23. You do not have to build it again for a retest of the display. A first-load check still needs a new investment.

To create another favorite: blank lineup, add the funds, answer models, plan default, forfeiture and AFCA, then the save step. If you started from an existing favorite, choose **No** on updating that favorite, then **Yes** on saving a new name.

## 7. Top recommendations

1. Open `890089-qa-testing-saved-favorite-first-10-funds.html`, click Copy comment, and paste it on task 890089. The comment covers the work that passed. The four cases that were not run stay in `test-cases.md`.
2. Do not file a defect for this story from this walk. The reported first-load failure was not seen.
3. Leave invt12 as it is. Use QA110-A12 when you need a favorite with more than 10 funds.

## 8. Open questions

| # | Question | Who can answer | Status |
| --- | --- | --- | --- |
| Q1 | Does QA have to use "EI VRPA Fav", or a specific command center, instead of row 23? | Jodi or Matheus | Open. This run used row 23 and passed there. |
| Q2 | Which click was the old refresh? | The page | Answered. The first paint was already 10. The radio did not change it. |
| Q3 | Do models, plan default, and the designated accounts use the same pager? | Matheus, if a later test needs it | Open. Those sections were filled in. Their pagers were not counted. |

## 9. Sign-off checklist

- [x] Every acceptance criterion maps to at least one test case
- [x] Every story has a positive case and a negative case, or a written reason why not
- [x] All results are actual, not assumed. "Not run" is shown as "Not run"
- [x] No Submit was clicked on Review the plan
- [x] Evidence is saved and tokens are redacted
- [ ] `890089-qa-testing-saved-favorite-first-10-funds.html` is reviewed by the tester before posting
- [ ] You, not the agent, posted the comments and moved the work items
