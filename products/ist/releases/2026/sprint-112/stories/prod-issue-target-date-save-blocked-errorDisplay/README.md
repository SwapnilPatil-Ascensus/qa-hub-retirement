# PROD issue — Target Date save blocked (`errorDisplayTargetDateSeries`)

| Field | Value |
| --- | --- |
| Type | Production issue — QA reproduction |
| Product | IST |
| Sprint | 112 · 2026 |
| Reported by | Jodi Morrison |
| Eng / chat | Diego Travieso, Erik Youdal, Aashay Bhargava |
| PRO investment (do not open from agent) | `b850afa0-6ec1-4749-9d1e-4cb05c1b16d6` |
| PRO proposal | `3694366` |
| Date | 2026-12-14 |

## Symptom (PRO)

- Advisor cannot **Save and continue** on **Create target date series**.
- Screen looks filled; button does nothing; no visible error.
- Diego: Unqork validation blocks save; Back still works.
- Aashay: `errorDisplayTargetDateSeries` is `""` instead of `"no"`.

## Hypothesis (ties to Plan Default spike)

Unqork requires `errorDisplayTargetDateSeries = "no"` to allow save.  
If Deleted/Editable flags are **missing** and the decision table leaves errorDisplay **empty** (not `"no"`), save is silently blocked.

## Files

| File | Use |
| --- | --- |
| `observations.md` | Live log |
| `manual-repro-steps.md` | Exact steps for manual QA |
| `*-QA-Report.html` | Color report + evidence |
| `evidence/from-teams/` | Chat + PRO UI screenshots (context only) |
| `evidence/qa/` | QA walk screenshots |
| `evidence/dev/` | Dev API ids + Unqork “investment not found” shots |

### Dev note (2026-12-14)

Created CC 23 on `internal-api-dev` (`843b70e7-…` / `261214181641`). Dev Unqork returned **Investment ID is not active or could not be found**. Portal OIDC blank in Cursor. Target Date walk not started on Dev — use QA after SSO.

**Hard rule:** Agent never opens PRO hosts. PRO id is for reference only.
