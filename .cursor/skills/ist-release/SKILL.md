---
name: ist-release
description: >-
  Builds the IST QA release record inside QA Hub (products/ist/releases/) for
  stories and tasks assigned to Swapnil Patil: scaffold, test plan, cases,
  full-page evidence, Figma comparison, HTML + Word report, and ADO HTML draft.
---

# IST Release (QA Hub)

Read `products/ist/Docs/STATE-OF-WORK.md`, `products/ist/Docs/STORY-WORKFLOW.md`, and `.cursor/skills/ist-qa/SKILL.md`.

## Steps
1. **Pull TFS (Read-Only):**
   `.\products\ist\scripts\Get-MyIstStories.ps1 -All`
   `.\products\ist\scripts\New-Release.ps1 -Year 2026 -Sprint <n> -StoryIds <id>`
   Creates `products/ist/releases/2026/sprint-<n>/stories/<id>-<slug>/`.
2. **Analyse & Write Cases (`TC-<story>-<nnn>`):** Fill `story-<id>.md`, `task-<id>-*.md`, `00-links-and-criteria.md`, `test-plan.md`, `test-cases.md`, `questions-and-concerns.md`.
3. **Check Local Figma Copy:** Compare against `products/ist/Docs/FIGMA-SOURCE-OF-TRUTH.md` / QA Hub IST Figma Gallery.
4. **Walk & Capture Evidence:** Use fresh links, stop before Submit unless directed, capture full-page screenshots + story closeups + `"Download a copy"` PDF in `evidence/`. Never save tokens.
5. **Build Final Story Report (`templates/QaReport.ps1` + `templates/REPORT-STANDARD.md`):**
   Build both HTML report and Word `.docx` (`0.5 in` margins, running header pages 2+ & `Page X of Y` footer pages 1..N) plus paste-ready HTML comment.
6. **Refresh Stories Homepage:** Run `.\templates\Build-StoriesHome.ps1`. Stop before TFS; Swapnil posts comments.
