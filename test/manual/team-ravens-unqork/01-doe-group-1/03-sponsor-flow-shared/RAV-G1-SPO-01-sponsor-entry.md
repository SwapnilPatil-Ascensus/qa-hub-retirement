# RAV-G1-SPO-01 — Group 1 sponsor entry smoke

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/03-sponsor-flow-shared` |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Prerequisite** | Completed advisor path (e.g. RAV-G1-ADV-01) or existing QA onboarding with sponsor mail |
| **Automated twin** | Partner `*SponsorFlowTests.cs` |
| **Last run** | _not run_ |

## Reference

Partner-dependent sponsor entry — see atlases under [knowledge/onboarding-kb/doe/group1](../../../../../knowledge/onboarding-kb/doe/group1/).

## Stop rule

- **OTP partners:** stop when OTP entry screen appears; enter OTP in session only ( **never** store OTP in repo).
- **No-OTP partners** (Ascensus Daily FB/LC, Victory): stop after **Before you start** / first sponsor screen loads.
- Do not complete DocuSign unless running a full disposable onboarding.

## Test data

| Item | Value |
| --- | --- |
| Sponsor mail | Outlook — subject like “Set up your Individual(k) plan” |
| Mimecast link | Open in browser; **do not** archive `authString` or tokens in git |

## Steps

1. **Action:** From advisor completion, open sponsor invitation email (or use known QA resume link from team vault).  
   **Expected:** Link opens QA Unqork sponsor entry (not PRO).

2. **Action:** Observe first sponsor screen (fees recap / I'm ready / login).  
   **Expected:** Business name from advisor path prefilled where applicable.

3. **Action:** Continue to **Before you start** or **OTP** per partner.  
   **Expected:**  
   - If OTP: SMS/email challenge screen — **stop**.  
   - If no OTP: **Before you start** checklist — **stop** after screen load.

4. **Action:** (Optional depth) **Review business** — confirm address/EIN fields render.  
   **Expected:** No blank required sponsor blocks; stop before Tell us more submit if doing minimal smoke.

## Pass criteria

Sponsor entry reachable in QA with correct partner behavior at stop point.

## After run

Note partner used; update **Last run**.