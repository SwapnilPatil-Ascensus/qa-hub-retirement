# RAV-G2-SB-02 — ShareBuilder simulator — no submit (guard case)

| Field | Value |
| --- | --- |
| **Suite (local)** | `02-doe-group-2` |
| **TFS case id** | _pending_ |
| **Priority** | P0 guard |
| **Related** | RAV-G2-SB-01 |
| **Last run** | _not run_ |

## Purpose

Regression guard: P0 runs must **not** create ShareBuilder onboarding + emails unless explicitly scheduled (G2-SB-03 future).

## Steps

1. **Action:** Execute RAV-G2-SB-01 through field fill.  
   **Expected:** Submit button not clicked.

2. **Action:** Close tab without submit.  
   **Expected:** No new onboarding email storm.

## Pass criteria

No purchase submitted.
