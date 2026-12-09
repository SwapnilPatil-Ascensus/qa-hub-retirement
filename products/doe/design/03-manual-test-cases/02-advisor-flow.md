# 02 — Advisor flow (Group 1 and shared 2.2 advisor steps)

> Area code `ADV`. Screens: Firm Information → Dealer information → Plan Details (client, existing plan, funds, payment) → Confirmation. Screens after Dealer information were **not reached** during the 2026-11-05 exploration; expected results there are `Doc`/`Guess` from release notes and data-dictionary notes and must be confirmed on first execution with a Ravens walkthrough.

## Reference — identifier fields per offering `[Doc: General-API-testing-strategy]`

| Offering key | Advisor CRD | Dealer CRD | Rep ID | Agent number |
|--------------|:-----------:|:----------:|:------:|:------------:|
| `AmundiDailyIk` (Victory) | – | ✔ | ✔ | – |
| `AscensusDailyLCIk` | – | ✔ | ✔ | – |
| `AscensusDailyFBIk` | ✔ | ✔ | – | – |
| `AscensusBalFwdIk`, `AmeripriseBalFwdIk`, `PershingBalFwdIk`, `JPMorganBalFwdIk` | ✔ | – | – | – |
| `StateFarmDailyIk` | – | – | – | ✔ |

## A. Firm information

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-ADV-001 | Firm Information screen shows started values | P1 | Smoke | P1 | Seen | Started from landing with name and email | 1. Complete the start form<br>2. Observe Firm Information | 2. Heading Review your business information; stepper shows Firm Information, Plan Details, Confirmation; advisor name and email are pre-filled |
| TC-ADV-002 | Required fields on Firm Information | P1 | Neg | P1 | Guess | On Firm Information with all fields cleared | 1. Click Continue with empty required fields | 1. Navigation blocked; a required message appears for each empty required field |
| TC-ADV-003 | Business name, address and contact accept valid data | P1 | Func | P1 | Doc | On Firm Information | 1. Fill business name, advisor names, branch number, address lines, city, state, zip, email and phone<br>2. Click Continue | 2. Screen advances without validation errors and values persist when navigating Back |
| TC-ADV-004 | Phone number mask and validation | P2 | Neg | P1 | Seen | On Firm Information | 1. Type digits into the phone field<br>2. Type letters<br>3. Enter fewer than ten digits and leave the field | 1. Value is formatted as (XXX) XXX-XXXX<br>2. Letters are not accepted<br>3. A validation message is shown |
| TC-ADV-005 | State selector lists all jurisdictions and is searchable | P2 | Func | P1 | Seen | On Firm Information | 1. Open the state selector<br>2. Type part of a state name<br>3. Pick a value | 1. List contains US states, DC, Guam, Puerto Rico and US Virgin Islands<br>2. List filters as you type<br>3. Selected value is shown in the field |
| TC-ADV-006 | Zip code validation | P2 | Neg | P2 | Guess | On Firm Information | 1. Enter a four-digit zip<br>2. Enter letters<br>3. Enter a valid five-digit zip | 1. Rejected with a message<br>2. Rejected<br>3. Accepted |
| TC-ADV-007 | Branch number and rep ID boundary and format | P3 | Neg | P3 | Guess | On Firm Information | 1. Enter values above the maximum length<br>2. Enter leading zeros in branch number | 1. Over-limit input rejected or truncated per spec<br>2. Leading zeros are preserved |
| TC-ADV-008 | Email format validation on Firm Information | P2 | Neg | P2 | Guess | On Firm Information | 1. Enter an invalid email<br>2. Click Continue | 2. Email format message is shown and navigation is blocked |
| TC-ADV-009 | Special characters in names and business name | P2 | Func | P2 | Doc | On Firm Information | 1. Enter apostrophes, hyphens, ampersand and accented characters in business name and names<br>2. Continue and return | 2. Values are accepted and shown unchanged (expanded character support release) |
| TC-ADV-010 | Back and Continue retain entered data | P2 | Func | P2 | Guess | On Firm Information with data entered | 1. Click Continue to the next screen<br>2. Click Back | 2. All entered values are still present |
| TC-ADV-011 | Left stepper reflects the current step | P3 | Func | P3 | Doc | Any advisor screen | 1. Move forward and backward through screens<br>2. Observe the stepper status | 2. Current step highlighted and completed steps marked (known issue earlier: navigation status incorrect) |
| TC-ADV-012 | Advisor identifiers shown per offering | P1 | Func | P1 | Doc | Any Group 1 offering | 1. Reach Firm Information and Dealer information<br>2. Compare visible identifier fields with the reference table | 2. Only the fields marked in the reference table are shown for the offering |
| TC-ADV-013 | Advisor CRD lookup on Firm Information | P2 | Func | Spike | Doc | Offering with advisor CRD; valid QA CRD | 1. Enter a valid CRD<br>2. Leave the field | 2. Advisor details are populated or a clear message is shown |

## B. Dealer information

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-ADV-020 | Dealer information screen displays | P1 | Smoke | P1 | Seen | Completed Firm Information | 1. Click Continue on Firm Information | 1. Dealer information screen opens with a dealer number field and Back and Continue buttons |
| TC-ADV-021 | Valid dealer number advances | P1 | Func | Spike | Seen | Valid dealer number from QA reference data | 1. Enter a valid dealer number<br>2. Click Continue | 2. Flow advances to the next screen (observation: dealer number 12345 did not advance — confirm valid data and expected behaviour) |
| TC-ADV-022 | Invalid dealer number rejected | P2 | Neg | P2 | Guess | On Dealer information | 1. Enter letters or a non-existent dealer number<br>2. Click Continue | 2. A clear message is shown and the flow does not advance |
| TC-ADV-023 | Dealer CRD lookup populates dealer name | P2 | Func | Spike | Doc | Victory, Ascensus Level Comp or Fee Based offering | 1. Enter a valid Dealer CRD<br>2. Leave the field | 2. Dealer name is populated from the lookup |
| TC-ADV-024 | Unused dealer fields are hidden | P2 | Func | P2 | Doc | Offerings where the fields are not applicable | 1. Open Dealer information | 1. Fields not used by the offering are not displayed |
| TC-ADV-025 | State Farm agent number flow | P1 | Func | P1 | Doc | Offering StateFarmDailyIk | 1. Complete start and Firm Information<br>2. Observe the dealer or agent step | 2. Agent number is requested instead of any CRD; flow advances with a valid value |

## C. Plan details — client, existing plan, funds, payment

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-ADV-030 | Client (sponsor) business details accept valid data | P1 | Func | P1 | Doc | On Plan Details | 1. Enter client business name, EIN, address, contact and email<br>2. Continue | 2. Values accepted; saved values appear when navigating Back |
| TC-ADV-031 | EIN format validation | P1 | Neg | P1 | Guess | On Plan Details | 1. Enter an EIN with letters<br>2. Enter an EIN with fewer than nine digits<br>3. Enter a valid EIN | 1. Rejected<br>2. Rejected<br>3. Accepted and shown in the standard EIN pattern |
| TC-ADV-032 | Duplicate EIN triggers the hard stop | P1 | Func | P1 | Doc | An EIN already used by an existing onboarding | 1. Enter the existing EIN<br>2. Continue | 2. A hard stop or follow-up notice is shown and the onboarding appears under Follow up on the dashboard |
| TC-ADV-033 | New plan: existing-plan answer No shows fund selection | P1 | Func | P1 | Doc | On Plan Details | 1. Answer No to existing plan | 1. Fund list section is shown and date and sequence-number fields are hidden |
| TC-ADV-034 | Transfer plan: existing-plan answer Yes requires date and sequence number | P1 | Func | P1 | Doc | On Plan Details | 1. Answer Yes to existing plan<br>2. Continue without date and sequence number<br>3. Enter both and continue | 1. Date and sequence-number fields are shown<br>2. Required messages appear<br>3. Flow advances |
| TC-ADV-035 | Original plan effective date and sequence number persist | P2 | Int | P2 | Doc | Completed a transfer plan | 1. Submit the onboarding<br>2. Compare entered values with the saved data | 2. Original effective date and sequence number are saved as entered (see TC-INT-001) |
| TC-ADV-036 | Add and remove funds | P1 | Func | P1 | Doc | On the fund list | 1. Add three funds<br>2. Remove one fund<br>3. Observe the list | 3. Two funds remain; removed fund is gone (known earlier issue with deleting funds) |
| TC-ADV-037 | Default fund selection | P1 | Func | P1 | Doc | Fund list with funds | 1. Mark one fund as default<br>2. Change the default to another fund | 2. Exactly one fund is default at 100 percent and the previous default is cleared |
| TC-ADV-038 | Duplicate fund cannot be added twice | P2 | Neg | P2 | Doc | Fund list with one fund | 1. Try to add the same fund again | 1. Duplicate is prevented or merged; total default allocation never exceeds 100 percent |
| TC-ADV-039 | Victory shows funds restricted to the partner family where applicable | P3 | Func | Spike | Doc | Offering AmundiDailyIk | 1. Open the fund list | 1. Fund choices follow the partner fund restriction rules (confirm rule with Ravens) |
| TC-ADV-040 | State Farm fund share class options | P3 | Func | Spike | Doc | Offering StateFarmDailyIk | 1. Open the fund list | 1. Share class choices shown per the State Farm configuration (confirm rule) |
| TC-ADV-041 | Recordkeeping effective date is displayed and sensible | P1 | Func | P1 | Doc | Completed plan details | 1. Observe the recordkeeping effective date | 1. A valid future business date is shown according to the product rule |
| TC-ADV-042 | Effective date in a future year keeps the correct year | P1 | Reg | P1 | Doc | Choose an effective date that falls in the next calendar year | 1. Complete the flow<br>2. Check the saved plan effective date | 2. Year and day equal the chosen date (regression: wrong year defect) |
| TC-ADV-043 | Effective date does not shift by time zone | P1 | Reg | P2 | Doc | Browser time zone set to a zone different from UTC | 1. Complete the flow with a known date<br>2. Check the saved date | 2. Saved date equals the entered day with no one-day shift |
| TC-ADV-044 | Payment election: invoice or pay from plan assets | P1 | Func | P1 | Doc | Plan Details payment section | 1. Choose each option in turn<br>2. Continue | 1. Fields appropriate to the option are shown and required<br>2. Flow advances with valid data |
| TC-ADV-045 | Advisor payment election options (fee based) | P2 | Func | P2 | Doc | Offering AscensusDailyFBIk | 1. Choose direct bill, flat amount or asset based in turn | 1. Matching fee inputs appear and validate; invalid values are rejected |
| TC-ADV-046 | Bank routing number lookup | P2 | Func | P2 | Doc | A payment method needing bank details | 1. Enter a valid test routing number<br>2. Leave the field | 2. Bank name is populated from the lookup |
| TC-ADV-047 | Invalid routing number rejected | P2 | Neg | P2 | Guess | Bank details section | 1. Enter eight digits<br>2. Enter nine digits that fail the check digit | 1. Rejected<br>2. Rejected with a message |
| TC-ADV-048 | Account type and account number validation | P3 | Neg | P3 | Guess | Bank details section | 1. Leave account type empty<br>2. Enter letters in account number | 1. Required message<br>2. Rejected |
| TC-ADV-049 | Auto-funding screen not shown for the four offerings where it was removed | P2 | Func | P2 | Doc | Offerings Victory, Daily LC, Daily Fee Based and State Farm | 1. Walk through to the end | 1. No auto-funding screen appears for these offerings |
| TC-ADV-050 | Plan defaults for age and service are not overridden | P1 | Int | P2 | Doc | Completed individual(k) onboarding | 1. Submit and read saved plan data | 1. Age requirement 21 and service requirement 12 are saved regardless of input (see TC-INT-016) |

## D. Review and confirmation

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-ADV-060 | Advisor completes and sees confirmation | P1 | Smoke | P1 | Doc | Valid data for every screen | 1. Complete all advisor screens<br>2. Submit | 2. Confirmation screen states advisor steps are done and the sponsor will be notified |
| TC-ADV-061 | Confirmation text matches approved copy | P2 | Content | P2 | Doc | Completed advisor flow | 1. Read the confirmation page | 1. Text matches approved copy for the offering |
| TC-ADV-062 | Advisor receives completion email | P1 | Int | P3 | Doc | Mailbox for the advisor address | 1. Complete the advisor flow<br>2. Check the mailbox | 2. Advisor completed email arrives with correct partner branding and links |
| TC-ADV-063 | Sponsor receives invitation email | P1 | Int | P3 | Doc | Mailbox for the sponsor address | 1. Complete the advisor flow<br>2. Check the sponsor mailbox | 2. Invitation email arrives with a working link to the sponsor flow |
| TC-ADV-064 | Browser refresh mid-flow | P2 | Func | P3 | Doc | On any advisor screen with data entered | 1. Refresh the browser<br>2. Observe the screen | 2. User returns to a consistent state without data corruption (known issue: required validations may re-fire after refresh) |
| TC-ADV-065 | Browser Back button behaviour | P2 | Func | P3 | Doc | Mid advisor flow | 1. Use the browser Back button<br>2. Use browser Forward | 2. Application remains on a valid screen with data intact |
| TC-ADV-066 | Submit twice does not create duplicates | P1 | Neg | P2 | Guess | On the final screen | 1. Double-click the submit button | 1. Only one onboarding is created and the flow proceeds once |
| TC-ADV-067 | Advisor with an unregistered CRD | P2 | Func | Spike | Doc | Advisor CRD not found in lookup | 1. Complete the flow with a CRD that is not registered | 1. Flow completes and the plan is created with the expected advisor handling for unregistered CRDs |
| TC-ADV-068 | Plan ID created after advisor OTP for Group 2.2 advisor-access flow | P2 | Int | Spike | Doc | Group 2.2 advisor access offering | 1. Complete advisor OTP sign-in<br>2. Check plan creation | 2. Plan ID is created after successful advisor OTP |
| TC-ADV-069 | Session timeout while idle | P3 | Func | Man | Guess | On any advisor screen | 1. Leave the page idle past the session timeout<br>2. Try to continue | 2. A clear timeout or resume message is shown without data loss where designed |
