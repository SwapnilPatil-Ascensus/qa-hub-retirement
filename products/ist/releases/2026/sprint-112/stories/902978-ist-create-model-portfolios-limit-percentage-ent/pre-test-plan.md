# 2026 sprint 112 / 902978-ist-create-model-portfolios-limit-percentage-ent: pre-test plan and baseline

Written at the start of the sprint, before the build lands. Reviewed in the test review meeting (`test-review-meeting.md`). Nothing in this file is a test result.

Story: 902978  |  QA task: {{TASK_ID}}  |  Sprint: 112  |  Date: 2026-12-08

## 1. What the story says (in my own words, 3 lines)

-
-
-

## 2. What the story does not say (questions for the meeting)

| # | Question | Who answers | Answer |
| --- | --- | --- | --- |
| 1 | | Julie / Erik / developer | |

Always ask these four:
- If a user goes Back and changes an earlier answer, what should happen to the old data?
- Is there a screen or card that becomes useless or empty because of this change? Should it be removed?
- Which command center rows or shapes does it touch? (list below)
- Does Figma show this change? If not, what is the reference?

## 3. Screens and cards the change can touch

Tick from `Docs/REGRESSION-SCREENS.md`.

- [ ] Landing  - [ ] Setup (blank or favorite)  - [ ] Fund lineup  - [ ] Models question  - [ ] Model grid / Pick One set
- [ ] Plan default  - [ ] Target date series  - [ ] Forfeiture and AFCA  - [ ] Save favorite
- [ ] Review: Fund Lineup  - [ ] Review: Model Portfolios  - [ ] Review: Plan Default  - [ ] Review: Designated accounts  - [ ] Review: Transfer details
- [ ] Download a copy (PDF)  - [ ] Takeover screens

## 4. Shapes to test

From `Docs/scenarios/combos/PAIRWISE-SET.md` and `REVIEW-COMBOS.md`.

| Shape | CC | Why this one | Startup | Takeover | Payload saved? |
| --- | --- | --- | --- | --- | --- |
| R07 | 23 | Baseline, everything Custom | | | M1 / C23 |
| | | Positive: has the feature | | | |
| | | Negative: does not have the feature | | | |

Smoke shapes (always): CC 14, CC 23, CC 107.

## 5. Baseline: what it does today (before the change)

Walk the shapes above on the current QA build and save a full-page screenshot of each screen and each Review card.

| Screen / card | Baseline image (path in `evidence/baseline/`) | Matches Figma frame? | Notes |
| --- | --- | --- | --- |
| | | | |

## 6. Navigation moves for this change

From `Docs/REGRESSION-NAV-MATRIX.md`. Always add NAV-15, NAV-20, NAV-21.

| NAV id | Why it applies | Shape |
| --- | --- | --- |
| | | |

## 7. Level of testing

- [ ] Sanity only (the change does not touch a screen upstream of Review)
- [ ] Sanity + Core regression (it does)
- [ ] Full regression (structure change)
- [ ] Exploratory charter needed: yes / no

## 8. Test data and links

Business name pattern: `QA SWP <story id> <shape>`. A new proposal id for each link. Payload files and Swagger links go in `00-links-and-criteria.md`. No tokens, no real SSN.

## 9. Estimate

| Part | Minutes |
| --- | --- |
| Make links | |
| Story cases | |
| Regression | |
| Evidence and report | |
| Total | |

