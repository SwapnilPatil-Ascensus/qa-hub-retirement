# Test cases — 902978

Environment: **QA only**. Results stay Not run until the fix is in QA and walked.

## Summary

| Id | Type | Title | Priority | Result |
| --- | --- | --- | --- | --- |
| TC-902978-001 | Negative | More than two decimals cannot be typed | High | Not run |
| TC-902978-002 | Positive | Whole number and one / two decimals still work | High | Not run |
| TC-902978-003 | Negative | Paste of a long decimal does not keep extra digits | Medium | Not run |
| TC-902978-004 | Data | Column total uses two-decimal values; continue still needs 100% | High | Not run |
| TC-902978-005 | Regression | Fixed Mercer Review Growth still green 100% | Medium | Not run |

## Cases

### TC-902978-001 — More than two decimals cannot be typed

| | |
| --- | --- |
| AC | AC1, AC3 |
| Command center | 23 (Custom models) |

**Steps**
1. Open a fresh Custom investment. Build a fund lineup of at least three funds.
2. Open Create model portfolios.
3. Focus a percentage cell. Type `20.12` then try additional digits (`9`).

**Expected**
- Digits after the second decimal do not change the value.
- The cell never shows a string longer than two decimals.

**Result:** Not run  
**Evidence (current defect):** `evidence/01-create-model-allows-more-than-two-decimals.png`

### TC-902978-002 — Shorter decimals still work

| | |
| --- | --- |
| AC | AC2 |
| Command center | 23 |

**Steps**
1. Enter `20`, leave the cell.
2. Enter `20.1`, leave the cell.
3. Enter `20.12`, leave the cell.

**Expected**
- Each value is accepted and displays with normal percent formatting.

**Result:** Not run

### TC-902978-003 — Paste does not keep extra digits

| | |
| --- | --- |
| AC | AC3 |
| Command center | 23 |

**Steps**
1. Paste `20.12999999` into a percentage cell.
2. Leave the cell.

**Expected**
- Stored / displayed value has at most two decimals.
- Prefer hard stop / sanitize at input, not a silent long string.

**Result:** Not run

### TC-902978-004 — Totals and continue

| | |
| --- | --- |
| AC | AC4 |
| Command center | 23 |

**Steps**
1. Enter two-decimal values that sum to 100% on at least three model columns.
2. Enter a column that is short or over 100%.

**Expected**
- Totals match the two-decimal entries.
- Continue stays blocked while a used column is not 100%.

**Result:** Not run  
**Evidence (current over-total after chop):** `evidence/02-create-model-chops-to-two-decimals-on-blur.png`

### TC-902978-005 — Fixed Review regression

| | |
| --- | --- |
| AC | AC5 |
| Command center | 288 |

**Steps**
1. Open a Mercer Fixed investment.
2. On Review model portfolios, read the Growth total.

**Expected**
- Growth is green `100%` for 4.8 + 38.4 + 20 + 6.4 + 9.6 + 20.8.
- Page text has no `99.999`.

**Result:** Not run
