# Test cases — 907423 (Sprint 113)

| Id | Type | Title | Result |
| --- | --- | --- | --- |
| TC-907423-001 | Boundary | Two ticker characters — no lookup | Pass |
| TC-907423-002 | Positive | Three ticker characters — VFI shows VFIAX | Pass |
| TC-907423-003 | Positive | Four-plus ticker characters — VFIAX | Pass |
| TC-907423-004 | Positive | Three fund-name characters — 500 | Pass |
| TC-907423-005 | Regression | Available funds VFI includes VFIAX | Pass |
| TC-907423-006 | Positive | Fresh C23 investment — VTS shows VTSAX | Pass |
| TC-907423-007 | Observation | Search responsiveness at 3 chars | Pass |

## TC-907423-001

**Steps:** Build a fund lineup → ticker search → type `VF`.  
**Expected:** No results list.  
**Actual:** Dropdown empty. **Pass.**

## TC-907423-002

**Steps:** Type `VFI` after opening add-fund search.  
**Expected:** Results including VFIAX without a 4th character.  
**Actual:** AVFIX, IVFIX, VFIAX, VFICX, … **Pass.** Evidence `evidence/02-three-chars-vfi-results.png`.

## TC-907423-003

**Steps:** Continue to `VFIAX` or type full ticker.  
**Expected:** Results still work.  
**Actual:** Search runs; VFIAX selectable. **Pass.**

## TC-907423-004

**Steps:** Switch to Search by fund name → type `500`.  
**Expected:** Name results at 3 characters.  
**Actual:** Long list including Vanguard S&P 500 ETF. **Pass.** Evidence `evidence/04-fund-name-three-chars-500.png`.

## TC-907423-005

**Steps:** Browse available funds → search `VFI` → Search.  
**Expected:** VFIAX findable here and in inline search.  
**Actual:** VFIDX, VFICX, VFIAX on filtered grid. **Pass.** Evidence `evidence/03-available-funds-vfi-match.png`.

## TC-907423-006

**Steps:** Open fresh investment `c193c07d-dfa5-43e0-b71f-00c3cd42672a` on fund lineup → type `VTS`.  
**Expected:** VTSAX in results.  
**Actual:** JVTSX, VTSAX, VTSIX, … **Pass.**

## TC-907423-007

**Steps:** Compare time-to-results after 3rd character vs 5 characters.  
**Expected:** No meaningful extra lag.  
**Actual:** ~2s both; acceptable. **Pass.**