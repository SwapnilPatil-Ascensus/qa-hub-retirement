# RAV-IST-FAV-01 — IST favorites — edit path

| Field | Value |
| --- | --- |
| **Suite (local)** | `04-ist-advisor-app` |
| **TFS case id** | _pending_ |
| **Command center** | **23** Custom (favorite-capable) |
| **Story reference** | 902002 favorites second-run behavior |
| **Last run** | _not run_ |

## Reference screenshot

![Favorites preview — QA](../_shared/reference-screens/ist/ist-favorites-reference.png)

## Steps

1. **Action:** Start CC23 walk with a saved favorite available (create favorite on prior run or use team investment).  
   **Expected:** Favorite selection or **Use saved favorite** path appears when applicable.

2. **Action:** Choose **I'd like to make edits** (or equivalent).  
   **Expected:** Fund lineup still shows funds — not blank.

3. **Action:** Change a fund or model; save; navigate toward Review.  
   **Expected:** Edits persist; **do not Submit**.

4. **Action:** Reopen same investment (second session).  
   **Expected:** Per 902002 — after edits, behavior documented in story (no silent blank list).

## Pass criteria

Favorite + edit path preserves lineup integrity through Review approach.