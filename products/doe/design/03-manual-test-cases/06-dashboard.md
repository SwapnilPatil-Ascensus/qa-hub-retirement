# 06 — Dashboards (internal and partner)

> Area code `DSH`. Group 1 dashboard heading is **Onboarding Plans** with tabs **Follow up** and **Individual(k)**; columns PLAN, START DATE, TIME, SPONSOR, DUPLICATE EIN; chart tiles above `[Seen]`. Without a signed-in user it shows loading skeletons then "Not found / Page 1 of 0" `[Seen]`. Related releases: Resolve Hardstop, Sponsor History, Cancel/Extend/Reactivate, CSV export, partner filter, full text search, DCA partner dashboard `[Doc]`. Accounts: personal or service accounts per role (never shared passwords); partner-user accounts are Q8.

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-DSH-001 | Dashboard requires sign-in | P1 | Sec | P1 | Seen | No signed-in user | 1. Open the dashboard URL | 1. No plan data is shown; sign-in is required or an empty state with no data is displayed |
| TC-DSH-002 | Internal user sees the dashboard | P1 | Smoke | P1 | Doc | Internal dashboard account | 1. Sign in and open the dashboard | 1. Onboarding Plans heading, chart tiles, tabs and the table are displayed |
| TC-DSH-003 | Tabs Follow up and Individual(k) | P1 | Func | P1 | Seen | Signed in | 1. Click each tab | 1. Table content changes to match the tab and counts agree with the tab |
| TC-DSH-004 | Table columns and sorting | P2 | Func | P2 | Seen | Signed in | 1. Check the column headers<br>2. Sort by start date | 1. Columns are PLAN, START DATE, TIME, SPONSOR, DUPLICATE EIN<br>2. Rows reorder correctly |
| TC-DSH-005 | Partner filter | P2 | Func | P2 | Doc | Signed in as internal user | 1. Select a partner in the filter | 1. Only that partner's plans are listed |
| TC-DSH-006 | Full text search | P2 | Func | P2 | Doc | Signed in; known onboarding | 1. Search by sponsor name<br>2. Search by EIN | 1. Matching row is listed<br>2. Matching row is listed |
| TC-DSH-007 | Pagination | P3 | Func | P2 | Doc | More plans than one page | 1. Go to the next page and back | 1. Rows change and counts are consistent |
| TC-DSH-008 | Status shows in-progress versus expired correctly | P2 | Func | P3 | Doc | Plans in different states | 1. Compare displayed status with the expected state | 1. In-progress and expired statuses are correct (earlier defect) |
| TC-DSH-009 | Plan modal shows plan details | P2 | Func | P2 | Doc | Signed in; existing plan | 1. Open a plan | 1. Modal shows key details and the data view for internal users |
| TC-DSH-010 | Cancel a plan with a reason | P2 | Func | P3 | Doc | Plan eligible for cancellation; flag on | 1. Click Cancel<br>2. Enter reason and detail<br>3. Confirm | 3. Status changes to Cancelled, the reason is recorded and the cancellation email is sent |
| TC-DSH-011 | Extend a plan | P2 | Func | P3 | Doc | Plan near expiry | 1. Click Extend and confirm | 1. Expiry date moves out and the action is recorded |
| TC-DSH-012 | Reactivate a plan | P2 | Func | P3 | Doc | Cancelled or expired plan | 1. Click Reactivate and confirm | 1. Plan returns to an active state |
| TC-DSH-013 | Resolve a hard stop | P1 | Func | P3 | Doc | Plan under Follow up due to duplicate EIN | 1. Open the plan<br>2. Resolve the hard stop | 2. Plan leaves Follow up and the flow can proceed |
| TC-DSH-014 | Allow duplicate EIN action | P2 | Func | P3 | Doc | Internal user; duplicate EIN plan | 1. Use Allow duplicate EIN | 1. Duplicate EIN indicator and state update as defined |
| TC-DSH-015 | Sponsor history | P3 | Func | P3 | Doc | Sponsor with prior onboardings | 1. Open sponsor history | 1. Previous onboardings for the sponsor are listed |
| TC-DSH-016 | CSV export contents | P2 | Func | P3 | Doc | Signed in; plans listed | 1. Click Export | 1. File downloads with the expected columns and rows matching the table |
| TC-DSH-017 | Partner user sees only their own partner's plans | P1 | Sec | P2 | Doc | External partner account | 1. Sign in as the partner user<br>2. Review the list and filters | 2. Only that partner's plans are visible; no other partner can be selected |
| TC-DSH-018 | Analytics chart totals match the list | P2 | Func | P3 | Guess | Signed in | 1. Compare tile counts with the filtered list | 1. Counts agree |
| TC-DSH-019 | Actions disabled where flags require | P3 | Func | P3 | Doc | Feature flags set to off | 1. Open a plan | 1. Cancel and extend actions are not available when the flag is off |
| TC-DSH-020 | IST dashboard hidden when flag is off | P4 | Func | P4 | Doc | IST dashboard flag off | 1. Open the dashboard | 1. IST area is not shown |
| TC-DSH-021 | Loading and empty states | P3 | Func | P3 | Seen | Signed in with no data for a filter | 1. Apply a filter with no results | 1. A clear empty state is shown rather than endless loading |
| TC-DSH-022 | Dashboard access via expired session | P2 | Sec | P3 | Guess | Signed-in session expired | 1. Reload the dashboard after expiry | 1. User is asked to sign in again with no data exposed |
