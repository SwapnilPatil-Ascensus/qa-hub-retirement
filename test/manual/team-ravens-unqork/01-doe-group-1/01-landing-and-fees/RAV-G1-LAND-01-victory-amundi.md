# RAV-G1-LAND-01 — Victory (Amundi Daily IK) landing and fees

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/01-landing-and-fees` |
| **Suite (TFS)** | _pending — Team Ravens — Unqork manual regression_ |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Type** | Smoke / regression (read-only) |
| **Environment** | QA — `retsupport-qax.unqork.io` |
| **Automated twin** | `Onboarding/Onboarding.UI.AutomationTest/.../Tests/DOE/AmundiSponsorFlowTests.cs` (full sponsor path; this case covers **landing only**) |
| **Source** | [Partner matrix](../../../../../../knowledge/team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md) row 1 |
| **Last run** | _not run_ |

## Preconditions

- Corporate network / VPN as required to reach QA Unqork.
- Use a supported browser (Chrome or Edge).
- **Do not open PRO** (`retsupport.unqork.io` without `-qax`).
- This case stops on the **landing / get started** screen. Do not complete advisor or sponsor enrollment unless a separate case says so.

## Test data

| Item | Value |
| --- | --- |
| QA landing URL | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=amundi#/display/67cf10aae89cad5001b1cdac?partner=amundi&product=AmundiDailyIk |

## Steps

1. **Action:** Open the QA landing URL in a new browser tab.  
   **Expected:** Page loads without a hard error page (no persistent “Application error” or blank document). Unqork app `eapp-1737642567136` is used.

2. **Action:** Observe the main heading / page title area.  
   **Expected:** Copy matches Victory Individual(k) onboarding, e.g. **“Get started with Victory - Individual(k)”** (minor punctuation differences are acceptable if product copy changed).

3. **Action:** Confirm Victory / Amundi branding is visible (logo or partner name on the landing).  
   **Expected:** Victory branding is shown. The address bar may rewrite `style=amundi` to `victory` after load — that is expected.

4. **Action:** Locate **employer / plan setup fee** information on the landing (labels may say setup, first participant, or additional participant).  
   **Expected:**  
   - Setup fee: **$125**  
   - First participant: **$150**  
   - Each additional participant: **$150**

5. **Action:** Locate **participant** fee information.  
   **Expected:** **0%** asset-based fee (or equivalent wording such as “0% asset based” with no non-zero participant asset charge shown on the landing).

6. **Action:** Find the primary call to action to begin the plan (e.g. **Get started**, **Get Started**, or equivalent).  
   **Expected:** Control is visible and enabled. **Do not click through** for this test case unless you are intentionally starting a disposable onboarding in a follow-up case.

## Pass criteria

All expected results in steps 1–6 are met.

## Fail / notes

| Observation | What to record |
| --- | --- |
| Wrong fee amounts | Screenshot + note which label differs |
| Wrong or missing title | Screenshot of heading |
| Landing does not load | Note HTTP/blocker; check VPN |
| Copy change only | Pass if fees and branding are still correct; note new title in **Last run** |

## After run

Update **Last run** in the table above: date, tester initials, **Pass** or **Fail**, and link to screenshot under `evidence/` if captured (`step-04-fees.png`).