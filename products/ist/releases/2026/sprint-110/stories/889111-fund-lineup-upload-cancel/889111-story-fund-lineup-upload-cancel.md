# User Story 889111 — Fund lineup file upload (overwrite / cancel)

| Field | Value |
|-------|--------|
| **Type** | User Story (parent) |
| **ID** | 889111 |
| **Sprint** | 110 (2026) |
| **TFS** | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/889111 |
| **Child QA task** | [889328](889328-task-fund-lineup-upload-cancel-qa.md) |

## Problem (before fix)

When uploading an updated fund template that would **overwrite** the existing favorites/fund list, the app correctly showed a **warning modal**. Choosing **Cancel** incorrectly left the user in a **error state** (see task attachment **Error.jpg**).

## Fix

Implemented and tested per engineering (**Eric Youdal**). QA confirmation tracked on task **889328**.

## QA outcome (summary)

- **Cancel** on overwrite warning: **no error**; flow exits cleanly; existing favorites unchanged.
- **Confirm overwrite**: upload succeeds; lineup **saved**; navigation back/forth shows **persisted** tickers.

Close the **story** when the QA task is closed and the team’s DoD is met (e.g. no open defects, deployed to target environment if required).
