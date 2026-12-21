# RAV-G1-NEG-01 — G1 landing — invalid product query (negative)

| Field | Value |
| --- | --- |
| **Priority** | P2 negative |
| **Type** | Negative |
| **Environment** | QA — `retsupport-qax.unqork.io` |

## Links (QA)

| Resource | URL |
| --- | --- |
| Base app (broken product) | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=NotARealProductIk |

## Preconditions

- QA VPN as required. Do not open PRO hosts (`retsupport.unqork.io`, `secure.ascensus.com` without `-qa`).

## Test data

| Item | Value |
| --- | --- |
| `partner` | `ascensus` |
| `product` | `NotARealProductIk` (intentionally invalid) |

## Steps

1. Action: Open the invalid-product URL above in Chrome or Edge.  
   Expected: User sees a controlled error, empty state, or redirect — not a normal landing with fees and Get started for a real product.

2. Action: Confirm the page does not show a complete Ascensus Daily Fee Based (or other real) landing as if the product were valid.  
   Expected: No successful enrollment path; no misleading fees for a real sellable product.

3. Action: Do not enter PII or proceed with enrollment. Close the tab.  
   Expected: Test complete without creating onboarding data.

## Pass criteria

Invalid `product` does not present a normal production-like happy path.
