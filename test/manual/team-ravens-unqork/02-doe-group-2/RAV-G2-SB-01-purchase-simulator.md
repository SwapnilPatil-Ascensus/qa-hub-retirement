# RAV-G2-SB-01 — ShareBuilder purchase site simulator loads

| Field | Value |
| --- | --- |
| **Suite (local)** | `02-doe-group-2` |
| **TFS case id** | _pending_ |
| **Automated twin** | `ShareBuilderPortalLinkTests.cs`, `ShareBuilderDoeExperienceTests.cs` |
| **Atlas** | [FIELDS-SHAREBUILDER.md](../../../../knowledge/onboarding-kb/doe/group2/FIELDS-SHAREBUILDER.md) |
| **URL** | https://retsupport-qax.unqork.io/app/partner-site |
| **Last run** | _not run_ |

## Test data (fill only — do not submit)

| Field | Example |
| --- | --- |
| Name / email / phone | Swapnil Patil · swapnil.patil@ascensus.com |
| Business / address | Unique QA business · ADDR-01 |
| EIN | New synthetic |
| IK vs Group | Select each radio in separate run if needed |
| Transfer | Y/N visible |

## Steps

1. **Action:** Open partner-site simulator.  
   **Expected:** Form imitating ShareBuilder purchase POST fields loads.

2. **Action:** Confirm fields: business, EIN, group vs IK, transfer, bank, model portfolio, etc.  
   **Expected:** Matches atlas; **Submit Purchase** visible.

3. **Action:** Fill sample data; **do not** click **Submit Purchase** (see RAV-G2-SB-02).

## Pass criteria

Simulator form complete and ready; no submit.