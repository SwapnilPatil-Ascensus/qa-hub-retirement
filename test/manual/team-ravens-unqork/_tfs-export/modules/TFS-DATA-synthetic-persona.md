# Shared test data — synthetic advisor / sponsor (QA)

Attach to cases as **Test Data** field or paste into Shared Step.

| Field | Example value |
| --- | --- |
| Advisor name | Swapnil Patil |
| Advisor email | swapnil.patil@ascensus.com |
| Phone on forms | (714) 307-4266 |
| Advisor CRD | 6249274 |
| Dealer CRD | 7310482 (must differ from advisor CRD on G2.2 fee forms) |
| Business name | QA SWP {MMDD} {scenario} Press — **unique each run** |
| Address | 1 Test Drive, Harrisburg, PA 17110 (or unused row from team ledger) |
| Sponsor EIN | New synthetic 72-889XXXX — **do not reuse** EINs marked used |
| NAICS (tech employer) | 541511 |
| Entity type | LLC |
| Bank ACH | Routing 011000138, account 333555222, Checking |
| Advisor fee (asset-based) | 0.5 (percentage points = 50 bps on G2.2 fee screen) |

**Never** record OTP codes, portal `token=` URLs, or SSNs in TFS.