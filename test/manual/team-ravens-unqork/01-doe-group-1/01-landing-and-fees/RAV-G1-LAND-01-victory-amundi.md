# RAV-G1-LAND-01 — Victory (Amundi Daily IK) landing and fees

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/01-landing-and-fees` |
| **Suite (TFS)** | _pending — Team Ravens — Unqork manual regression_ |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Type** | Smoke / regression (read-only) |
| **Environment** | QA — `retsupport-qax.unqork.io` |
| **Automated twin** | `Onboarding.UI.AutomationTest/Tests/DOE/AmundiSponsorFlowTests.cs` |
| **Field atlas** | [FIELDS-VICTORY.md](../../../../../knowledge/onboarding-kb/doe/group1/FIELDS-VICTORY.md) |
| **QA URL** | [Victory QA landing](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk) |
| **Last run** | _not run_ |

## Reference

- [_shared/QA-LINKS.md](../../_shared/QA-LINKS.md) · [_shared/TEST-DATA-EXAMPLES.md](../../_shared/TEST-DATA-EXAMPLES.md)

## Reference screenshot

Save first QA capture to `../../_shared/reference-screens/g1/g1-victory-landing.png`. Expected layout matches atlas screenshot list in [FIELDS-VICTORY.md](../../../../../knowledge/onboarding-kb/doe/group1/FIELDS-VICTORY.md) (`01-landing.png`).

## Preconditions

- Corporate network / VPN as required for QA Unqork.
- Chrome or Edge. **Do not open PRO.**
- Read-only on landing — do not start enrollment unless running a separate disposable onboarding case.

## Test data

| Item | Value |
| --- | --- |
| QA landing URL | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk |
| `product` | `AmundiDailyIk` |
| Expected fees (employer) | $125 setup · $150 first participant · $150 each additional |
| Expected participant fee | **0%** asset-based |

If Unqork redirects to **login**, sign in with the team QA Unqork user (password not in repo), then reopen the landing URL.

## Steps

1. **Action:** Open the QA landing URL.  
   **Expected:** G1 app loads; no persistent application error.

2. **Action:** Read the main heading.  
   **Expected:** **“Get started with Victory - Individual(k)”** (minor punctuation OK).

3. **Action:** Confirm Victory branding; note URL may rewrite `style=amundi` → `victory`.  
   **Expected:** Victory / Amundi partner presentation on landing.

4. **Action:** Verify employer fee block.  
   **Expected:** **$125** setup · **$150** first participant · **$150** each additional participant.

5. **Action:** Verify participant fee.  
   **Expected:** **0%** asset-based (no non-zero participant asset charge on landing).

6. **Action:** Locate **Get started** (or equivalent).  
   **Expected:** Visible and enabled. **Stop here** for this case.

## Pass criteria

All steps 1–6 met.

## Related advisor data (next case — not executed here)

Victory advisor smoke uses **QA KB Iris Cove Press** (not the word “Victory” in business name), fund **AOBLX**, ADDR-21 — see field atlas.

## After run

Update **Last run**; add `evidence/step-04-fees.png` or shared `g1-victory-landing.png`.