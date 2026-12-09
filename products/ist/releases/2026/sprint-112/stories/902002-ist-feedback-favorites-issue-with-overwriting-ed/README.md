# 2026 sprint 112 / 902002 - IST Favorites second-runthrough + non-elig

| | |
| --- | --- |
| Environment | **QA only** |
| Created | 2026-12-07 |
| Last tested | **2026-12-08** |
| Tester | Swapnil Patil |
| Status | Ready for sign-off |
| Overall verdict | **In Production (closed 2026-12-09)** — QA Pass on 902307 + 902595. Edit-skip + no-changes + exception-fund skip all logged in HTML. Target-date `*Invalid Option*` remains out of scope. |

## 1. Scope

| Id | Type | State | Sprint | Title | Verdict |
| --- | --- | --- | --- | --- | --- |
| [902002](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902002) | PBI | Committed | 112 | Favorites overwrite on second runthrough | **Pass** |
| [902004](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902004) | Task | Done | 112 | Development | Done |
| [902007](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902007) | Task | Done | 112 | Promotion to Dev2 and QA | Done |
| [902307](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902307) | Task | In Progress | 112 | QA Review (edit-path skip) | **Pass** |
| [902594](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902594) | Task | Done | 112 | Dev — non-elig favorites | Done |
| [902596](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902596) | Task | Done | 112 | Promote — non-elig | Done |
| [902595](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902595) | Task | In Progress | 112 | QA Favorites with Non elig funds | **Pass** |

## 2. Documents

| Document | What it is |
| --- | --- |
| [902002-Favorites-Second-Runthrough-QA-Report.html](902002-Favorites-Second-Runthrough-QA-Report.html) | **Main HTML report** (hub + local) |
| [902002-Favorites-Second-Runthrough-QA-Report.docx](902002-Favorites-Second-Runthrough-QA-Report.docx) | Word report |
| [902307-tfs-comment.html](902307-tfs-comment.html) | Paste-ready ADO comment (edit path) |
| [902595-tfs-comment.html](902595-tfs-comment.html) | Paste-ready ADO comment (non-elig) |
| [test-cases.md](test-cases.md) | Cases + results |
| [observations.md](observations.md) | Non-story findings + 902595 notes |
| [00-links-and-criteria.md](00-links-and-criteria.md) | Ids, criteria, reopen links (no token) |
| `evidence/` | Screenshots |

Hub URL:  
`http://localhost:5090/f/hub/products/ist/releases/2026/sprint-112/stories/902002-ist-feedback-favorites-issue-with-overwriting-ed/902002-Favorites-Second-Runthrough-QA-Report.html`

## 3. Results at a glance

| Result | Count |
| --- | --- |
| Pass | 9 (all story/task cases) |
| Fail | 0 |
| Blocked | 0 |
| Not run | 0 for AC (fund-already-deleted remains unreproduced / out of scope) |

## 4. Behaviour matrix

| First-path trigger | Reopen favorite screens? |
| --- | --- |
| I'd like to make edits | **Skipped** |
| Use with no changes | **Still offered** |
| Exception / non-eligible fund added | **Skipped** |

## 5. Test data used

| Purpose | CC | Proposal | Investment | Opened |
| --- | --- | --- | --- | --- |
| 902307 edit-path skip | 23 | 261207141103 | 5ece3e3b-dcc8-4c05-bbc4-5e9e428e3d0b | 2026-12-07 |
| 902595 no-changes + exception | 23 | 261208145056 | e6e1576e-65fd-4106-a9bf-13b7dbbc71f3 | 2026-12-08 |

No portal token stored. IST Studio: `http://localhost:5088`.

## 6. Sign-off checklist

- [x] AC maps to cases (including AC4)
- [x] 902595 Cases A–C validated
- [x] Results are actual; Submit not clicked
- [x] Evidence saved; no tokens
- [x] HTML + Word rebuilt 2026-12-08
- [ ] You paste `902307-tfs-comment.html` and `902595-tfs-comment.html` and move the work items
