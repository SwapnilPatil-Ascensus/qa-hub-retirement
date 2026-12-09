---
name: doe-release
description: >-
  Builds the DOE QA release record inside QA Hub (products/doe/releases/):
  story folder, analysis, test plan, test cases, run log, HTML + Word reports,
  and paste-ready TFS HTML comment. QA only. Never update TFS.
---

# DOE Release (QA Hub)

Read `products/doe/Docs/STATE-OF-WORK.md`, `products/doe/Docs/PLAN-LEDGER.md`, and `.cursor/skills/doe-qa/SKILL.md` first.

Folder layout:
```text
products/doe/releases/<year>/sprint-<n>/stories/<story id>-<slug>/
  README.md
  story-<id>.md
  task-<id>-<slug>.md
  test-plan.md
  test-cases.md
  observations.md
  run-log.md
  <task id>-tfs-comment.html
  <id>-<slug>-QA-Report.html
  <id>-<slug>-QA-Report.docx
  build-report.ps1                 # uses C:\Development\workspace\qa-hub\templates\QaReport.ps1
  pdf-library/<form>/
  source/<id>/
  evidence/
```

## Steps
1. **Pull Work Items (Read-Only):**
   `.\products\ist\scripts\Get-Story.ps1 -Id <id> -OutDir products\doe\releases\<year>\sprint-<n>\stories\<folder>\source\<id>`
2. **Analyse & Write Cases (`TC-<story>-<nnn>`):** Positive, Negative, Boundary, Startup vs Transfer. Stop for review before running if requested.
3. **Execute & Log:** Record every new plan in `products/doe/Docs/PLAN-LEDGER.md`. Store un-tokened screenshots and `.eml` evidence under `evidence/`.
4. **Build Unified Report (`templates/REPORT-STANDARD.md` & `templates/QaReport.ps1`):**
   - Start from `templates/StoryReport.template.ps1`.
   - Story header + summary, one tab per form/app, click-to-copy IDs first, per-plan verdicts, before/after/masked-PROD comparisons (light-blue masks via `templates/QaImageTools.cs.txt`), captions under images, HTML + Word `.docx` (running header pages 2+ & `Page X of Y` footer pages 1..N).
5. **Draft TFS Comment:** HTML comment with `<strong>` headings and `<ol>/<ul>` lists (never markdown asterisks). Swapnil pastes it.
6. **Refresh Stories Homepage:** Run `.\templates\Build-StoriesHome.ps1` so `stories-home.html` and `hub-data/stories-catalog.json` include the story.
