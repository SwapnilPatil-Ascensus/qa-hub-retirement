# Manual repro steps — Target Date save blocked

**Goal:** Reproduce in **QA** (or **Dev** if Unqork can resolve the investment) the PRO symptom where **Save and continue** on Create target date series does nothing, with `errorDisplayTargetDateSeries = ""` instead of `"no"`.

**Do not open PRO.** PRO investment `b850afa0-6ec1-4749-9d1e-4cb05c1b16d6` / proposal `3694366` is reference only.

**Stop before Submit** on Review.

---

## Ready QA investment (created 2026-12-14)

| Field | Value |
| --- | --- |
| Command center | `23` (Ascensus · Custom · Startup) |
| Proposal | `261214180412` |
| Investment | `14ecb0f1-55fc-43f1-8a35-d8d946ebf685` |
| Business | QA SWP 1214 PRO TD Save Block (scenario C23) |
| Open | IST Studio / scenario portal link, **or** Unqork loadingpage with investmentId (no token in files) |

First open was attempted by the agent; Unqork OIDC SSO blocked in Cursor browser — **Swapnil must sign in**, then continue from Step 1 (or recreate a fresh C23 if the link is spent).

---

## DEV investment (tried 2026-12-14 — blocked)

| Field | Value |
| --- | --- |
| API | `internal-api-dev.ascensus.com` (POST/GET worked) |
| Unqork | `retsupport-devx.unqork.io` |
| Command center | `23` |
| Proposal | `261214181641` |
| Investment | `843b70e7-6db8-459a-81b0-7a2a10090755` |
| Result | After Unqork Employee Login, loadingpage → **Investment ID is not active or could not be found** |
| Portal | `internal-api-dev` …/portal/investments → OIDC blank in Cursor |

**Do not expect Dev loadingpage alone to work** until eng confirms Unqork Dev service ↔ API store. Prefer QA for the Target Date repro. Evidence under `evidence/dev/`.

---

## Walk A — Happy-looking Target Date (expect silent block if flag stays "")

1. Open the QA portal link (one IST tab only).
2. Landing → **Let's do it**.
3. Favorites:
   - Prefer: **Start with a blank fund list** (matches one PRO flag), **or**
   - Use a saved favorite → **I'd like to make edits** (matches other PRO flags).
4. Build fund lineup with at least 3 funds (e.g. `VFIAX`, `VTSAX`, `VBTLX`). Commit each ticker with Enter / click.
   - Optional closer to PRO UI: Schwab Target Index funds if they resolve on CC 23 (`SWYDX`…`SWYPX`).
5. Models: keep Custom path; create simple models or continue per flags.
6. Plan Default: choose **Target date series**.
7. On **Create target date series**:
   - Years based on: Retirement Year (or Birth Year).
   - First End Year + Year Increment (e.g. 2027 / 5) as on PRO screenshot.
   - Fill Target Date Default Funds rows so the grid looks complete.
   - Set Plan Default for no DOB.
   - Auto-transfer: Yes (as PRO).
8. **Before** Save and continue — in browser console / Unqork submission (or Data Read Model if available), record:

```text
errorDisplayTargetDateSeries
planDefaultElectionDeleted
planDefaultElectionEditable
ageBandsDefault / ageBasedDefaults (name as shown)
```

9. Click **Save and continue**.
10. Record: advances? stays? any error banner? LogRocket session id if used.

### Pass / Fail for this walk

| Result | Meaning |
| --- | --- |
| Button does nothing **and** `errorDisplayTargetDateSeries === ""` | **Reproduced** Aashay’s root cause |
| Advances when flag is `"no"` | Control path OK |
| Button does nothing but flag is `"no"` | Different validation — capture console / network |

---

## Walk B — Favorite + edits (closer to Jodi’s blob)

1. Fresh investment (new proposal — do not reuse spent first-open).
2. Use saved favorite (any with target-date-ish lineup if available) → **I'd like to make edits**.
3. Optionally remove/add funds, then continue to Plan Default → Target date series.
4. Same console checks as Walk A before Save and continue.
5. Also note favorite-related Data Read Model keys if visible:
   - `fundLineupFavoriteNameSet`
   - `fundLineupFavoriteEditorAsIs`
   - `fundLineupFavoriteElection`

---

## Walk C — Force-check (optional, after Walk A/B)

Only if product/dev agrees. On Create target date series, in Unqork submission data:

1. Observe current `errorDisplayTargetDateSeries`.
2. If it is `""`, set it to `"no"` and retry Save and continue.
3. If it then advances → proves gate. Revert note in observations (do not leave PRO-like dirty state undocumented).

---

## Evidence to capture

| Shot | What |
| --- | --- |
| Favorites choice | Blank vs Use favorite / edits |
| Fund lineup | Funds used |
| Plan Default type | Target date series selected |
| Create target date series | Full grid (like PRO Schwab shot) |
| Console / Data Read Model | `errorDisplayTargetDateSeries` value |
| After Save click | Same page vs next page |

Never paste portal `token=` into evidence files or chat that gets filed.
