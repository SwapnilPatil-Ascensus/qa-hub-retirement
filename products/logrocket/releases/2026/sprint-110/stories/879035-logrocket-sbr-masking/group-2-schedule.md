# Group 2 schedule — task 887607

Same privacy check as Group 1. Different application. QA only. No TFS update. DocuSign is out of the finding set.

Group 2 is not another Group 1 partner theme. It is Merrill (BAML) and ShareBuilder. Both use a sponsor sign-in with a one-time code. There is no advisor firm page like Group 1.

Dev masking for Group 2 is already marked done: primary user (882628) and prefill user (882629). This pass checks the primary new-application path.

## Order

| Step | What | Stop if |
| --- | --- | --- |
| 1 | Open BAML Individual(k). Confirm the Merrill landing: Solo(k) heading, $0 setup, $67.50 quarterly, $15 quarterly plus 0.70% asset costs. | The page is not QA, or it asks for a card. |
| 2 | New business. Do not reuse River, Birch, Cedar, or Linden. Fill the start form. | A one-time code is sent. Wait for the code. Do not invent one. |
| 3 | Walk every sponsor screen. Type every field. Score later as Lorem painted, empty, or readable. | A payment card, a real bank debit, or a production host. |
| 4 | Replay the session in SmallBusinessOnboarding-QA. | The session is missing. |
| 5 | Write only what is the same as Group 1, and what is different. Add it to the test record. | |
| 6 | BAML Group, only if Individual(k) is done and the landing is the Group page ($285 quarterly). | |
| 7 | ShareBuilder last via **real QA site** `https://portal-p1.sharebuilder401k.com/` (SoloK Plus: loans or multiple owners). **Purchase Site Simulator is struck through / do not use** — Success modal does not create an onboarding. | A credit-card prompt = wrong product. Reset. Do not enter a card. |

## Cases already written

| Case | Plan | Now |
| --- | --- | --- |
| TC-887607-001 | BAML Individual(k), submit, replay is masked | Not run |
| TC-887607-002 | A typed field on that replay is not empty | Not run |

## What "the same" means

- Mask, empty, or readable, using the same three colors as the Group 1 record.
- A name carried onto a later page.
- A dropdown that is readable while open and blank after the choice.
- Feedback free text, if that screen appears.
- The session list name.

## Onboarding ids

Save each id here so the QA OTP lookup can use it. The lookup is `doe-qa-automation\Get-QaOtp.ps1`. Windows login, QA host `RDRE1-QDBBEC02,5100`, database `Msvc_Onboarding`.

| Onboarding id | What it is |
| --- | --- |
| `92b1dcda-47c1-4da3-961d-f1447550aee2` | Probe only. Start form used a test phone. Do not continue this one. |
| `5570ba26-d00f-4211-97c7-fab7f1c84a4a` | Active BAML Individual(k). Sponsor Jordan Hale. Email OTP accepted 17 November 2026. |
| `3b7225a0-5976-41e9-88f3-f96e3ca97602` | Abandoned 2026-11-20. Plan 542643. Test phone; phone OTP row empty. Do not continue. |
| `f84cebef-48d4-45cf-a84a-9794f2c45d70` | Retest G2-A 2026-11-20. Plan 542644, QA Heronsgate Studio / Bianca Thornquist. Funding done on resume; DocuSign prepare hung. Do not continue. |
| `f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4` | Retest G2-A restart 2026-11-20. Plan 542646, QA Heronsgate Studio 2. E2E through You're all set + DocuSign. LogRocket `6-01a1fb92-f651`. OTP via phone ending 4266 + `Get-QaOtp.ps1`. |

## Links

- BAML Individual(k): `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik`
- BAML Group: `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group`
- ShareBuilder simulator: `https://retsupport-qax.unqork.io/app/partner-site`
- Open from `doe-qa-automation` with `.\Open-QaApp.ps1 -Group 2 -App BamlIk`

## Resume checkpoint — 2026-11-17

### Latest resume attempt — 2026-11-17, about 3:20 PM ET

- The user-provided resume link opened the existing BAML Individual(k) onboarding `5570ba26-d00f-4211-97c7-fab7f1c84a4a`; it did not create a new account. The bearer token was used only in the browser and is not recorded here.
- The flow reached the SMS verification screen. The OTP fields were populated in the shared browser and the flow advanced; no OTP was copied or saved in this record.
- After skipping the optional referral-source prompt, the flow opened the “Before you start” Individual(k) eligibility notice. Its statement that the business has no employees other than owners and a spouse is checked by default.
- The user confirmed the eligibility prompt by clicking Continue.
- The business-information page is now open for submission `6afcb6d919a695864cb0f7c9`. A locked contact email is prefilled and is not synthetic. Per the DOE synthetic-only test-data standard, Save and continue was not clicked and no additional data was saved.
- No new bank or signature details were entered, and no new submission was made. Resume only with an approved synthetic QA sponsor/contact record.

### Confirmed

- Task 887607 is still In Progress. Both Group 2 cases in [test-cases.md](test-cases.md) remain Not run. The tester supplied partial screenshots described as LogRocket replay captures; no session ID/time was supplied, so they do not establish a matched full replay.
- The scheduled onboarding `5570ba26-d00f-4211-97c7-fab7f1c84a4a` exists in the QA database as BAML Individual(k), plan 540563, and is not cancelled. OTP status metadata shows successful validations on 2026-11-17. The latest code was used only to sign into this QA flow and was not saved in documentation.
- The SQL helper's `-Action Onboarding` query was stale because `dbo.Onboarding` has no `Status` column. It now selects the available plan metadata and was verified against this onboarding id.
- The user supplied the resume email and link. The email image is saved at [01-setup-solo-k-email.png](evidence/group-2-baml/01-setup-solo-k-email.png). The resume route is `https://secure-qa.ascensus.com/onboarding/portal/BAML/planContact?token=[OMITTED]`; the bearer token was not saved. The QA resume flow accepted a fresh OTP via the approved read-only lookup.
- The resumed BAML Individual(k) submission reached Funding on 2026-11-17 at about 10:44 AM EST (submission `6afc741acf0936ffd908a66c`). No routing/account number or signature was entered.
- A common placeholder EIN triggered an existing-account prompt; no contact option was selected. A distinct synthetic QA value was then used. The application also logged component/grid warnings during navigation; the flow continued, but the warnings have not been investigated.

### Resume blocker

- Opening the BAML QA initialization URL produced a new empty start form with onboarding id `89e461cf-8880-4c91-b5ea-8f3b4997edbf`. It was not submitted; do not use it as test evidence or continue it.
- The fee-funding screen requires routing and account numbers; no Skip option is available after the screen finishes loading. Stop here unless an approved non-real QA bank fixture is provided. Do not use real bank details.
- No approved fixture was found at `doe-qa-automation\test-data\reference`; that directory is absent.
- The user confirmed the supplied routing numbers are validated, but did not provide an approved non-real QA account number. No routing or account values were entered or saved. Use only a verified, non-real QA routing/account fixture; do not invent plausible account numbers.
- A LogRocket SAML sign-in retry on 2026-11-17 at 16:12:38Z returned Microsoft error 53003: sign-in succeeded, but access was denied by policy; the device identifier was unavailable. This is not a password failure. Do not try unmanaged browsers or extensions to bypass Conditional Access. An Entra administrator should inspect the sign-in event and the applicable device/compliance policy.
- Opening the documented QA LogRocket project in the integrated browser on 2026-11-17 showed the Log In screen. The Microsoft SSO control did not activate; no credentials were submitted. The external Chrome LogRocket tab is not shared, so the replay remains unreviewed and the privacy result is unknown.
- A partial screenshot-only review was added on 2026-11-17. The eight user-provided screenshots are included unchanged in `evidence\group-2-baml\replay-review-2026-11-17\`; findings and developer questions are in [observations.md](observations.md), [Group-2-LogRocket-privacy-check.html](Group-2-LogRocket-privacy-check.html), and [Group-2-LogRocket-privacy-check.docx](Group-2-LogRocket-privacy-check.docx). No overall pass/fail verdict was assigned.

### Next actions

1. Use an approved, managed sign-in environment for the QA `smallbusinessonboarding-qa` LogRocket project. If error 53003 persists, send the screenshot and timestamp to the organization's IT Help Desk and ask them to review the LogRocket SAML sign-in and device-compliance policy.
2. Obtain the session ID/time and confirm which fields were typed or selected, then review the matched replay if an authorized session is available. Record only field type and masked/cleartext/empty result; never copy PII, OTPs, or the resume token.
3. If completing beyond Funding is required, use only a verified, non-real QA routing/account fixture from an authorized source. Otherwise record the safe stop as Blocked at Funding.
4. Update the Group 2 observations, comment draft, and shareable HTML/DOCX record after the replay is reviewed. Do not update TFS; task 887608 (Group 2.2 and Sales Portal) remains out of scope.
