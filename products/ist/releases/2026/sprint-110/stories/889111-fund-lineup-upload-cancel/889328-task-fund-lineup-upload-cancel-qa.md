# Task 889328 — QA: Fund lineup upload cancellation (Custom Fund List)

| Field | Value |
|-------|--------|
| **Type** | Task |
| **ID** | 889328 |
| **Parent story** | [889111](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/889111) |
| **Sprint** | 110 (2026) |
| **Assigned** | Swapnil Patil |
| **Environment** | **IST / QA** — application with **Custom Fund List** experience |
| **TFS** | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/889328 |
| **Fix owner (dev)** | Eric Youdal |

## Scope (from task)

Review the **fund lineup upload** flow when user cancels after the **overwrite existing funds** warning. Prior bug: **Cancel** triggered an error (**Error.jpg**). Expected now: cancel **without error**, preserve existing list.

## Test steps executed

| # | Step | Result |
|---|------|--------|
| 1 | Open existing (or new) investment with **Custom Fund List** experience | Pass |
| 2 | Ensure funds on list; add/select favorites as needed | Pass |
| 3 | **Upload a File** | Pass |
| 4 | **Download File Template** from upload modal | Pass |
| 5 | Add **ticker(s)** to template (including ticker already on investment) | Pass |
| 6 | **Upload** — select updated template | Pass |
| 7 | **Overwrite** warning displayed (matches **Upload.jpg**) | Pass |
| 8 | **Cancel** — process cancels, **no error** (regression for Error.jpg) | **Pass** |
| 9 | Re-test **confirm overwrite** — upload completes, fund list **saved correctly** | Pass |
| 10 | Navigate away and back — favorites/lineup **persists** as expected | Pass |

## Verdict

**Pass — ready to close task 889328.**

No new defects. Cancel and override paths both behave as specified.

---

## Clipboard — paste into ADO Discussion

Select from **Summary** through **Results** (inclusive) and paste into the work item discussion. ADO records author and timestamp when you save. Do not paste this heading.

**Summary**  
Validated the Custom Fund List fund lineup upload flow. The overwrite warning appears when uploading a template that would replace existing favorites. Choosing **Cancel** dismisses the flow with **no error** (prior error on cancel is not reproduced). Confirming overwrite imports the template, saves the fund lineup, and tickers remain correct after navigating away and back.

**Steps performed**  
1. Opened an investment with Custom Fund List experience (existing favorites).  
2. Chose **Upload a File** and downloaded the Excel template from the modal.  
3. Updated the template with ticker(s), including one already on the investment.  
4. Uploaded the file and received the overwrite warning.  
5. Selected **Cancel** — modal closed with no error; existing fund list unchanged.  
6. Repeated upload, confirmed overwrite — upload succeeded; favorites updated and saved.  
7. Revisited the screen — lineup matches uploaded content.

**Results**  
- Cancel path: **Pass** — no error after cancel.  
- Override path: **Pass** — upload and save OK.  
- Defects: **None**  
- **Verdict: Pass** — ready to close.
