# RAV-G1-SAN-01 — Sanity — all eight G1 partner landings load (read-only)

| Field | Value |
| --- | --- |
| **Priority** | P0 sanity |
| **Type** | Smoke / sanity |
| **Environment** | QA |

## Links (QA) — open each in order; stop at landing

| Partner | URL |
| --- | --- |
| Victory | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk |
| Ameriprise | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk |
| Pershing | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk |
| J.P. Morgan | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk |
| Ascensus Bal Fwd | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk |
| Ascensus Daily LC | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyLCIk |
| Ascensus Daily FB | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk |
| State Farm | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=statefarm#/display/67cf10aae89cad5001b1cdac?partner=statefarm&product=StateFarmDailyIk |

## Preconditions

- VPN; sign in to Unqork QA if redirected (team credential — not stored in TFS).
- Read-only: do not click Get started / submit enrollment in this sanity pass.

## Steps

1. Action: Open Victory URL; wait for landing.  
   Expected: Page loads without hard error; partner-specific heading visible.

2. Action: Repeat for Ameriprise, Pershing, J.P. Morgan URLs.  
   Expected: Each loads; distinct partner branding or copy.

3. Action: Repeat for Ascensus Bal Fwd, Daily LC, Daily FB URLs.  
   Expected: Each loads; fee block visible.

4. Action: Open State Farm URL.  
   Expected: Landing loads.

5. Action: Record Pass/Fail per partner in test run notes (TFS or spreadsheet).  
   Expected: All eight reachable or failures documented with screenshot for defect.

## Pass criteria

All eight QA landings reachable in one session (or known outage documented).
