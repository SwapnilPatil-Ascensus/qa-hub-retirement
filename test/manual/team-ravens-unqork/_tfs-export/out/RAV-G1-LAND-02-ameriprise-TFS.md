# RAV-G1-LAND-02 — Ameriprise Balance Forward IK landing and fees

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/01-landing-and-fees` |
| **Suite (TFS)** | _pending_ |
| **Priority** | P0 |
| **Environment** | QA — `retsupport-qax.unqork.io` |
| **QA URL** | [ameriprise QA landing](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk) |
| **Last run** | _not run_ |

## Links (QA)

| Resource | URL |
| --- | --- |
| ameriprise QA landing | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk |
## Preconditions

- QA network / VPN. Chrome or Edge. **No PRO.**

## Test data

| Item | Value |
| --- | --- |
| Landing URL | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk |

## Steps

1. **Action:** Open the landing URL.  
   **Expected:** Unqork G1 app loads; no stuck error page.

2. **Action:** Read the main heading.  
   **Expected:** Get started with an Ameriprise - Individual(k) (allow minor copy edits).

3. **Action:** Check branding.  
   **Expected:** Ameriprise partner branding. 

4. **Action:** Verify employer fees on landing.  
   **Expected:** $125 setup · $375 first participant · $150 each additional

5. **Action:** Verify participant fee line.  
   **Expected:** none shown

6. **Action:** Confirm **Get started** (or equivalent) is visible.  
   **Expected:** Enabled; **do not continue** in this landing-only case.

## Pass criteria

Steps 1–6 pass.
