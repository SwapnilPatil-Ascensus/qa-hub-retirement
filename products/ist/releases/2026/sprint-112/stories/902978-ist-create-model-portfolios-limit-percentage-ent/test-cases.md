# Test cases — 902978

Environment: **QA only**. Retest 2026-12-11. Submit was not clicked.

## Summary

| Id | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- |
| TC-902978-001 | Negative | More than two decimals cannot be typed | High | Pass |
| TC-902978-002 | Positive | Whole number and one / two decimals still work | High | Pass |
| TC-902978-003 | Negative | Longer entry does not keep extra digits | Medium | Pass with observation |
| TC-902978-004 | Data | Column total uses two-decimal values; continue still needs 100% | High | Pass |
| TC-902978-005 | Regression | Fixed Mercer Review Growth still green 100% | Medium | Pass |

## Cases

### TC-902978-001 — More than two decimals cannot be typed

| | |
| --- | --- |
| AC | AC1, AC3 |
| Command center | 23 (Custom models) |
| Investment | `55f7cb40-ee59-4b9d-ad05-3e2884ac13e1` |

**Result:** Pass  
**Comment:** Typing `20.12999999` left the focused value at `20.12`. Extra digits after `20.12` did not change it. The committed cell showed `20.12%`. Typing `33.33999` stayed `33.33` while focused.  
**Evidence:** `evidence/04-first-open-hard-stop-20-12.png`, `evidence/09-hard-stop-20-12.png`, `evidence/17-hard-stop-33-33.png`

### TC-902978-002 — Shorter decimals still work

| | |
| --- | --- |
| AC | AC2 |
| Command center | 23 |

**Result:** Pass  
**Comment:** `20` committed as `20%`, `20.1` as `20.1%`, and `20.12` as `20.12%`.  
**Evidence:** `evidence/05-committed-20.png`, `evidence/06-committed-20-1.png`, `evidence/08-committed-20-12.png`

### TC-902978-003 — Longer entry does not keep extra digits

| | |
| --- | --- |
| AC | AC3 |
| Command center | 23 |

**Result:** Pass with observation  
**Comment:** Bulk entry of `33.456789` became `33.45` while the cell was still focused, then committed as `33.45%` with Conservative total `33.45%`. A real clipboard paste was not delivered by the automation, so paste itself was not independently shown.  
**Evidence:** `evidence/10-bulk-entry-33-45.png`, `evidence/11-total-33-45.png`

### TC-902978-004 — Totals and continue

| | |
| --- | --- |
| AC | AC4 |
| Command center | 23 |

**Result:** Pass  
**Comment:** `0.1 + 0.2 + 99.7` displayed green `100%`. Three `33.33%` cells totaled red `99.99%`. `99.19%` and `98.19%` stayed red. `60% + 50%` totaled red `110%`. Save and continue stayed on the page while a used column was short of or over 100%. After four models totaled green 100%, Save and continue advanced. Submit was not clicked.  
**Evidence:** `evidence/16-total-green-100.png`, `evidence/18-growth-99-99-red.png`, `evidence/22-continue-blocked-over.png`, `evidence/25-continue-advanced.png`

### TC-902978-005 — Fixed Review regression

| | |
| --- | --- |
| AC | AC5 |
| Command center | 288 |
| Investment | `b3a9197e-d54d-4ed6-83ab-ce7f0e134dcf` |

**Result:** Pass  
**Comment:** Review model portfolios Growth is `4.8%`, `38.4%`, `20%`, `6.4%`, `9.6%`, `20.8%`. The total displays green `100%`. Page text has no `99.999`. Review lists the same Growth percentages. Submit was not clicked.  
**Evidence:** `evidence/31-c288-growth-green-100.png`, `evidence/32-c288-review-growth.png`
