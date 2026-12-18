# Shared step — Sales Portal QA sign-in

Use as TFS **Shared Steps** work item. Self-contained.

## Steps

1. Open https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 in Chrome or Edge on the corporate network.  
   **Expected:** Sales Portal module loads or Unqork sign-in page appears.

2. If prompted, sign in with the **team QA Unqork / Sales Portal test user** (credentials from team password vault — not stored in test cases).  
   **Expected:** Sales Portal field cascade is visible (plan type, partner, valuation, channel, installation).

3. Confirm host is QA (`retsupport-qax`). Do not use production Unqork.  
   **Expected:** URL contains `retsupport-qax`.