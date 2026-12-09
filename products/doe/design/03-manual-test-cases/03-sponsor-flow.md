# 03 — Sponsor flow (OTP, business, participants, documents, e-sign)

> Area code `SPN`. Sponsor screens were **not reached** in the 2026-11-05 exploration; expected results are `Doc` (OTP page, release notes, data-dictionary notes) or `Guess`. OTP rules from the OTP process page: six digits, valid five minutes, blocked 30 minutes after five failed attempts. **Never reuse the identity of an OTP lock-out test in any other test.**

## A. OTP sign-in

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SPN-001 | Sponsor invitation link opens the sign-in page | P1 | Smoke | P1 | Doc | Completed advisor flow; invitation received | 1. Open the link from the invitation | 1. Sponsor sign-in page opens with partner branding |
| TC-SPN-002 | Request OTP with valid identity | P1 | Func | P1 | Doc | On the sign-in page | 1. Enter name, email and phone<br>2. Request the code | 2. A confirmation that a code was sent is shown and the code entry field appears |
| TC-SPN-003 | Valid code signs the sponsor in | P1 | Func | P1 | Doc | Code received | 1. Enter the correct six-digit code | 1. Sponsor is signed in and the first sponsor screen opens |
| TC-SPN-004 | Wrong code shows an error | P1 | Neg | P1 | Doc | Code requested | 1. Enter an incorrect six-digit code | 1. An invalid code message is shown and the sponsor stays on the page |
| TC-SPN-005 | Code format validation | P2 | Neg | P1 | Doc | Code field displayed | 1. Enter five digits<br>2. Enter letters<br>3. Enter seven digits | 1. Rejected<br>2. Rejected<br>3. Rejected or truncated per design |
| TC-SPN-006 | Expired code is rejected | P2 | Neg | Man | Doc | Code requested more than five minutes ago | 1. Wait more than five minutes<br>2. Enter the original correct code | 2. Code is rejected as expired and a resend option is available |
| TC-SPN-007 | Five wrong codes block the sponsor for 30 minutes | P1 | Neg | P2 | Doc | Dedicated throw-away identity | 1. Enter five wrong codes in a row<br>2. Enter the correct code<br>3. Try again after the block period | 2. Access is blocked with a clear message even with the correct code<br>3. Access works after 30 minutes (verify manually) |
| TC-SPN-008 | Resend code | P2 | Func | P2 | Doc | On the code entry step | 1. Click resend<br>2. Use the newest code | 2. Newest code works and the older code no longer works |
| TC-SPN-009 | OTP identity must match the invited sponsor | P1 | Sec | P2 | Guess | Invitation for sponsor A | 1. Sign in using a different name or email<br>2. Request code | 2. Access to the onboarding is refused or no onboarding data is shown |
| TC-SPN-010 | Sign-in page text and field labels | P3 | Content | P2 | Doc | Sign-in page | 1. Read labels and helper text | 1. Text matches approved copy including phone and email guidance |

## B. Business details

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SPN-020 | Business details screen shows advisor-entered data | P1 | Func | P1 | Doc | Signed in as sponsor | 1. Observe the business details screen | 1. Business name, EIN and address entered by the advisor are shown for review |
| TC-SPN-021 | Business entity type options | P2 | Func | P2 | Doc | On business details | 1. Open the entity type list | 1. Options include C Corporation, S Corporation, LLC, Partnership and Sole Proprietorship |
| TC-SPN-022 | Required business fields | P1 | Neg | P1 | Guess | On business details | 1. Clear required fields<br>2. Continue | 2. Required messages appear and flow is blocked |
| TC-SPN-023 | Tax year end and establishment date validation | P2 | Neg | P2 | Doc | On business details | 1. Enter an invalid date<br>2. Enter a future establishment date<br>3. Enter a valid date | 1. Rejected<br>2. Rejected or warned per rule<br>3. Accepted |
| TC-SPN-024 | Business establishment date equal to plan hire date is allowed | P3 | Func | P3 | Doc | Group plan with an employee list | 1. Use a hire date equal to the establishment date | 1. Accepted without error (regression for earlier defect) |

## C. Participants and plan options

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SPN-030 | Add a participant with relationship to the owner | P1 | Func | P1 | Doc | On participants | 1. Add a participant<br>2. Choose a relationship such as Spouse | 2. Participant is added and listed with the relationship |
| TC-SPN-031 | Relationship options list | P3 | Func | P3 | Doc | On participants | 1. Open the relationship list | 1. Options include Spouse, Business Partner and Business Partner's Spouse |
| TC-SPN-032 | Participant SSN is masked and validated | P1 | Sec | P1 | Doc | Adding a participant | 1. Enter a valid SSN<br>2. Enter an invalid SSN | 1. Value is masked after entry<br>2. Rejected with a message |
| TC-SPN-033 | Participant date of birth validation | P2 | Neg | P2 | Doc | Adding a participant | 1. Enter a future date<br>2. Enter an under-age date<br>3. Enter a valid date | 1. Rejected<br>2. Rejected or warned per plan age rule<br>3. Accepted |
| TC-SPN-034 | Add several participants and remove one | P2 | Func | P2 | Guess | On participants | 1. Add three participants<br>2. Remove the second | 2. Two participants remain with correct details |
| TC-SPN-035 | Successor plan administrator is optional | P3 | Func | P3 | Doc | On plan options | 1. Skip the successor administrator<br>2. Enter one with name and email | 1. Flow continues without error<br>2. Values are accepted and saved |
| TC-SPN-036 | Plan feature selections shown with defaults | P2 | Func | P2 | Doc | On plan options | 1. Review Roth, loans, hardship and in-service withdrawal choices | 1. Defaults match the offering configuration and can be changed where allowed |
| TC-SPN-037 | Locked eligibility defaults for individual(k) | P2 | Func | P2 | Doc | Individual(k) offering | 1. Try to change age and service requirements | 1. Fields are locked or ignored; saved values remain 21 and 12 |
| TC-SPN-038 | ACH contribution bank details | P1 | Func | P2 | Doc | On contributions | 1. Enter valid routing, account number and account type<br>2. Continue | 2. Accepted; bank name shown from routing lookup |
| TC-SPN-039 | Automatic funding election yes and no | P2 | Func | P2 | Doc | On contributions | 1. Choose Yes<br>2. Choose No | 1. Related fields shown<br>2. Related fields hidden; saved as a true or false value (see TC-INT-017) |

## D. Notices and documents

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SPN-050 | Notices screen shows required notices | P2 | Content | P2 | Doc | Reached notices | 1. Read the notices<br>2. Accept them | 1. Required notice text is displayed<br>2. Flow advances |
| TC-SPN-051 | Back button on notices screen | P2 | Func | P3 | Doc | On notices | 1. Use the Back button | 1. Previous screen is shown with data intact (earlier defect fixed in 2026) |
| TC-SPN-052 | Documents for review are listed and open | P1 | Func | P2 | Doc | Reached document review | 1. Read the list of documents<br>2. Open each document | 1. List matches the expected package for the offering (see TC-INT-020)<br>2. Each document opens and shows populated sponsor data |
| TC-SPN-053 | Refresh and Back keep document review state | P3 | Func | P3 | Doc | On document review | 1. Refresh the browser<br>2. Use Back then Forward | 2. Documents and progress are retained |
| TC-SPN-054 | Document content shows correct sponsor values | P1 | Int | P3 | Doc | Opened a document | 1. Compare business name, EIN, plan name and effective date in the document with entered data | 1. Values match exactly |
| TC-SPN-055 | Fee-based trust agreement shows correct address | P3 | Content | Man | Doc | Offering AscensusDailyFBIk | 1. Open the trust agreement | 1. Sponsor address is the one entered for the plan |

## E. E-signature and completion

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SPN-060 | Signing request is sent to the sponsor | P1 | Int | Spike | Doc | Reached e-sign step | 1. Start signing | 1. An envelope is created and sent to the signer; the envelope ID is available to the framework |
| TC-SPN-061 | Single signer completes signing | P1 | Func | Man | Doc | Single signer plan | 1. Complete the signing ceremony | 1. Thank-you screen is shown and the plan moves to the next state |
| TC-SPN-062 | Multiple signers progress indicator | P2 | Func | Man | Doc | Plan with several signers | 1. Complete signing for each signer in turn | 1. Progress shows overall completion and reaches 100 percent after the last signer |
| TC-SPN-063 | Thank-you screen text | P2 | Content | P3 | Doc | Completed signing | 1. Read the thank-you screen | 1. Text states the next steps and asks the user not to close the browser until finished where applicable |
| TC-SPN-064 | Signed documents are stored | P1 | Int | P3 | Doc | Completed signing | 1. Check the saved documents for the onboarding | 1. Signed documents are present (see TC-INT-022) |
| TC-SPN-065 | Sponsor can resume after leaving | P2 | Func | P3 | Guess | Sponsor left midway | 1. Return using the same link and sign in again | 1. Sponsor continues from the last saved screen |
| TC-SPN-066 | Expired or cancelled onboarding link | P2 | Neg | P3 | Doc | Onboarding expired or cancelled | 1. Open the sponsor link | 1. A clear message explains the state; no sponsor data is shown |
| TC-SPN-067 | Advisor-signed document shown when processing cannot continue | P3 | Func | Spike | Doc | Group 2.2 advisor-sold flow where package validation fails | 1. Reach the signing result | 1. Advisor-signed document is available as designed |
