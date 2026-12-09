# Production test-data standard (DOE checkouts)

Owner: Swapnil Patil. Started 2026-11-20 for the Trakit 29415 release. Reuse it for every production checkout from now on.

**Click-to-copy release pack (Group 1 → 2.2):** open [`ROAD-TO-PRO-TEST-DATA.md`](ROAD-TO-PRO-TEST-DATA.md) in QA Hub → DOE → **Road to PRO test data**.

Why: SharePoint has no written standard for test data in production (checked 2026-11-19, see `releases/2026/sprint-111/prod-checkout-trakit-29415/07-research-and-data-convention.md`). Every personal-information field a checkout types must be easy to find later in a database or a report, and easy to tell apart from a customer's. If Team White (Anitha Moturi, Nic Kopetsky) or Erik gives us a standard, change this file to match.

All data is made up. Area `999` SSNs are never issued. No real SSN, password, code, or token goes in any file.

## The rules

| Data | Rule | Example (release 11/20, plan 1) |
| --- | --- | --- |
| Release code `MMDD` | The date of the release | `1120` |
| Plan code | `P1`, `P2`, ... in the order you run them | `P1` |
| Business name | `QA SWP <MMDD> <Partner> <Plan type>` | `QA SWP 1120 Ameriprise Transfer` |
| Partner words | `Ameriprise`, `JPM`, `Pershing`, `Ascensus G22` (Group 2.2) | `QA SWP 1120 JPM Transfer` |
| Plan type words | `Transfer` or `Startup` | `QA SWP 1120 Ascensus G22 Startup` |
| Advisor firm, when typed | `QA SWP <MMDD> <Partner> Advisors` | `QA SWP 1120 Pershing Advisors` |
| Person | `Swapnil` `Patil` | |
| Email, every role | `swapnil.patil@ascensus.com` | |
| Phone | `(714) 307-4266` | |
| Advisor CRD | `009211`. Type it with the leading zeros | `009211` |
| Dealer CRD | `009211` | |
| **SSN** | `999-<PP>-<MMDD>`, `PP` is the plan number as two digits | P1 `999-01-1120`, P2 `999-02-1120` |
| **EIN** | `<valid prefix>-999<MMDD>`. The prefix changes per plan so each EIN is different. Every EIN ends `9991120` for this release | P1 `27-9991120`, P2 `36-9991120`, P3 `45-9991120`, P4 `58-9991120` |
| Account number | `999<MMDD><P>`, 8 digits | P4 `99911204` |
| Dates | `01/01/xxxx`. Use a specific date only when the form needs it (transfer effective date, tax year end) | establishment `01/01/2018`, birth date `01/01/1980`, transfer effective date `01/01/2026` |
| Street | `<n> Fake Drive`. The number is the plan number. The advisor address is `1 Test Drive` | `1 Fake Drive` |
| City, state, zip | A real city with a matching state and zip, so the form accepts it | `Raleigh`, `NC`, `27601` |
| Prefixes for later releases | Replace `1120` with the new release date. The rest stays | `QA SWP 1204 JPM Transfer`, `999-01-1204`, `27-9991204` |

How to find it later:

- Business name: starts with `QA SWP`. Search `QA SWP%`.
- SSN: starts with `999`. Search `999%`. The last four digits are the release date.
- EIN: ends with the release suffix. Search `%9991120`.
- Email: `swapnil.patil@ascensus.com`.

Personal data is probably encrypted or masked in the databases, so a direct search by SSN may not work. The business name, email, and client number are the safe ways to find a plan. Ask Milind or Aashay which fields are searchable.

## Today's values

| | P1 Group 1 Ameriprise Transfer | P2 Group 2.2 Ascensus Startup | P3 Group 1 J.P. Morgan Transfer (optional) | P4 Group 1 Pershing Transfer (optional) |
| --- | --- | --- | --- | --- |
| Business | `QA SWP 1120 Ameriprise Transfer` | `QA SWP 1120 Ascensus G22 Startup` | `QA SWP 1120 JPM Transfer` | `QA SWP 1120 Pershing Transfer` |
| Business street | `1 Fake Drive` | `2 Fake Drive` | `3 Fake Drive` | `4 Fake Drive` |
| City, state, zip | `Raleigh`, `North Carolina`, `27601` | `Portland`, `Oregon`, `97201` | `Charlotte`, `North Carolina`, `28202` | `Madison`, `Wisconsin`, `53703` |
| EIN | `27-9991120` | `36-9991120` | `45-9991120` | `58-9991120` |
| SSN | `999-01-1120` | `999-02-1120` | `999-03-1120` | `999-04-1120` |
| Spare for any plan | EIN `38-9991120`, `62-9991120`, `71-9991120`. SSN `999-05-1120`, `999-06-1120`. Street `5 Fake Drive`, `Boise`, `Idaho`, `83702` | | | |

The full copy-paste sheet with every screen value is `releases/2026/sprint-111/prod-checkout-trakit-29415/02-test-data.md`.

## Not verified yet

- Whether PRO accepts area `999`, CRD `009211`, and `01/01/2026` as a transfer effective date. QA accepted area `900` and transfer effective date `11/16/2026`. The first PRO plan tells us.
- Whether a real EIN could collide with one of these. The form asks "Is this the right EIN?" if it does. Go Back and use a spare.
- Whether PRO runs the CRD through a lookup that returns a real advisor.

## Cleanup

Write down the client number of every plan created. After the release, email the list to Operations as "Test Plans created in PRODUCTION on <date> for Cleanup": plan id, offering key, and IK or Group per line. Rebecca Wichner (Operations) inactivates the plans in PRO. Anitha Moturi has used this process since September. Draft and recipients: `releases/2026/sprint-111/prod-checkout-trakit-29415/08-cleanup-email.md`. Still open: whether inactivating covers the Salesforce record, ARK plan, DocuSign envelope, and invoice.
