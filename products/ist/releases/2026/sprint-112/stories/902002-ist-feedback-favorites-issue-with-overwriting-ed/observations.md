# Observations - 2026 sprint 112 / 902002

**Story verdict is Pass.** Items below are **not** failures of 902002. Call them out separately in the TFS comment.

## 1. Defects (candidates — not filed by the agent)

| Id | Story | Severity | Title | Steps | Expected | Actual | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D-1 | *out of scope* (target date) | 3 | Target Date Default Funds shows `*Invalid Option*` when Year Increment changes | On Create target date series, change Year Increment 3 → 5 | Fund name cells stay valid / series regenerates cleanly | Accessibility tree shows `*Invalid Option*` in TARGET DATE DEFAULT FUNDS while tickers LIYIX…LINIX remain. Changing First End Year / Back+forward can clear or rebuild the grid. | `evidence/03-target-date-invalid-option-year-increment.png` |

Severity: 3 = wrong behaviour with workaround (change dropdown again / Back and re-enter).

## 2. Observations

| Id | Story | Observation | Why it matters | Evidence |
| --- | --- | --- | --- | --- |
| O-1 | 902002 | Second/third open returns to landing ("Let's get started") only — no edit/continue modal. After Let's do it, favorite screens are skipped. | Matches story intent; confirms resume UX. | `evidence/01-second-open-landing-only.png` |
| O-2 | *out of scope* | During Save and continue on target date, grid cells briefly show `*Invalid Option*` even when Year Increment stays 3; navigation still proceeded to FFR this pass. | Aligns with Swapnil's "stuck on target date until dropdown change" note; not always a hard stick. | Walk DOM during save |
| O-3 | *out of scope* | After Year Increment 5 → 3, the target-date grid went empty (headers only) until Back to plan default and Save again rebuilt bands with tickers. | Same family as D-1; can look like a stuck page. | Walk notes |
| O-4 | *out of scope* | Swapnil reported a "fund already deleted" / tail-data style error after Back from target date. **Not reproduced** on this retest (Back from target date returned to plan default cleanly). | Worth keeping on the radar if it returns. | Not captured |
| O-5 | 902002 | After FFR Save and continue, walk landed on Review (Save Favorite step not observed as a separate stop this pass — favorite already existed). | Outside story AC; Submit still not clicked. | `evidence/04-review-stop-before-submit.png` |

## 3. Recommendations

| Id | Recommendation | Reason | Suggested owner | Effort |
| --- | --- | --- | --- | --- |
| R-1 | File or triage D-1 separately from 902002 | Confuses favorites QA walks on CC23 Custom target date | Dev / PO | M |
| R-2 | ~~Optional: run TC-902002-004 control~~ | **Done 2026-12-08** via 902595 | QA | — |

## 4. Test coverage gaps

| Area | Why not covered | Risk |
| --- | --- | --- |
| AC4 "use with no changes" | **Closed** — Pass on 902595 walk | None |
| Dashboard UI click-path for Add non-eligible | API used (same backend); Dashboard still valid for manual recheck | Low |
| Portal secure-qa token deep-link | Used Unqork loadingpage + investmentId; no token stored | None for story AC |

## 5. Questions raised

None blocking 902002.

## 6. Task 902595 (2026-12-08) — favorites + non-eligible

| Id | Result | Notes |
| --- | --- | --- |
| A/B | Pass | Use favorite with **no changes** → reopen still offers blank vs Use saved favorite |
| C | Pass | After `PUT …/noneligiblefunds` (`XXXXX`), reopen **skips** favorite selection → fund lineup; exception on page 2 |
| D | Pass (prior) | Edit-path skip already Pass on 902307 |

Paste comment: `902595-tfs-comment.html` (not posted). Submit not clicked.
