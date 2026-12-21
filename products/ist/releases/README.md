# Stories

One folder per story, under the year and the sprint. The story folder is the QA record: analysis, plan, cases, results, evidence, the TFS source, and the comment you paste. The sprint folder is only the index.

How IST behaves is written in `Docs/IST-QA-REPORT.md`. A story folder does not become the application manual.

Nothing under `releases/` is posted to TFS. `scripts/New-Release.ps1` only reads TFS.

## Make one

```powershell
.\scripts\Get-MyIstStories.ps1 -All
.\scripts\New-Release.ps1 -Year 2026 -Sprint 110 -StoryIds 888043,890089
```

A task is placed inside its parent story. It does not get a second folder.

Then in Cursor, with this repo open: **Work story 888043 in sprint 110.**

The agent follows `.cursor/skills/ist-release/SKILL.md`. You open the HTML file in the story folder, click Copy comment, and paste it yourself.

`_inbox/` is scratch from `Get-MyIstStories.ps1`. It is gitignored.

## Layout

```
releases/<year>/sprint-<n>/
  README.md
  stories/<story id>-<what it does>/
    README.md
    story-<id>.md
    task-<id>-<what it does>.md
    test-plan.md
    test-cases.md
    observations.md
    <task id>-<what it does>.html
    source/<id>/
    evidence/
```

Templates live in `templates/release/`.

## Index

| Sprint | Created | Stories | Status |
| --- | --- | --- | --- |
| [2026 sprint 110](2026/sprint-110/README.md) | 2026-11-13 | 888043 | Pass with observations. Four cases not run. |
| [2026 sprint 111](2026/sprint-111/README.md) | 2026-11-18 | 889482 | Draft |
| [2026 sprint 112](2026/sprint-112/README.md) | 2026-12-07 | 901542 | Draft |
| [2026 sprint 113](2026/sprint-113/README.md) | 2026-12-21 | 907423 | Draft |
