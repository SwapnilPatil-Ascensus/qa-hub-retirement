# Test plan - 902002 Favorites second-runthrough

Environment: **QA only**.

## 1. Objective

Confirm that after editing a favorite-driven investment, a later open skips the Use Saved Favorite screen so edits are not overwritten.

## 2. Scope

### In scope

| Story | What is being verified |
| --- | --- |
| 902002 | Skip favorite choice after edits; preserve fund lineup |

### Out of scope

- Submit on Review
- PRO
- Fixing target-date series UI (logged only)
- Filing TFS bugs (draft only)

## 3. Approach

| Type | Coverage |
| --- | --- |
| Positive | First open favorite + edits |
| Resume | Second/third open skip |
| Boundary | AC4 control (Not run this pass) |
| Regression | Continue to Review; no Submit |
| Other findings | Target date Year Increment / Invalid Option |

## 4. Test data

| Need | CC | How | Notes |
| --- | --- | --- | --- |
| Retest walk | 23 | IST Studio / existing link | proposal 261207141103 |

## 5. Entry / exit

- Entry: 902004 Done, 902007 Done, QA link available.
- Exit: AC1 Pass with evidence; HTML + DOCX + paste comment ready; Submit not clicked.
