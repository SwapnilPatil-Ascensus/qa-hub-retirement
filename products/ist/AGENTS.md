# IST Studio — agent guide (Inside QA Hub)

This directory is Swapnil Patil's IST QA workspace (`C:\Development\workspace\qa-hub\products\ist`, unified root `C:\Development\workspace\qa-hub`). QA only. Read `Docs/STATE-OF-WORK.md` before you describe a screen, a table, or a defect. `Docs/HOW-TO-USE-THIS-REPO.md` is the human version.

## Rules that do not bend

- Host is `internal-api-qa.ascensus.com`. Do not point the studio at another environment. Do not remove the startup host guard.
- Do not create, edit, comment, transition, or attach on a TFS or Azure DevOps work item. Draft the comment as HTML in the story folder, or in `templates/story-note.md` when there is no story folder. He pastes it.
- Do not click Submit on Review the plan unless he explicitly says to finish that investment.
- Do not call `writefundstoark`, `senddocumentstocliff`, disable, or reset unless the story says so.
- A link is spent after the first walk. First-open cases need a new investment.
- If the GET `commandCenterCode` is not the row you picked, say so. Flags explain missing screens. `/investments/commandcenter/options` is legal values, not legal combinations.
- Do not invent table names, asset-band numbers, or results. `Not run` stays `Not run`.
- Do not commit `runs.json` or a portal token.

## Before you start

Check what you can reach: `..\..\docs\ACCESS-AND-LOGINS.md`. Prompts are in `..\..\docs\PROMPTS.md`. Update `Docs/STATE-OF-WORK.md` before you stop.

## When he gives a story or a task

Follow `..\..\.cursor\skills\ist-release\SKILL.md`.

1. Read the work item with `scripts/Get-Story.ps1` (or `scripts/New-Release.ps1` if the release folder does not exist yet). Also pull the parent story when he gives a task id.
2. Write the analysis, the release test plan, and positive and negative cases before you walk.
3. Walk in QA. Record actual results, evidence, observations, and a paste-ready comment.
4. Stop. He updates TFS.

On 2026-11-13 his open assignments were tasks. The IST one was **890089** under story **888043**. Confirm with a fresh `Get-MyIstStories.ps1 -All` rather than trusting this paragraph.

## Skills in this repo

| Skill | When |
| --- | --- |
| `..\..\.cursor\skills\ist-qa\SKILL.md` | Any IST question, link, or walk |
| `..\..\.cursor\skills\ist-release\SKILL.md` | A story, a task, or "work the release" |

## Docs that are already true

`Docs/IST-QA-REPORT.md`, `Docs/MASTER-TEST-PLAN.md`, `Docs/WORKFLOWS.md`, `Docs/MANUAL-TEST-PLAYBOOK.md`, `Docs/TROUBLESHOOTING.md`, `Docs/STUDIO-ARCHITECTURE.md`, `Docs/walks/2026-11-13-cd52e18c-walk.md`, and `Docs/walks/2026-11-13-888043-favorite-page.md`.

## Standard story workflow (2026-11-20)

Every IST story follows `Docs/STORY-WORKFLOW.md`. In short: pick scenarios from `Docs/SCENARIO-LIBRARY.md`, make links with `scripts/New-ScenarioLinks.ps1`, write `00-links-and-criteria.md`, check Figma, test, take story screenshots and full-page application evidence, download the PDF where the app offers it, run the regression list, record test cases, keep `questions-and-concerns.md` apart, then build `story-report.html` with `scripts/Build-StoryHtml.ps1`.

| Need | File |
| --- | --- |
| The steps | `Docs/STORY-WORKFLOW.md` |
| How to use the command center, Swagger links, payload fields | `Docs/COMMAND-CENTER-GUIDE.md` |
| Saved payloads and the scenario table | `Docs/SCENARIO-LIBRARY.md`, `Docs/scenarios/payloads/` |
| Figma local copy, access, how to refresh and compare | `Docs/FIGMA-SOURCE-OF-TRUTH.md`, `Docs/figma/MANIFEST.md` |
| Regression screen list and baseline plan | `Docs/REGRESSION-SCREENS.md` |
| Screenshots, full-page capture, PDF compare | `Docs/EVIDENCE-HOW-TO.md` |

Figma is read only for us (view and comment). Never try to edit it. Our local copy and images are the source of truth. If Figma lacks a change, write that down and tell Swapnil.

Links carry session tokens. Keep them only in `%TEMP%\ist-scenario-links.json`, never in the repo. Payloads are what we reuse.

## QA Hub

One local app over all QA repos: `C:\Development\workspace\qa-hub` (`.\Start-QaHub.ps1`, http://localhost:5090). See its `RUN.md`. Story records still go in this repo.

## Report standard

Every story ends in one report: story header, one tab per feature or app, ids first in each tab, an execution verdict per plan or walk, captions under every image, a Word copy with 0.5 in margins. Layout, colours and rules: `Docs/REPORT-STANDARD.md`. Library `tools/QaReport.ps1`, starter `tools/StoryReport.template.ps1`. Canonical copy is in the DOE repo.
