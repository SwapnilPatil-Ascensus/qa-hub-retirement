# TFS export standard (Team Ravens)

**Audience:** Test cases pasted into Azure DevOps / TFS. Reviewers **do not** have access to the private QA Hub git repo.

## Rules

1. **No repo paths** — never `test/manual/...`, `knowledge/...`, `products/...`, or “see CASE-INDEX in git”.
2. **No relative links** to markdown in another repository.
3. **URLs OK** — full `https://retsupport-qax...` and `https://secure-qa...` links are required.
4. **Images OK in TFS** — attach PNGs to the test case or paste into test case steps; do not link to `/f/test/...` hub URLs.
5. **Modular shared steps** — use **Shared Steps** work items in TFS for repeated blocks (see `modules/`). Reference by title: “Execute shared step: Sales Portal QA sign-in”.
6. **Expected / Actual** — each step in TFS uses ADO fields; local markdown uses **Expected:** under each step. On paste, split into Action + Expected Result per ADO row.
7. **Test data** — copy tables from `_tfs-export/modules/TFS-DATA-synthetic-persona.md` into the case or shared step (no external file link).

## Workflow

1. Author / update case under `test/manual/team-ravens-unqork/` (repo links allowed locally).
2. Build TFS copy: run `.\test\scripts\Export-TfsManualCase.ps1 -CasePath <file>` → writes to `_tfs-export/out/` with links stripped.
3. Swapnil pastes into new Manual Test Case work item.
4. Fill **TFS case id** back in local header only (optional).

## Local-only folders

| Folder | In TFS? |
| --- | --- |
| `test/manual/...` | Source only |
| `_tfs-export/out/` | Paste source |
| `_tfs-export/modules/` | Become Shared Steps |
| `_shared/reference-screens/` | Attach PNGs manually |