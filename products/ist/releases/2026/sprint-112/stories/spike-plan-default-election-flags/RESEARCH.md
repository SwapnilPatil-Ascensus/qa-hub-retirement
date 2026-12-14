# IST Spike — Plan Default election flags

**To:** Aashay Bhargava  
**From:** Swapnil Patil  
**Date:** 2026-12-14  
**Sprint:** 112  
**Type:** Research / spike (TFS read-only + local hub docs). No Unqork walk in this pass.  
**Ask:** Confirm whether the Unqork decision matrix below is correct, especially the **empty / empty** row.

TFS base: `http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/`

---

## 1. Question

Unqork logic for Plan Default (Target Date path) appears to use something like:

| planDefaultElectionDeleted (contains) | planDefaultElectionEditable (contains) | errorDisplayTargetDateSeries |
| --- | --- | --- |
| false | false | no |
| false | true | no |
| true | (empty) | **yes** (+ `planDefaultElectionDropdown` gets error-box) |
| **(empty)** | **(empty)** | **?** |

Questions for review:

1. Is **empty / empty** a real runtime state?
2. If yes, should `errorDisplayTargetDateSeries` be **no**?
3. Is row 3 (`deleted=true`, editable empty) still expected, or should editable always become `"true"` with delete (per 818603)?

---

## 1b. PRO confirmation (2026-12-14 — Jodi / Aashay)

Production IST cannot Save and continue on **Create target date series** (investment `b850afa0-…`, proposal `3694366`).  
Aashay: **`errorDisplayTargetDateSeries` is `""` instead of `"no"`**.

So Unqork “empty” on the **output** is dangerous: empty string is **not** treated as `"no"`. Silent validation block.  
QA repro pack: `../prod-issue-target-date-save-blocked-errorDisplay/`.

**Clarify empty vs null (inputs):** Deleted/Editable “not added” ≈ **null/missing**.  
**Clarify empty vs no (output):** `errorDisplayTargetDateSeries` must be the string **`"no"`** — `""` fails the save gate.

## 2. Answer from TFS research

### Empty / empty — **yes, valid**

From [871569](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/871569) / [871591](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/871591) (Favorites adjustments):

- Flags `planDefaultElectionDeleted` and `planDefaultElectionEditable` are **not added when the Favorite is created**.
- They are added when a relevant value is modified / deleted, so the frontend can show attention states on favorite load.

So **empty + empty = normal happy path** (flags never written yet). Implied display: **`errorDisplayTargetDateSeries = no`**.

### Recommended matrix (research conclusion)

| Deleted | Editable | errorDisplayTargetDateSeries | Meaning |
| --- | --- | --- | --- |
| false | false | no | Flags present and clean |
| false | true | no | Editable without delete — no error banner |
| true | (empty) **or** true | **yes** + error-box on dropdown | Default fund no longer available |
| **(empty)** | **(empty)** | **no** | Flags never set — default state |

### How delete is supposed to set flags

[818603](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/818603) (Add new “editable” flags) — Done:

- When the ticker for Plan Default Election is deleted from the fund list, save `planDefaultElectionDeleted` and initialize `planDefaultElectionEditable = "true"`.
- Same pattern for forfeiture / AFCA pairs.

So product intent is **deleted=true + editable=true** together.  
The Unqork row with **deleted=true + editable empty** can still match a “contains / blank” rule if the editable field is missing on the submission — worth confirming in module config.

### Error UX when deleted

[814331](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/814331) — Done:

- When `planDefaultElectionDeleted` (or forfeiture / AFCA deleted) is true → show error + make dropdown editable.
- Older behavior: dropdown editable only when value blank; requirement added deleted=true path.

[844167](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/844167) — Done:

- Bug: after delete, field not red / missing “This fund is no longer available.”

[888041](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/888041) + [898387](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/898387) — Done:

- Favorite + Target Date series + deleted fund.
- Expected: *“A fund that was previously selected is no longer available…”*
- **898387** explicitly names `errorDisplayTargetDateSeries` (and parallel age-band `errorDisplayAgeBandGrid`).

---

## 3. Related TFS items (Plan Default / election / delete)

| Id | Title | State | Why it matters |
| --- | --- | --- | --- |
| [814331](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/814331) | planDefaultElection dropdown editable when Deleted = true | Done | Row 3 UX |
| [818603](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/818603) | Add new editable flags | Done | Deleted + Editable pair |
| [822348](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/822348) | Deleted becoming true on any deletion | Done | Flag correctness |
| [828055](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/828055) | Deleting election clears ageBasedDefaults | Done | Delete side effect |
| [833625](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/833625) | Custom TD series handle delete | Done | Age-band delete |
| [841778](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/841778) | IST Plan Default Custom TD series (task) | Done | Promotion / TD |
| [843656](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/843656) | Custom TD — no validation if election blank | Done | Empty election |
| [844167](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/844167) | Error message when election deleted | Done | Error copy / red |
| [855246](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/855246) | planDefaultElection Dropdown UI | Done | Dropdown UX |
| [852031](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/852031) | Fixed Managed Account — validation message | Done | Validation |
| [852037](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/852037) | Fixed CSS Individual Fund — validation placement | Done | Validation |
| [871569](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/871569) | IST Favorites adjustments | Done | Flags on favorites |
| [871591](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/871591) | QA Testing (favorites flags) | Done | Flags not at create |
| [888041](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/888041) | Favorite TD deleted fund error | Done | Target-date error |
| [898387](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/898387) | Dev fix issues from QA Review (under 888041) | Done | `errorDisplayTargetDateSeries` |
| [893922](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/893922) / [899434](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/899434) | QA / follow-up on 888041 | Done | Coverage |
| [890148](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/890148) | Hybrid QDIA headers on Review | Done | Plan Default Review |
| [899275](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/899275) | IST — Target date series fund lineup | **New** | Open / newer |
| [768833](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/768833) | Cannot test planDefaultElection as blank (Fixed MA) | Done | Blank election hard to force |
| [822577](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/822577) | update planDefaultElection to ticker or model | Done | Election shape |

Figma sample linked from 814331:  
https://www.figma.com/design/zm6zJ9ziHuHbXoF7hhnNx2/IST---FROM-SPARK?node-id=15675-22671

---

## 4. What was **not** found

- No TFS work item contained the exact 4-row Unqork “contains” matrix pasted as a table.
- The matrix matches Unqork decision / DWF intent inferred from the stories above.
- This spike did **not** re-walk IST in the browser or inspect live submission JSON.

---

## 5. Ask for Aashay

Please confirm:

1. **Empty / empty → errorDisplay = no** is correct for first-open / no-delete.
2. On delete, should submissions always have **`planDefaultElectionEditable = "true"`**, or can editable stay blank while deleted is true?
3. Is `errorDisplayTargetDateSeries` only for Custom Target Date series, or also for other Plan Default types that use the election dropdown?

Thanks — happy to add a small QA checklist matrix in the hub after you confirm.

---

## 6. Hub location

```
products/ist/releases/2026/sprint-112/stories/spike-plan-default-election-flags/
```

HTML report: `SPIKE-Plan-Default-Election-Flags-QA-Report.html`
