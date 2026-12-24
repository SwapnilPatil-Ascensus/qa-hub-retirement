# Sprint and release testing — Team Ravens standard

**Audience:** Authors (QA Hub). **SharePoint readers** see `QA-Sprint-Release-Evidence.html` and `03 - Sprint QA Evidence/` only.

## Three layers (do not duplicate work)

| Layer | Where | What |
| --- | --- | --- |
| **1. Evergreen regression** | TFS plan **910112** — [define](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&suiteId=910113) | Reuse existing **RAV-*** manual cases. Run slices when a story touches that area. Update cases in QA Hub export + push script when steps change — **not** one copy per sprint. |
| **2. Sprint / story test cases** | **TFS** — test plan per sprint *or* suite under 910112 *or* test cases linked to the PBI/task | **New** steps for new acceptance criteria only. Title pattern: `S113-<storyId>-<short name>`. File via ADO when Swapnil approves test-management writes. |
| **3. Proof pack (this SharePoint folder)** | `Shared Documents / 03 - Sprint QA Evidence / <year> / Sprint-<n>/` | Index + per-story HTML with **steps, expected, actual, screenshots**. For audits and “what did we do in Sprint 113?” — not a second TFS. |

## Per-sprint folder (SharePoint)

```
03 - Sprint QA Evidence/
  2026/
    Sprint-110/
      Sprint-110-Index.html
      <storyId>-<short-title>.html
      evidence/<storyId>/...
    Sprint-113/
      ...
```

**Rules for SharePoint HTML**

- **No** QA Hub paths, git, localhost, or personal report folders.
- **Yes** TFS work item links, plan 910112 link, environment name (QA), tester name, verdict, masked screenshots.
- Attach screenshots next to the step they prove (inline `<img>` in the story HTML).

## Per-sprint workflow (Swapnil / QA)

1. Story lands in TFS → build release record under `products/<product>/releases/<year>/sprint-<n>/stories/<id>-<slug>/` (local).
2. Write **test-cases.md** (or test plan) with results as you execute.
3. Put PNGs in story `evidence/` (no tokens in filenames or pixels).
4. Run `Build-SprintEvidencePages.ps1` → refreshes SharePoint-ready HTML under `pages/sprint-evidence/`.
5. Run `Publish-TeamRavensPages.ps1` → uploads `03 - Sprint QA Evidence` with baked diagrams if any. Use `-SkipUpload` to refresh `_publish-staging` only; then run `Push-TeamRavensQaPages-Legacy.ps1` after browser SSO.
6. Paste TFS comment from local `*-tfs-comment.html` (human) — unchanged.

## Sprint 110+

Ravens formalized this from **Sprint 110** (2026). Backfill indexes from existing story folders; add story proof pages when `test-cases.md` has results and evidence exists.