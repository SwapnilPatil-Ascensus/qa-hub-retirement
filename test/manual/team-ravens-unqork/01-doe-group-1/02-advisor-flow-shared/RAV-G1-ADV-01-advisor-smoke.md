# RAV-G1-ADV-01 — Group 1 advisor startup smoke (Ascensus Daily Fee Based)

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/02-advisor-flow-shared` |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Environment** | QA |
| **Automated twin** | `Group1AdvisorFlowTests.cs` |
| **Field atlas** | [FIELDS-ASCENSUS-DAILY-FB.md](../../../../../knowledge/onboarding-kb/doe/group1/FIELDS-ASCENSUS-DAILY-FB.md) |
| **Landing** | [Ascensus Daily FB QA](https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusDailyFBIk) |
| **Last run** | _not run_ |

## Reference

- Example values: [_shared/TEST-DATA-EXAMPLES.md](../../_shared/TEST-DATA-EXAMPLES.md)

## Stop rule

Proceed through advisor **You're all set** / finish mail trigger if acceptable for a **disposable** onboarding; **do not** complete sponsor DocuSign or production-impacting submit unless team approves. For minimal smoke: stop after **client business** + **transfer = No** confirmed.

## Test data (synthetic — new EIN each run)

| Step | Example |
| --- | --- |
| Advisor CRD | `6249274` |
| Advisor | Swapnil Patil · swapnil.patil@ascensus.com · `(714) 307-4266` |
| Firm | **QA KB Daily Fee Advisors** · 960 Fee Way · Harrisburg PA 17110 |
| Dealer | CRD **`7310482`** · **QA KB Daily Fee Dealer** · separate address |
| Client business | **QA SWP {date} Daily Fee Press** (unique name) |
| Transfer existing IK? | **No** → **Startup** (standard new plan, not transfer) |
| Fund | **VFIAX** added, set as default |
| Fee collection | Asset-based **0.5%** |
| ACH | Routing `011000138` · account `333555222` · Checking |

**“Fintech / tech employer” sponsor path (later):** on **Tell us more**, use NAICS **`541511`** and entity **LLC**, establishment date e.g. `01/15/2018` — see atlas.

## Steps

1. **Action:** Open Ascensus Daily Fee Based landing; enter advisor CRD, name, email; continue.  
   **Expected:** Firm Information loads.

2. **Action:** Complete **Firm Information** and **Dealer** blocks with test data above.  
   **Expected:** Dealer CRD ≠ advisor CRD; Continue enabled.

3. **Action:** Enter **client business** name and address (unique business name).  
   **Expected:** Client Information accepts; no “invalid business name” hard stop.

4. **Action:** Answer **existing Individual(k) transfer?** → **No**.  
   **Expected:** Startup path; fund list screen loads.

5. **Action:** Add fund **VFIAX** (ticker search); set default; continue through fee / payment screens per atlas until advisor completion or agreed stop point.  
   **Expected:** Screens match [FIELDS-ASCENSUS-DAILY-FB.md](../../../../../knowledge/onboarding-kb/doe/group1/FIELDS-ASCENSUS-DAILY-FB.md) flowchart; **You're all set** or stop point reached without unexpected hard stop.

## Pass criteria

Advisor path through step 5 at agreed depth with no blocking defects.

## After run

Record onboarding id in run notes (not in git if sensitive); update **Last run**.