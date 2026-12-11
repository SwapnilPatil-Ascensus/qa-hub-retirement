# Test cases — 904337

QA 2026-12-10. CC 23 Custom. Investment `bed14572-0187-4804-986b-69f189ec7043`. Proposal `261210105221`. Submit not clicked.

| Case | Scenario | Expected | Actual | Result |
| --- | --- | --- | --- | --- |
| TC-904337-001 | Open Build a fund lineup | Empty grid and Upload a file | Empty grid shown | Pass |
| TC-904337-002 | Upload Fund lineup template.xlsx | Funds load | 40 funds added | Pass |
| TC-904337-003 | ZGFAX / ZGFIX long names | Wrap inside FUND NAME | Names wrap to three lines and stay in the column | Pass |
| TC-904337-004 | Long category | Wrap inside MSTAR CATEGORY | Global Large-Stock Growth wraps | Pass |
| TC-904337-005 | Wrapped headers | Values stay under the header | MSTAR RATING, MIN. INVEST., SHARE CLASS wrap; values stay under them | Pass |
| TC-904337-006 | Header vs cell position | Same left edge and width | 15 columns, difference 0 px | Pass |
| TC-904337-007 | Page 2 | Wrap and alignment hold | VTIAX through VTTVX wrap; aligned | Pass |
| TC-904337-008 | Page size 25 and 50 | All rows stay aligned | 25 rows and 40 rows, difference 0 px | Pass |
| TC-904337-009 | Horizontal scroll | Later columns stay under headers | YTD through 12B-1 CURRENT aligned | Pass |
| TC-904337-010 | Sort by FUND NAME | Alignment holds | Difference 0 px | Pass |
| TC-904337-011 | Delete WTRIX | Count 39; alignment holds | 39 funds added; aligned | Pass |
| TC-904337-012 | Add WTRIX back | Count 40; alignment holds | 40 funds added; aligned | Pass |
| TC-904337-013 | Width 768 px | Columns still align | Difference 0 px | Pass |
| TC-904337-014 | Back before save, re-upload | Re-upload wraps and aligns | Returned to 0 funds; re-upload restored 40 aligned funds | Pass |
| TC-904337-015 | Save and continue | Grid remains usable after the minimum dialog | WWIAX minimum dialog; return keeps 40 aligned funds | Pass |
| TC-904337-016 | Toolbar at 768 px | Record if labels collide | Fund count overlaps Upload new file | Observation |
