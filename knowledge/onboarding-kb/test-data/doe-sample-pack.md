# DOE sample test-data pack (QA)

Synthetic only. Never real SSNs. Never store OTPs here.

## Rules

1. Unique EIN every new plan in QA (`XX-XXXXXXX`).
2. Synthetic SSN uses `900` area when a form needs one.
3. Phone masks format on blur — type one field at a time.
4. After CRD lookup, verify whether Name locks.
5. Record used names/EINs in `knowledge/team-ravens/02-doe-product/qa-tester-profile.md` after a run.

## Suggested QA naming

| Field | Pattern |
| --- | --- |
| Business / plan name | `QA SWP <MMDD> <group> <case>` |
| Advisor | Swapnil Patil / swapnil.patil@ascensus.com when allowed |
| Sponsor email | Use the QA mailbox already verified for DOE |

## Production release sample data

Production checkout uses:
- **Click-to-copy pack:** `products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md` (QA Hub → DOE → Road to PRO test data)
- **Rules:** `products/doe/Docs/PROD-TEST-DATA-STANDARD.md`

Swapnil runs PRO manually. Agents never open PRO hosts.

## Group quick picks

### Group 1 partners to exercise

Ameriprise, J.P. Morgan, Pershing, Ascensus, State Farm (see `products/doe/qa-links.md`).

### Group 2

- BAML initialize portal
- ShareBuilder SoloK Plus on partner-site

### Group 2.2

Sales Portal QA → offering `Dynamic:Ascensus` (Individual(k) / Group / Raymond James fee-form variants as needed).
