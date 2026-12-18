# RAV-G1-DASH-01 — Onboarding dashboard (read-only)

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/04-dashboard-shared` |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Environment** | QA |
| **Last run** | _not run_ |

## Test data

| Item | Value |
| --- | --- |
| Dashboard entry | Sign in to Unqork G1 app, open **Onboarding Plans** / dashboard (see [QA-LINKS.md](../../_shared/QA-LINKS.md)) |
| Unsigned user | Incognito may show skeleton / “Not found / Page 1 of 0” — expected |

## Steps

1. **Action:** Sign in with team QA Unqork user (password via vault / team — not in repo).  
   **Expected:** Auth succeeds on `retsupport-qax`.

2. **Action:** Navigate to onboarding **dashboard** (Follow up / Individual(k) tabs).  
   **Expected:** **Onboarding Plans** (or equivalent) with tabs **Follow up** and **Individual(k)**.

3. **Action:** Read-only browse — do not delete or modify plans.  
   **Expected:** Grid or list loads (may be empty); no persistent error.

4. **Action:** Switch between tabs.  
   **Expected:** Tab content renders or empty state; no spinner hang.

## Pass criteria

Signed-in dashboard shows expected chrome and tabs.

## After run

Update **Last run**; screenshot optional `evidence/dashboard-tabs.png`.