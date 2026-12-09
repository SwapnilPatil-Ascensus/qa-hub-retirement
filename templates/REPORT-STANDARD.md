# QA story report standard

Applies to every story or task record: DOE, IST, LogRocket, and QA Hub. Set 2026-12-04 from story 882650. Reference build: `products/doe/releases/2026/sprint-112/stories/882650-advisor-fee-options/` (`build-report.ps1`, output `882650-Advisor-Fee-Options-QA-Report.html` and `.docx`).

The record is one report, not many files. QA only. Never write a password, a token, an OTP or a real SSN. Never write PROD personal data. Never post to TFS.

## 1. What you produce

| Output | Rule |
| --- | --- |
| `<id>-<slug>-QA-Report.html` | One file. Story header on top, one **tab per product, form or app**. Opens offline. |
| `<id>-<slug>-QA-Report.docx` | Same content, built from the same model by `templates/QaReport.ps1` (`tools/QaReport.ps1`). Margins 0.5 in. **Running header** on pages 2+ (`Story Title` / `QA Only (Non-PROD)`) and **footer on every page** (`Generated yyyy-MM-dd` / `Page X of Y`). Caption under every image. |
| `<task id>-tfs-comment.html` | Paste-ready, ADO style (`<strong>`, `<ol>`, `<ul>`, no markdown). Draft only. |
| `README.md`, `test-cases.md`, `observations.md`, `run-log.md` | Short. They point at the report. They do not repeat it. |
| `pdf-library/<form>/` | Every PDF the story compares, one folder per form (section 5). |
| `evidence/` | Screenshots, mail, raw exports. `evidence/compare/` holds the generated comparison images. |
| `archive/` | Anything the report supersedes. Never delete. |
| Root `index.html` (`stories-home.html`) | Always refresh the root Stories Homepage via `Build-StoriesHome.ps1` whenever a story is created, updated, tested, or archived. Lists Story ID, summary, product, sprint, created/last tested dates, verdict, HTML + `.docx` links, and **Current** vs **Archived** tabs. |

## 2. Page layout

### Story header (above the tabs, common to all tabs)

1. Title, sprint, environment, run dates, and a few **badges** with the overall result.
2. Story table: story and task ids with links, status and owner of each task, scope, acceptance criteria.
3. **What I need to do**: 3 to 5 numbered lines. The first line is the verdict.
4. **Verdict at a glance**: one row per tab, columns Template, Merge, Signatures, Delivery, Overall. Colour coded.
5. Baseline note (what production does today) when one exists.
6. Reference sets table (BEFORE, AFTER, PRODUCTION, QA) with where each file lives.
7. Colour key. Questions for Dev.

### Tab (one per form, product or app, in the order the story lists them)

First thing in a tab: **plan IDs, onboarding IDs and document IDs, each comma separated and click-to-copy**, so they can be pasted into Cliff or SQL.

A section menu follows. Sections, in this order:

| # | Section | Content |
| --- | --- | --- |
| 1 | Traceability | IDs line, run table (run, plan, onboarding, business, Cliff, envelope, DB state, result), how to find the documents |
| 2 | Execution verdict | **One table per plan**: Check, Expected, Actual, Status. Each plan stands alone. |
| 3 | Template difference | BEFORE, AFTER, PRODUCTION columns, colour coded. This is "exactly what to see". Page pairs underneath. |
| 4 | Output channels | DocuSign pre-sign, email, Cliff: what each is, file, size, template, merge, signatures |
| 5 | Compare images | Stacked strips (BEFORE, AFTER, PROD masked, QA) per area, then full-page pairs |
| 6 | Scope and what to verify | Story scope for this tab, then the **V-table**: V#, what, where, expected, PROD today, run 1, retest |
| 7 | Test cases | Case, scenario, expected, one result column per plan |
| 8 | Manual steps | Step 0 picks, advisor flow, sponsor flow, then verify. Say which steps are the same across tabs. |
| 9 | Copy-paste data | Fixed values, then the values that must be new for each run. Click-to-copy. |
| 10 | PDF files | File, role, size, SHA-256 (12), location |
| 11 | QA gallery | Screenshots, caption under each, file path under the caption |
| 12 | Links | TFS, environments, local files |

Below the tabs: a collapsed block with the TFS comment.

## 3. Word Document Header & Page Numbers

`Convert-QaHtmlToDocx` automatically applies:
- **Margins:** `0.5 in` left/right, `48 pt` top/bottom, `20 pt` header/footer distance.
- **Header (pages 2+):** `$Model.DocxHeader` (defaults to `$Model.Title`) left-aligned, `QA Only (Non-PROD)` right-aligned, subtle bottom border. Page 1 uses `DifferentFirstPageHeaderFooter` so the navy hero header stays clean.
- **Footer (every page, 1..N):** `QA Report · Generated yyyy-MM-dd · Internal QA Use Only` left-aligned, dynamic Word `Page X of Y` (`PAGE` / `NUMPAGES`) right-aligned.
- **Pictures:** All inline images broken from links and embedded inside the `.docx` with locked aspect ratios (`width` + `height` explicitly written in HTML).

## 4. Colours & Readability

| Class | Use |
| --- | --- |
| green `#dcfce7` | PASS, AFTER |
| red `#fee2e2` | FAIL |
| amber `#fef3c7` | OBSERVATION |
| grey `#e5e7eb` | NOT RUN, BEFORE |
| teal `#ccfbf1` | PRODUCTION baseline |
| blue `#dbeafe` | INFO, QA |

Table header navy `#0f2942`, white text. Status words are always in the cell, never colour alone.

## 5. Images

- Caption **under** every image, in italics, then `File: <relative path>` under the caption.
- Generated comparison images go to `evidence/compare/`. Stacked strips use a coloured bar per source.
- **PROD images are masked.** Real names, ids and amounts become a light-blue block; checkboxes stay visible. Delete any unmasked PROD render. Never type PROD values in a document.
- Set both `width` and `height` in the HTML (the library does). Without the height Word stretches the picture.

## 6. PDF library and names

`pdf-library/<FORM-CODE>-<Form-Name>/`, with `renders/` for page images.

| Prefix | Meaning | Example |
| --- | --- | --- |
| `1-REFERENCE-BEFORE_` | Old template from the story | `1-REFERENCE-BEFORE_old-template-Rev-8-2023.pdf` |
| `2-REFERENCE-AFTER_` | New template from dev | `2-REFERENCE-AFTER_new-template-Rev-9-2026.pdf` |
| `3-PRODUCTION-<yyyy-mm-dd>_` | What production produced that day | `3-PRODUCTION-2026-12-03_old-template-merged.pdf` |
| `4-QA-RUN1-<run>_plan<id>_<channel>` | First QA run | `4-QA-RUN1-IK-01_plan550158_email-signed.pdf` |
| `5-QA-RETEST2-<run>_plan<id>_<channel>` | Retest | `5-QA-RETEST2-IK-02_plan550172_docusign-advisor-presign.pdf` |

Channels: `docusign-advisor-presign`, `docusign-sponsor-presign`, `email-signed`, `cliff-signed`. Originals stay in `reference/` and `evidence/`.

## 7. Criteria from the references

1. Read BEFORE and AFTER side by side. List every change (footer, wording, layout, removed blocks, pages). That list is the **Template difference** table.
2. Read PRODUCTION. Anything it fills that a blank form cannot show becomes a **V-row** (fields that must merge).
3. Every V-row gets an expected value from AFTER and the PROD baseline next to it.
4. Check each row in all three outputs: DocuSign pre-sign, email, Cliff. The three must carry the same content.
5. Elements that are in PROD too (arrows, date placement) are baseline, not defects.

## 8. Rules for the text

- Short sentences. Tables and bullets before paragraphs.
- Every result cell says PASS, FAIL, OBS or NOT RUN. A case you did not run is NOT RUN.
- The execution verdict is per plan and independent. Do not merge two runs into one row.
- No PRO host, no PRO test data, no 999 SSN in the report. PRO checkout has its own record.
- Add every plan to `Docs/PLAN-LEDGER.md` the moment it exists. Refresh with `Get-QaPlanStates.ps1` before you stop.

## 9. How to build and register a story report

1. Copy `templates/StoryReport.template.ps1` into the story folder as `build-report.ps1`.
2. Fill the model: header, one tab per form, sections as HTML built with the helper functions (`Tbl`, `Fig`, `Callout`, `Para`, `Numbered`).
3. Run `.\build-report.ps1`. It writes `<id>-<slug>-QA-Report.html` and `<id>-<slug>-QA-Report.docx` (with running headers & `Page X of Y` footers). Use `-NoDocx` while you edit.
4. Convert-check the Word file: open it, or export to PDF and inspect pages to confirm headers, page numbers, and image scaling.
5. Refresh the root Stories Homepage HTML (`Build-StoriesHome.ps1` at the repo root) so the new/updated story appears under **Current** with its sprint, dates, verdict, and direct HTML/`.docx` links. When a story is implemented/completed in PROD, mark it **Archived** so it moves cleanly to the **Archived** tab.
6. Run the hygiene scan: no password, token, OTP, 900-area SSN, PRO host or PROD personal data in any new file.

## 10. How we tested (Walk A / B / C + screenshots) — required after any QA walk

When Swapnil (or the agent) has **actually tested** a story/task, the HTML report must include a **How we tested** tab (or equivalently named section) that is picture-first and walk-ordered. Reference: story **902002** tab `How we tested`.

| Rule | Detail |
| --- | --- |
| One walk block per scenario | **Walk A**, **Walk B**, **Walk C**… (or Case 1 / 2 / 3). Do not dump all screenshots in a pile at the end only. |
| Setup first | Environment, CC / plan criteria, favorite or plan used, “Submit not clicked”, no tokens stored. |
| Steps then pictures | Numbered steps for that walk, then the **screenshots that prove that walk** immediately under it, then the next walk. |
| Ids in a small table | Investment / proposal / business / open link (no token) above the steps. |
| Evidence tab optional | A gallery tab may still list all pictures; it does **not** replace How we tested. |

Template stub: `templates/StoryReport.template.ps1` → `$howWeTested`. Always rebuild HTML + Word after a walk so this tab stays current.

## 11. ROLL TO PRO tab (every product — IST, DOE, LogRocket)

When Swapnil says a story is **ready for ROLL TO PRO**, every HTML report must include a dedicated tab titled exactly **`ROLL TO PRO`** (tab `Id` = `rollpro`). Reference build: story **902002** (`products/ist/releases/2026/sprint-112/stories/902002-…/build-report.ps1`).

| Section | Content |
| --- | --- |
| Before you start | Manual PRO only; agent never opens PRO hosts; one tab; no token stored |
| How to create the PRO link / plan | Exact product criteria (IST: Partner Dashboard + command-center match; DOE: plan / onboarding path; etc.) |
| Expected behaviour matrix | Case · What you do · Expected · QA result · PRO (Not run until walked) |
| Exact steps per case | Numbered steps Swapnil can follow in PRO |
| PRO sign-off checklist | Use `RollToProChecklist '<storyId>' @( @{ Id=…; Label=… }, … )` — real checkboxes + status dropdown (**Not run / In progress / Pass / Fail / Blocked**), saved in the browser via `localStorage` so Done/tested sticks when the HTML is reopened |

Rules: agent never automates PRO; checklist state is browser-local (not written into repo files); Word export shows ☐ Not run rows without interactive controls.

## 12. In Production lifecycle (Stories Home)

When a story is on the release list and live in PROD, update `hub-data/story-status.json`:

| Field | Value |
| --- | --- |
| `verdict` | `IN PRODUCTION` |
| `inProduction` | `true` |
| `inProductionAt` | `yyyy-MM-dd` |
| `archived` | `true` (leaves **Current**) |
| `summary` | Short one-liner (cards stay concise) |

Stories Home shows a third tab **In Production** (copper/rust badge — not PASS green). Cards there are compact (ID, title, short summary, HTML/Word links). Regular **Archived** stays for non-PRO history. Run `.\templates\Build-StoriesHome.ps1` after status changes.
