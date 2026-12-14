# Observations — PRO Target Date save blocked

Updated live during QA / Dev reproduction. PRO never opened by agent.

## PRO report (Jodi)

| Field | Value |
| --- | --- |
| Investment | `b850afa0-6ec1-4749-9d1e-4cb05c1b16d6` |
| Proposal | `3694366` |
| Symptom | Save and continue on Create target date series does nothing |
| Blob note | ageBandsDefault / age-based defaults missing or not saved |
| Favorite | `Target + Index,Active` |
| Flags seen | Favorite New Yes; Editor “I'd like to make edits”; Election “Start with a blank fund list”; Transfer flags TRUE |

## Team chat (Diego / Jodi / Erik / Aashay)

1. Diego: can user go back and save missing age-based defaults?
2. Jodi: No — screen does nothing (watched in LogRocket).
3. Erik: no PRO Unqork log access.
4. Diego: same experience; Back works; Unqork validation blocks save; no useful browser console messages.
5. **Aashay (root cause lead):** `errorDisplayTargetDateSeries` is `""` instead of `"no"`. Investigating further.

## Hypothesis

Save is gated on `errorDisplayTargetDateSeries === "no"`.  
Empty string `""` fails the gate with **no visible error** — matches PRO and Diego.

Ties to Plan Default spike: when `planDefaultElectionDeleted` / `Editable` are missing (null), Unqork “empty” row may leave `errorDisplayTargetDateSeries` blank instead of writing `"no"`.

## QA reproduction investment

| Field | Value |
| --- | --- |
| Investment | `14ecb0f1-55fc-43f1-8a35-d8d946ebf685` |
| Proposal | `261214180412` |
| CC | 23 |
| Open (no token) | Unqork loadingpage + investmentId + userRole=Advisor |
| Status | First open blocked on OIDC SSO in Cursor browser |

## DEV attempt (2026-12-14 ~18:16 EST)

| Field | Value |
| --- | --- |
| API | `https://internal-api-dev.ascensus.com/onboarding/api` (POST/GET OK) |
| Unqork | `retsupport-devx.unqork.io` |
| Command center | 23 |
| Proposal | `261214181641` |
| Investment | `843b70e7-6db8-459a-81b0-7a2a10090755` |
| Business | DEV SWP TD Save Block 261214181641 |
| Portal host | `internal-api-dev.ascensus.com/onboarding/portal/investments` (token not stored) |
| Also tried (QA id on Dev host) | `92784353-610c-4ea2-9f20-2ad058fdc9c6` / proposal `261214181628` |

### Dev walk log

| Time | Step | Result |
| --- | --- | --- |
| 2026-12-14 | POST C23 on **internal-api-dev** | Investment `843b70e7-…` · proposal `261214181641` · In Progress |
| 2026-12-14 | Open Dev Unqork loadingpage (Employee Login session) | Loading → modal **“Investment ID is not active or could not be found.”** |
| 2026-12-14 | Open QA-created id `92784353-…` on Dev Unqork host | Stuck on “This may take a moment” (no Landing) |
| 2026-12-14 | Open Dev portal token link | Redirect → `auth/oidc/onboarding-portal-sso` · **blank page** in Cursor browser |
| 2026-12-14 | Capture errorDisplay / Save on Target Date | **Not run** — never reached Landing / Target Date on Dev |

Evidence: `evidence/dev/01-dev-loading.png`, `evidence/dev/02-dev-investment-not-found.png`, `evidence/dev/00-investment-ids.json`.

### Dev finding (important)

Dev Unqork loadingpage with a freshly created **Dev API** investment returns **Investment ID is not active or could not be found** after Employee Login.  
That means either (a) Dev Unqork Onboarding API service is not pointed at the same `internal-api-dev` store we POSTed to, or (b) portal-OIDC context is required and Cursor cannot complete SSO. Ask Aashay/Himanshu which service Dev IST uses before treating Dev as a repro path.

## Walk log (QA)

| Time | Step | Result |
| --- | --- | --- |
| 2026-12-14 | Created QA C23 | Investment `14ecb0f1-55fc-43f1-8a35-d8d946ebf685` · proposal `261214180412` |
| 2026-12-14 | Open portal link in Cursor browser | Redirect → Unqork OIDC SSO; page blank/black |
| 2026-12-14 | Continue UI walk | **Blocked — need Swapnil sign-in** |
| — | Capture errorDisplay on Create target date series | Not run |
| — | Save and continue silent-block check | Not run |

## Analysis (no PRO open)

1. Jodi’s UI shows a fully populated Target Date series; save still fails → not a “user left grid empty” problem alone.
2. Diego: validation prevents save; Back works; console quiet → matches a **flag gate**, not a thrown exception.
3. Aashay: `errorDisplayTargetDateSeries = ""` vs required `"no"` → **direct root cause lead**.
4. Spike matrix: if Deleted/Editable are missing and the decision row writes **blank** for errorDisplay (instead of `"no"`), this PRO symptom is exactly what you get.
5. Favorite + blank + edits flags together suggest multiple visits; may leave errorDisplay uninitialized.
6. **Dev is not yet a usable repro path** from this machine until portal SSO works or Unqork↔API wiring is confirmed.
