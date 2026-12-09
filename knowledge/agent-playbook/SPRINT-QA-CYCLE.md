# Sprint QA cycle (IST and DOE)

The routine for every sprint. Swapnil Patil's rule: plan first, review the plan with the business, then test, then regress. The same shape for IST, DOE (Group 1, 2, 2.2) and LogRocket. QA only. Never update TFS. Nothing here opens PRO.

Where the records go: IST in `ISTAppAutomation`, DOE in `doe-qa-automation`, LogRocket in `logPocket_Automation` (see `../WHERE-WORK-GOES.md`).

## The cycle

```mermaid
flowchart TD
  A["Sprint starts. Stories arrive"] --> B["1 PRE-TEST<br>read story and QA task,<br>open design, record the baseline"]
  B --> C["2 PLAN<br>test plan, test cases,<br>shapes, regression level"]
  C --> D["3 TEST REVIEW MEETING<br>business and developer<br>correct the expected results"]
  D --> E["4 Story ready for test"]
  E --> F["5 TEST<br>story cases and Sanity"]
  F --> G["6 REGRESSION<br>Core, plus Back and change moves<br>for what changed"]
  G --> H["7 REPORT<br>story report and draft comment"]
  H --> I["8 RELEASE<br>Smoke on QA,<br>then Production checkout"]
  I --> J["9 LEARN<br>every break becomes a new<br>regression row"]
```

## Step by step

| # | Step | What you produce | Where |
| --- | --- | --- | --- |
| 1 | **Pre-test.** Read the story, the QA task, the discussion, the images. Open the matching design frame. Walk the current build on the shapes the story touches and take baseline screenshots | `pre-test-plan.md` with baseline images | The story folder in the product repo |
| 2 | **Plan.** Fill the test plan and the test cases. Pick the level (Smoke, Sanity, Core, Full) and any Exploratory charter. Choose positive and negative shapes. List the navigation moves | `test-plan.md`, `test-cases.md`, `00-links-and-criteria.md` | Same folder |
| 3 | **Test review meeting.** 30 minutes. Swapnil walks the plan. Julie (business) and Erik correct expected results. A developer says what else the change touches. Record decisions and actions | `test-review-meeting.md` | Same folder |
| 4 | **Ready for test.** The plan is updated with the answers. Anything unresolved is a written question, not a guess | `questions-and-concerns.md` | Same folder |
| 5 | **Test.** Run the story cases. Run Sanity | `test-cases.md` results, `evidence/` | Same folder |
| 6 | **Regression.** Run the level the plan set, then the Back, change, Forward moves for what changed | `regression-checklist.md` | Same folder |
| 7 | **Report.** Build the HTML report. Draft the TFS comment. Swapnil pastes it | `story-report.html`, comment `.html` | Same folder |
| 8 | **Release.** Smoke on QA after the deploy. For DOE, the Production checkout agent runs on release day. For IST, Smoke after the Production release too (Swapnil runs Production himself) | Release note in the story folder | Same folder |
| 9 | **Learn.** Any break, in QA or Production, becomes a row in the regression list with the date and the story number | New NAV or shape row | `Docs\REGRESSION-NAV-MATRIX.md` (IST), `design\03-manual-test-cases` (DOE) |

## The levels (what to call them, when to run them)

| Level | Time | Runs | Trigger |
| --- | --- | --- | --- |
| **Smoke** | 15 min | 3 shapes straight to the last screen | Every QA deploy. Right after a Production release |
| **Sanity** | 45 to 60 min | Smoke, the story, the moves it touches | Every story |
| **Core regression** | Half a day | The 10 most valuable shapes and key Back moves | Every release |
| **Full regression** | 2 days by hand, overnight when automated | All shapes, every move | Big release, quarter end, structure change |
| **Exploratory** | 60 to 90 min | A charter, free play | Once a sprint, after a Production break |

IST detail: `ISTAppAutomation\Docs\IST-REGRESSION-STRATEGY.md`. DOE (proposed, to agree with Swapnil and Anitha) uses the same levels with partners and groups in place of shapes: Smoke is Group 1 Ameriprise and Group 2.2 through the Sales Portal to the confirmation screen; Core adds Pershing, J.P. Morgan, Ascensus Daily LC and Fee Based, State Farm and BAML; Full adds ShareBuilder and the dashboard.

## Naming the test types in the repos

| Type | Folder or file | Tag in test cases |
| --- | --- | --- |
| Smoke | `Docs\scenarios\combos\PAIRWISE-SET.md` first 3 | `[SMOKE]` |
| Sanity | per story `test-cases.md` | `[SANITY]` |
| Regression | `PAIRWISE-SET.md` plus `REGRESSION-NAV-MATRIX.md` | `[REG-CORE]`, `[REG-FULL]` |
| Navigation ("monkey") | `REGRESSION-NAV-MATRIX.md` | `[NAV-nn]` |
| Exploratory | charter in the story folder | `[EXPL]` |

## Rules that do not change

- Expected results are written before the test, and reviewed with the business.
- "Not run" stays "Not run".
- If Figma and the build disagree, write both facts. Erik or the designer decides.
- If a card or a screen is empty and cannot be edited, raise it as a question: should it be there at all?
- No Submit on IST Review. No PRO from the agent. No TFS writes. No tokens, passwords, one-time codes or real SSNs in a file.
