# IST story workflow (do this for every story)

QA only. Never update TFS. Never Submit on Review unless Swapnil says to finish that investment. Never write a portal token, password, OTP or real SSN in a file.

This is the one list. The skills `ist-qa` and `ist-release` point here.

## Before the loop (sprint start)

For the whole sprint, not per story. Full description in the knowledge base: `retirement\agent-playbook\SPRINT-QA-CYCLE.md`.

- **Pre-test and baseline.** For each story, fill `pre-test-plan.md` (what the story says and does not say, the screens and shapes it touches, the baseline of what the build does today, the navigation moves, the level of testing).
- **Test review meeting.** Use `test-review-meeting.md`. Swapnil walks the plan with Julie, Erik and a developer. Expected results are corrected before testing. Show `Docs\guides\IST-BUSINESS-GUIDE.html`.
- **Pick the level** from `IST-REGRESSION-STRATEGY.md`: Smoke, Sanity, Core, Full, plus an Exploratory charter when needed.

## The loop

1. **Read the story and its QA task.** `scripts\New-Release.ps1 -Year <y> -Sprint <n> -StoryIds <id>` makes the story folder with all the templates below.
2. **Pick the scenarios and make links.** Look in `Docs\SCENARIO-LIBRARY.md` first. Reuse a saved payload. Only write a new one if no saved scenario fits.
   - `scripts\New-ScenarioLinks.ps1 -Keys M1,M2 -ShowLinks` makes fresh QA links from saved payloads.
   - The studio (`Start-IstStudio.ps1`, http://localhost:5088, "Create QA link") does the same by command center row.
   - Swagger works too. Links are in `Docs\COMMAND-CENTER-GUIDE.md`.
3. **Write `00-links-and-criteria.md` in the story folder** before testing. It holds: the scenario keys used, the command center rows and the criteria that picked them, the payload files, Swagger links, investment ids and proposal ids. Not the token.
4. **Look at Figma first.** Open the matching frame (see `Docs\FIGMA-SOURCE-OF-TRUTH.md`). Note in `figma-comparison.md` what the design says. If the design does not show the change in the story, write that as a concern.
5. **Test.** Walk in QA. Stop before Submit. Take two kinds of screenshots:
   - Story screenshots: the exact thing the story changes, close up.
   - Application evidence: full-page screenshot of every screen you pass through, every card expanded. This is what the team asks for later. Use the full-page method in `Docs\EVIDENCE-HOW-TO.md`.
6. **Download what the app lets you download.** Example: Review has "Download a copy". Save the PDF in `evidence\`. Compare it with the screen.
6a. **Review screen? Test the famous combinations, not one plan.** If the story touches the Review screen (tables, headers, cards, the PDF, model or fund display), walk the shapes from `Docs\scenarios\combos\REVIEW-COMBOS.md` (QA Hub: IST, "Review combos", button "Make QA link"). Do at least every P1 shape the change can touch: Custom, Fixed and PickOne models, Hybrid QDIA, managed account. For each one:
   - Walk it once straight through, then do the awkward moves: Back, change an earlier answer (for example the model set), Save and continue, forward to Review again.
   - On Review check model names, tickers, percentages, headers, and that nothing went empty or says "None" or "not configured".
   - Download the PDF and compare.
   - Update the status in `Docs\scenarios\combos\notes.json` (bug, issues, partial, ok) and link the finding.
   - Why: on 2026-11-20 PickOne (CC 42) looked fine on the first pass and lost every ticker and percentage after the model set was changed. See `releases\2026\sprint-111\stories\891374-ist-css-confirm-review-table-headers\FINDING-pickone-model-change-wipes-review-tables.md`.
7. **Regression.** Level and shapes come from `IST-REGRESSION-STRATEGY.md` and `scenarios\combos\PAIRWISE-SET.md`. Add the Back, change, Forward moves from `REGRESSION-NAV-MATRIX.md` for whatever the story changed. Walk the screens in `Docs\REGRESSION-SCREENS.md` that the change can touch. Fill `regression-checklist.md`. Compare against the saved baseline and against Figma.
8. **Record the test cases.** `test-cases.md` with ids `TC-<story>-<nnn>`, detailed steps, expected, actual. Not run stays Not run.
9. **Keep these apart:**
   - `00-links-and-criteria.md`: how to recreate the test.
   - `test-cases.md`: what was checked.
   - `observations.md`: what was found.
   - `questions-and-concerns.md`: what the team must answer. Keep it separate. Do not bury it in the comment.
   - `figma-comparison.md`: design versus build.
   - `regression-checklist.md`: what else was checked.
   - `evidence-index.md`: which screenshot proves what.
   - `logrocket.md`: LogRocket session links for the walk (search by the business name).
   - the ADO comment HTML (paste-ready, he pastes it).
10. **Build the report.** `scripts\Build-StoryHtml.ps1 -StoryFolder <folder>` writes `story-report.html` with tabs: Overview, Links and criteria, Test plan, Test cases, Observations, Questions, Regression, Figma, LogRocket, Evidence index, Payloads, Screenshots.
11. **Update state.** `Docs\STATE-OF-WORK.md`, and `Docs\IST-QA-REPORT.md` if you learned how IST behaves.
12. **Tell Swapnil** the folder, the verdict, the open concerns, and the HTML to open. Stop. He posts to TFS.

## Story folder layout

```
releases/<year>/sprint-<n>/stories/<story id>-<slug>/
  README.md                    the record, verdict, sign-off
  00-links-and-criteria.md     scenarios, command center rows, payload files, Swagger, ids
  story-<id>.md, task-<id>-*.md
  test-plan.md
  test-cases.md
  observations.md
  questions-and-concerns.md
  regression-checklist.md
  figma-comparison.md
  evidence-index.md
  logrocket.md
  payloads/*.json
  evidence/                    screenshots, PDFs from Download a copy, full-page shots
  source/<id>/                 raw TFS pull, do not edit
  <task id>-<slug>.html        the ADO comment
  story-report.html            built tabs report
```

## Rules for reusing links

- A link that was never opened is clean. Once walked it is no longer a clean first open. Make a new one for each first-open case.
- A link that was walked and not submitted can be reopened and continued. That is fine for resume cases and for looking at a screen again.
- Payloads are the reusable part. Keep them in `Docs\scenarios\payloads\`. Links are made on demand and kept only in `%TEMP%\ist-scenario-links.json`.
- Every scenario gets a new `salesProposalId` (the script does this).

## When something is wrong in the build

- Say so in `questions-and-concerns.md` and in `observations.md`. Do not fix it in your head.
- If Figma does not show the change, or the build differs from Figma, write both facts and tell Swapnil. He raises it with Erik or the designer.
- If the behavior is new, the local Figma copy gets a note, not an edit. We cannot edit the shared Figma. We keep our own reference images.
