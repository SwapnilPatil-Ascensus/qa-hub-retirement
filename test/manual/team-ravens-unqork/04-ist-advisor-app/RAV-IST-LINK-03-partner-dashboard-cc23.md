# RAV-IST-LINK-03 — Create IST record from Partner Dashboard (CC23)

| Field | Value |
| --- | --- |
| **Suite (TFS)** | `04 IST — Create investment link` |
| **Alternate to** | Swagger (LINK-01); same QA data, business UI |

## Links (QA)

| Step | URL |
| --- | --- |
| Test BOSS | https://testboss.newportgroup.com/BOSSCoreMVC/Home |
| Partner Dashboard (after BOSS path) | https://qa.newportgroup.com/partner/dashboard |
| Tab | DIGITAL IST PLANS |

FreshService **214** for Test BOSS access (Windows sign-in).

## Sample form values (Create New IST Record For Plan)

| Field | Value |
| --- | --- |
| Name | `QA RAV PD C23 {proposalId}` |
| Proposal ID | New 12-digit id (e.g. `261218140003`) |
| Product | Ascensus |
| Plan Type | 401(k) |
| Installation Type | Startup |
| Channel | Advisor Sold |
| Fiduciary Service Type | None |
| Managed Account | None |
| Compensation Type | Fee Based |

Naming habit: `QA RAV PD C23 261218140003` so dashboard search finds the row.

## Preconditions

- Must open Partner Dashboard via Test BOSS → Test Sponsor Access, then change URL to `/partner/dashboard` (opening cold shows Error Encountered).
- Do not click Reset status, Sync, Plan ID, CLIFF, or ARK actions on real rows.
- Do not click Copy IST link into a file (token); open link only in browser for test.

## Steps

1. Action: Sign in to Test BOSS; open Test Sponsor Access; navigate to `/partner/dashboard`.  
   Expected: Partner Dashboard loads (Amundi branding in QA).

2. Action: Open DIGITAL IST PLANS → Create New IST Record For Plan.  
   Expected: Dialog with fields in table above.

3. Action: Enter sample values with a new Proposal ID. Save/create.  
   Expected: New row appears In Progress in the list.

4. Action: Open View on the new row; use Copy IST link or open investment from list (share only in session, not in repo).  
   Expected: IST Unqork opens; `commandCenterCode` 23 when verified via GET or studio.

5. Action: Confirm landing shows business name; stop (wizard in other cases).  
   Expected: Record usable for RAV-IST-C23-* cases.

## Pass criteria

Dashboard-created plan exists In Progress; advisor IST link opens landing for CC23-shaped record.

## Reference

Full field list: `products/ist/Docs/PARTNER-DASHBOARD.md` (QA Hub).