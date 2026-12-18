# RAV-G1-LAND-07 — Ascensus Daily Fee Based IK landing and fees

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/01-landing-and-fees` |
| **Suite (TFS)** | _pending_ |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Environment** | QA — `retsupport-qax.unqork.io` |
| **Automated twin** | `Onboarding.UI.AutomationTest/Tests/DOE/AscensusDailyFeeBasedSponsorFlowTests.cs` |
| **QA URL** | [ascensus-daily-fb QA landing](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk) |
| **Last run** | _not run_ |

## Reference

- Links: [_shared/QA-LINKS.md](../../_shared/QA-LINKS.md)
- Partner matrix row: [02-qa-links-and-partner-matrix.md](../../../../../knowledge/team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md)

## Reference screenshot

On first pass, save full-page capture to `../../_shared/reference-screens/g1/g1-ascensus-daily-fb-landing.png` and embed here.

## Preconditions

- QA network / VPN. Chrome or Edge. **No PRO.**

## Test data

| Item | Value |
| --- | --- |
| Landing URL | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk |

## Steps

1. **Action:** Open the landing URL.  
   **Expected:** Unqork G1 app loads; no stuck error page.

2. **Action:** Read the main heading.  
   **Expected:** Direct Fee Based Individual(k) (allow minor copy edits).

3. **Action:** Check branding.  
   **Expected:** Ascensus partner branding. FAQ may mention advisor fee payment method.

4. **Action:** Verify employer fees on landing.  
   **Expected:** $125 / $425 / $150

5. **Action:** Verify participant fee line.  
   **Expected:** 0.07% asset-based

6. **Action:** Confirm **Get started** (or equivalent) is visible.  
   **Expected:** Enabled; **do not continue** in this landing-only case.

## Pass criteria

Steps 1–6 pass.

## After run

Update **Last run**; add screenshot under `evidence/` or `_shared/reference-screens/g1/`.
