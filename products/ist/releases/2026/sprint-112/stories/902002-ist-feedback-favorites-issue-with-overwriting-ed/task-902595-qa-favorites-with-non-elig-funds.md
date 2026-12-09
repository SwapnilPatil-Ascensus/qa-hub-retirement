# Task 902595 — QA Favorites with Non elig funds

| | |
| --- | --- |
| TFS | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902595 |
| Parent | [902002](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902002) |
| State | In Progress |
| Assigned | Swapnil Patil |
| Dev | [902594](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902594) Done (Erik) |
| Promote | [902596](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/902596) Done (Aashay) |
| Paste comment | `902595-tfs-comment.html` (ready — not posted) |
| Walk | 2026-12-08 — **Pass** on A/B/C; D = prior 902307 |
| Investment | `e6e1576e-65fd-4106-a9bf-13b7dbbc71f3` · proposal `261208145056` · CC 23 · biz `QA 902595 C23 261208145056` |
| Exception fund | `XXXXX` / QA Exception Fund X / Active via `PUT …/noneligiblefunds` |

## Walk results (2026-12-08)

| # | Result | Evidence |
| --- | --- | --- |
| A | **Pass** — no-changes → reopen still shows blank vs Use saved favorite | `evidence/902595-A1-…`, `902595-A2-…` |
| B | **Pass** — same reopen before exception | same as A2 |
| C | **Pass** — after exception, reopen skips favorite screens → fund lineup (11 funds; XXXXX on page 2) | `evidence/902595-C1-…`, `902595-C2-…` |
| D | Pass (prior 902307) | not re-walked |

Submit not clicked. Portal token not stored.

## What this task adds (vs 902307)

Yesterday’s 902307 covered: favorite + **I’d like to make edits** → second open **skips** favorite selection.

This task covers the opposite control and the exception-fund path:

1. Favorite + **Use this favorite with no changes** → continue, do not Submit → reopen → favorite selection **still shown**.
2. On Partner / IST Dashboard, **add an exception (non-eligible) fund** to that investment → reopen → favorite selection **skipped / not allowed**.

## Business cases

| # | Setup | Reopen expectation |
| --- | --- | --- |
| A | First open: Use saved favorite → **Use with no changes** → continue past lineup, no Submit | Favorite vs blank choice **still available** |
| B | Same investment after Case A close | Same as A (still allow favorites) |
| C | Dashboard / API adds exception (non-eligible) fund, then reopen | Favorite selection **skipped**; do not offer Use Saved Favorite / blank list |
| D (regression from 902307) | Favorite → **I’d like to make edits** → past fund screen → reopen | Favorite selection **skipped** (already Pass) |

## How to add the exception fund

Task text: find the investment on the **IST Dashboard** (Partner Dashboard → DIGITAL IST PLANS → View → Add non-eligible funds).  
QA API equivalent (same backend): `PUT /onboarding/api/investments/{id}/noneligiblefunds` with ticker not already in the eligible lineup. Prefer Dashboard when signed in; API is acceptable for reproducibility if Dashboard needs Swapnil.

## Out of scope

- Saving exception funds into a favorite (that was story 888056).
- Submit on Review.
- Storing portal tokens.
