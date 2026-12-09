# Run log — Add employee popup retest — 2026-12-02 (BLOCKED)

Story 879035 · Task 887607 (Group 2). Goal: retest the ShareBuilder Group "Add employee" modal (Fail on 22 Nov, plan 542649) and other popups, no card payment.

## Result: **Not tested — blocked by QA Unqork SSO outage**

No LogRocket verdict for Add employee today. Do not report Pass or Fail.

## What was done (QA only)

| Time (ET) | Step | Outcome |
| --- | --- | --- |
| ~8:35 | Partner-site simulator `retsupport-qax.unqork.io/app/partner-site`: Group Plan, transfer No, Safe Harbor No, auto-enroll No, bank fixture (acct 333555222), Balanced, ProRata, state PA, business `QA SWP 1202 SB Group AddEmp` | **Submit Purchase → "Success!"**; Partner Redirect URL stays empty |
| ~8:36–8:38 | Read-only SQL on `Msvc_Onboarding` (`RDRE1-QDBBEC02,5100`) for a new Onboarding, Purchase or ProspectiveSale row dated today | **None created** (0 rows, polled twice over ~2 min) |
| ~8:40 | Why: every Group row from ShareBuilder (`ShareBuilderDailyGroup`, partner 2) has a `PurchaseId` from the real ShareBuilder wizard (e.g. 542649, 546544). The simulator Group submit leaves no onboarding. Same as SoloK on 1 Dec (submission `6b0ef7defad1b764c064047b`, no onboarding). | Simulator is not a working route to a Group onboarding link |
| ~8:41 | Real ShareBuilder Group wizard (`portal-p1.sharebuilder401k.com`) | Stops at Payment ($495/$750 card). No QA test card, not paid |
| ~8:45 | No-card fallback: BAML Group `secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group` | Onboarding row created, then Unqork `/auth/oidc/onboarding-portal-sso` → **"Error processing request."** |
| ~8:48 | Logged out of Unqork in the browser, retried Group | Same SSO error |
| ~8:50 | Control: BAML **IK** link (passed on 1 Dec) | Same SSO error → environment-wide, not Group-specific |

Abandoned onboardings from the SSO tries (do not use for LR verdicts): `85551130-eca5-45d1-8c2b-309288f86843` (Group), `debfe811-213e-4d55-a494-287286602eea` (IK), plus likely more rows from the other retries (ids not looked up). No data was entered in any of them.

## Blocker details

- Same error blocked IST H189/M2/S1/B1 on 1 Dec. I did not work around it.
- LogRocket was not opened. No sign-in was attempted.
- No password typed anywhere. The simulator form needed none (already signed in as the QA team account).

## Evidence

- `evidence/ShareBuilder-Group-AddEmployee/01-simulator-group-form-filled-QA.png`
- `evidence/ShareBuilder-Group-AddEmployee/02-sharebuilder-group-payment-card-required.png`
- `evidence/BAML-Group-attempt/01…03` (spinner, SSO error, IK control)

## Next (when SSO is back)

1. Retry `baml/initialize?plandesigntype=group` (no card). Walk sponsor → OTP via `Get-QaOtp.ps1` → business → bank (333555222) → **Add employee** modal (synthetic SSN/DOB/address/email) → other popups → feedback.
2. Note LR time of the Add employee modal; review `smallbusinessonboarding-qa` (user check; no sign-in by agent).
3. Caveat for the paste: BAML Group uses the same Unqork Group module as ShareBuilder Group, but it is not the ShareBuilder entry. For a ShareBuilder-entry proof, someone needs a QA card or a dev-made Group onboarding link.
4. Ask the Unqork/QA platform owners why `onboarding-portal-sso` fails on `retsupport-qax`.
