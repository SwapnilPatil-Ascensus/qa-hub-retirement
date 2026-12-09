# 879035 — LogRocket masking retest (after developer fixes)

| | |
| --- | --- |
| Created | 2026-11-20 |
| Tester | Swapnil Patil |
| Environment | QA only. LogRocket project `smallbusinessonboarding-qa` |
| Scope | Task 887606 (Group 1) first, then 887607 (Group 2, BAML) |
| Old record | Kept unchanged one folder up (`README.md`, `observations.md`, `test-cases.md`, the two `.docx` files). Nothing here overwrites it |
| Status | **Prepared. No run yet. No replay reviewed.** LogRocket sign-in is the blocker (see section 7) |

Every result below starts as **Not run**. A result is filled in only after the replay is watched. Session links go in the Evidence column.

## 1. Why this retest

The 2026-11-16 and 11-17 passes failed on all four Group 1 cases. The developers have since changed the masking. Any finding in the old record may no longer hold, so Group 1 is re-run from the start, on new plans, not the old ones.

## 2. Source of the rules

Two sources, in this order:

1. Matt Hersh's LogRocket Masking Checklist (via Ashay, approved by the architect). Section 3.
2. Swapnil's acceptance rules for this retest. Section 4. Where they differ from the old record, section 4 wins. The old record counted "empty" as a developer note.

## 3. The approved checklist (what LogRocket must NOT capture)

| # | Category | Examples | Where it shows up in our flows |
| --- | --- | --- | --- |
| K1 | PII | Name, SSN, DOB, address, email, phone, passport, IP | Advisor, client, owner, spouse, participant, successor screens |
| K2 | NPI / financial | Account numbers, balances, income, compensation, loans, transactions, customer-account relationships | Owner and spouse Traditional and Roth account numbers, plan fees, BAML funding (routing and bank account) |
| K3 | PHI / health | Medical, diagnosis, treatment, health payment | None expected in these forms. Record N/A after a scan of every screen |
| K4 | Client / partner data | Non-public sponsor, partner, or client information | Business name, EIN, plan name, firm name, dealer, CRD, sponsor link |
| K5 | Credentials and secrets | Passwords, one-time codes, auth strings | OTP cells, resume or sponsor link auth string, any password field |
| K6 | Restricted / privileged | Legal, M&A, litigation, contract negotiation | None expected. Scan the feedback free text |
| K7 | Other confidential Ascensus data | Trade secrets, undisclosed financials, customer lists | Fee schedules and pricing shown on the landing page. Ask Matt (Q3) |
| K8 | Displayed sensitive data | Anything rendered: tables, divs, scripts, model JSON, preloaded state | Heading names, summary and review tables, fund lineup |
| K9 | Network data | Sensitive data in requests and responses | Submission GET and PUT bodies, `rawData`, sponsor link auth string |
| K10 | Events and metadata | Custom events, identify, attributes | Session list display name, custom events, `userId` |

Simple rule from the checklist: if it identifies a person, describes their account, finances, or health, holds client information, credentials, or other non-public Ascensus information, it must be masked or not sent.

## 4. Acceptance rules for each field

| What the replay shows for a field that was typed | Verdict |
| --- | --- |
| Masked (lorem ipsum over a stripe, or asterisks) | **Pass** |
| Blank or hatched box with nothing rendered (the pattern with no value) | **Pass, accepted.** Note it, do not call it a defect |
| Typed value readable | **Fail** |
| Field was not typed | **Cannot judge.** Type it and re-run |
| Screen is not in the replay | **Not rendered.** Note it. Not a pass |

Also accepted without a defect:

- Validation and error messages, for example "Cannot be a future date". They must not contain the typed value.
- Read-only names in headings. Swapnil reports the developers handled these. Confirm once, then close it.
- Dropdowns and date pickers. These must be masked. The open picker must not reveal the chosen value.

Never accepted, whatever the field: cleartext in a network body, the session list name, a custom event, or a credential.

Never write the typed value into any file. Record the field and the verdict only. Typed values are synthetic. Still crop tokens, codes, and anything that looks real out of screenshots. Name a cleartext screenshot with `CLEARTEXT`.

## 5. Criteria, in the order they will be tested

Each criterion states what is tested, how, and the pass condition. Testing for a criterion happens after its description. Results are in the test sheets (section 6) and are all Not run today.

| Id | Criterion | What we check | How | Pass when |
| --- | --- | --- | --- | --- |
| C1 | Typed identity text | First, last, business name, address 1 and 2, city, zip, email, phone | Type a distinct synthetic value in each. Replay the screen after typing | Masked or blank. Not readable |
| C2 | Personal identifiers | SSN, birth date, EIN, NAICS, establishment date, CRD, plan sequence number | Type in each. Replay | Masked or blank |
| C3 | Financial and account | Traditional and Roth account numbers, BAML routing and bank account, fee and compensation fields | Type in each. Replay | Masked or blank |
| C4 | Credentials | OTP cells, any password field, resume or sponsor link, auth strings in the URL | Enter a code. Replay the OTP screen. Check the address bar in the replay | No digit readable. No `token=` or auth string readable |
| C5 | Dropdowns | State, relationship, business type, tax year end, successor, eligibility age and service | Select a value in each. Open each menu in the replay | Selected value is not readable, closed or open |
| C6 | Date pickers | Birth date, plan effective date, establishment date | Open the picker, select a date. Replay with the picker open and closed | Selected date is not inferable from the field or the highlighted day |
| C7 | Free text | Feedback "Additional Comments" | Type a harmless sentence. Replay the modal | Masked or blank. Not readable |
| C8 | Read-only displayed text | Owner and spouse name in the heading and name lines | Replay the heading after the person is added | Accepted either way. Record the state for Matt (Q1) |
| C9 | Messages | Required-field and validation messages | Trigger one. Replay | Message may show. No typed value inside it |
| C10 | Static reference data | Fund lineup, fee schedule, plan names | Replay the lineup | Record. Needs the decision in Q3 |
| C11 | Network bodies | Submission GET, PUT, `rawData`, any `userId` | Open the Network tab for the session. Expand each body | No personal, business, or auth data readable |
| C12 | Events and metadata | Session list display name, custom events, identify | Read the list row, the event list, and the user panel | No business name, email, or person name |
| C13 | Coverage | Every screen reaches the replay, including DocuSign and acknowledgment | Compare the screens walked with the screens replayed | Record any screen that is missing (DocuSign was not rendered before) |
| C14 | Health data | Any PHI on any screen | Scan every screen | None. Record N/A |

## 6. Workflows and test sheets

### 6.1 Group 1, Individual(k), `retsupport-qax`

Two combinations on one partner, as agreed. Each is advisor then sponsor, every field filled.

| Combination | Existing plan answer | Why |
| --- | --- | --- |
| G1-A Transfer | Yes. Date and sequence number entered. Prior plan screen shown | Adds the prior plan fields |
| G1-B Startup | No | Prior plan screens are skipped |

Partner: pending Swapnil's choice (Q2). Recommendation is Ascensus Balance Forward. It had the most empty and cleartext findings, so a fix would show most clearly. Old record: Ascensus BF, Ameriprise, J.P. Morgan. The three differed.

Open the app: `C:\Development\workspace\doe-qa-automation`, `.\Open-QaApp.ps1 -Group 1 -App AscensusBF`.

**Steps to run by hand (same for both combinations)**

1. Advisor page. Firm name, advisor first and last, CRD, firm address, city, state, zip, email, phone. Client business name, client first and last, business address, city, state, zip, email, phone.
2. Existing plan question. G1-A: Yes, then plan effective date and sequence number. G1-B: No.
3. Finish. Write down the clock time, the business name, and the onboarding and plan ids. Add the plan to `doe-qa-automation\Docs\PLAN-LEDGER.md`.
4. Open the sponsor link from the setup mail. Do not paste the link token anywhere.
5. Business information. Establishment date, tax year end, EIN, NAICS, business type.
6. Prior plan screen (G1-A only).
7. Participants. First, last, relationship.
8. Eligibility. Age and service.
9. Owner. Name, SSN, birth date, address 1 and 2, city, state, zip, Traditional and Roth account numbers.
10. Spouse. Same fields as the owner.
11. Successor. Dropdown, then first, last, personal email.
12. Employer acknowledgment.
13. DocuSign demo. Sign.
14. Feedback modal. Rating and a harmless free-text sentence.
15. Welcome screen.
16. In LogRocket, find the session by time. Replay each screen above and fill the sheet.

**Sheet, repeated for G1-A and G1-B** (Result is Not run until watched)

| Screen | Field | Criterion | Typed | Result | Session link and time | Note |
| --- | --- | --- | --- | --- | --- | --- |
| Advisor | Firm name, advisor first, last | C1 | | Not run | | |
| Advisor | CRD | C2 | | Not run | | |
| Advisor | Firm address, city, zip, email, phone | C1 | | Not run | | |
| Advisor | State dropdown | C5 | | Not run | | |
| Advisor | Client business, first, last, address, city, zip, email, phone | C1 | | Not run | | |
| Plan details | Effective date | C6 | | Not run | | |
| Plan details | Sequence number | C2 | | Not run | | |
| Business info | Establishment date | C6 | | Not run | | |
| Business info | EIN, NAICS | C2 | | Not run | | |
| Business info | Tax year end, business type | C5 | | Not run | | |
| Participants | First, last | C1 | | Not run | | |
| Participants | Relationship | C5 | | Not run | | |
| Eligibility | Age, service | C5 | | Not run | | |
| Owner | SSN, birth date | C2, C6 | | Not run | | |
| Owner | Address, city, zip | C1 | | Not run | | |
| Owner | State | C5 | | Not run | | |
| Owner | Traditional and Roth account numbers | C3 | | Not run | | |
| Owner | Name in the heading | C8 | | Not run | | |
| Spouse | Same fields as the owner | C1 to C3, C5, C6, C8 | | Not run | | |
| Successor | Dropdown | C5 | | Not run | | |
| Successor | First, last, personal email | C1 | | Not run | | |
| Any | Required-field message | C9 | | Not run | | |
| Feedback | Additional Comments | C7 | | Not run | | |
| Any | Address bar and link token | C4 | | Not run | | |
| Any | DocuSign and acknowledgment present in replay | C13 | | Not run | | |
| Session list | Display name | C12 | | Not run | | |
| Session | Custom events and user panel | C12 | | Not run | | |
| Network | Submission GET and PUT bodies | C11 | | Not run | | |
| All | PHI scan | C14 | | Not run | | |

### 6.2 Group 2, BAML Individual(k), `secure-qa`

One plan. `.\Open-QaApp.ps1 -Group 2 -App BamlIk`.

Same criteria. Extra screens: sign-in and OTP (C4), the plan and fund lineup (C10), owner and spouse person validation (C2, C6, C9), business information, funding (C3), documents.

Known stop: the 2026-11-17 BAML run stopped at the funding screen. It needs a non-real routing number and bank account number. No approved fixture exists. A real number is never used. The Group 2 sheet is built after Q4 is answered. Old screenshot-only observations are in `..\observations.md`. They are not a matched replay.

## 7. Blockers and what is not verified

| Item | State |
| --- | --- |
| LogRocket sign-in | Integrated browser shows the Log In form on 2026-11-20. 2026-11-17 SAML sign-in returned Microsoft error 53003, a device policy. Not bypassed. Swapnil or IT must resolve it, or Swapnil reads the replay in his managed Chrome and gives the session link and time |
| Group 1 partner and combinations | Waiting on Q2 |
| BAML funding fixture | Waiting on Q4 |
| Any masking result | None. Nothing in this folder is a result yet |

## 8. Questions to take to Matt Hersh

These go to Matt through the thread Ashay started. Each stays open until answered.

| Id | Question | Source |
| --- | --- | --- |
| Q1 | Must read-only owner and spouse names in headings be masked, or are they accepted as already handled? | Old OBS-887606-032, OBS-887607-003, 007 |
| Q2 | (Internal, not for Matt) Which Group 1 partner? | Swapnil |
| Q3 | Are fund lineup names and tickers, and the landing page fee schedule, public reference data and therefore allowed? | OBS-887607-010 |
| Q4 | (Internal) Approved non-real routing and account fixture for BAML funding | **Answered 2026-11-20:** testing routing list + ShareBuilder QA account stored in `qa-tester-profile.md` / `doe-qa-automation\test-data\reference\routing-numbers.md` |
| Q5 | Is the last-four-only OTP destination display allowed? | OBS-887607-001 |
| Q6 | Is the session list display name allowed to be the client business name? It is a client identifier under K4 and K10 | OBS-887606-005 |
| Q7 | The submission response body held business, EIN, names, emails, and the sponsor link auth string. Is network body sanitising in scope for this release? | OBS-887606-006, 019, 025 |
| Q8 | DocuSign is a separate document and was not in the replay. Is that expected, or must it be tracked? | OBS-887606-020 |
| Q9 | May validation messages and date picker month and year stay readable? | Old Group 2 questions |
| Q10 | The session list name is the client business name plus the onboarding id. Is a business name in the session list acceptable, or must it be masked? Is the onboarding id intended as the identifier? | G1-A replay review, session list |
| Q11 | The feedback modal "Additional Comments" free text is recorded in cleartext. Should free text be masked, since a user may type personal data? | G1-A replay 12:27 |
| Q12 | DocuSign pages show EIN, plan number, name and address on screen. The replay has no DocuSign frames. Is it by design that DocuSign is not recorded? | G1-A replay, DocuSign gap |

## 9. Run log (what was actually done)

Logging rule: every entry records the plan id and the onboarding id together, for the same run.

### G1-A Transfer, Ascensus Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | Ascensus Balance Forward Individual(k), `retsupport-qax` (landing title and logo checked) |
| Business | QA Aspen Forge. Firm QA Aspen Advisors |
| Existing plan | Yes, with effective date and sequence number entered |
| Advisor Finish | About 3:36 PM EST. "Hang tight, we are submitting your request" shown, then the page title changed to the sponsor module |
| Plan id | 542636 |
| Onboarding id | `21448846-45a5-4739-9e7e-ba9ff6ce757d` |
| State in DB | `OpportunityCreatedInSalesforce`, 0 documents. Expected until the sponsor finishes |
| Advisor fields filled | CRD, advisor first, last, email, firm name, business name, dealer CRD, address 1 and 2, city, state, zip, phone. Client first, last, business, address 1 and 2, city, state, zip, email, phone. Plan effective date, sequence number. All synthetic |
| Mail | "Individual(k) onboarding link sent to QA Aspen Forge" 3:36 PM and "Set-up your Individual(k) plan" 3:36 PM arrived |
| Mimecast | The setup mail's "Get started" link goes through Mimecast Targeted Threat Protection, which asked the integrated browser to enroll the device with an emailed code. Swapnil completed that step himself and opened the sponsor flow. The link was not unwrapped |
| Sponsor part | About 3:41 to 3:47 PM EST. Screens: ready, before you start, review business, business information (establishment date, tax year end, EIN, NAICS, LLC), prior plan (prefilled), participant (Taylor Whitfield, Spouse), eligibility (age 18, service 6 months), owner (SSN, birth date, address 1 and 2, city, State Nebraska, zip, Traditional and Roth accounts), spouse (same fields, own SSN, birth date, accounts, State Nebraska), successor (Add another person: Morgan Ellison, email), acknowledgment, DocuSign (e-consent, adopt signature, 4 Sign Here, Finish twice), Welcome, feedback (Easy and a free-text comment, then Cancel) |
| DB after sponsor | `Final`, 4 documents, Complete (Get-QaPlanStates.ps1) |
| Sponsor Welcome email | "Welcome to your Individual(k) plan", Fri 11/20/2026 3:47 PM, "QA Aspen Forge IK Plan: 542636", to Jordan Whitfield. Screenshot: `evidence/Group1-Ascensus-BalanceForward-Transfer/sponsor-welcome-email-plan-542636.png` |
| Evidence files | `evidence/Group1-Ascensus-BalanceForward-Transfer/`: sponsor-welcome-email-plan-542636.png, sponsor-welcome-page.png, docusign-start.png |
| IDs together | Plan (client) id 542636. Onboarding id `21448846-45a5-4739-9e7e-ba9ff6ce757d`. DocuSign envelope id `8a29222e-eed3-89df-80d6-41cafeb51492` |
| LogRocket session | One session covers advisor and sponsor: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 . List row: name "QA Aspen Forge (+3 more)", the onboarding id shown under the name, November 20 3:34pm EST, 100 events, 17:21 total in the player, Windows, Electron |
| LogRocket access | The integrated browser opened the QA sessions list and the session replay on 2026-11-20 3:53 PM EST without a sign-in prompt |
| Not yet done | Replay field review for this session. The player opened and plays, but the integrated browser screenshot showed a stale frame at 8.361 s during playback, so no field has been judged |

Observations while running the sponsor part (not masking judgments yet):

- The spouse screen shows an extra field, "Personal email address", in the page structure that stayed hidden. Not typed.
- The spouse screen has "We live at the same address" and it stayed unchecked, so the address was typed in full.
- DocuSign (apps-d.docusign.com) showed the EIN, plan number, phone, name and address in cleartext on the document. DocuSign is a third-party page. Whether LogRocket records it is C13, to be read in the replay, and a question for Matt (Q on DocuSign scope).
- The sponsor session has a new Unqork view id per module. The advisor and sponsor parts are two LogRocket sessions.

Observation while filling: the advisor pages contain a `logRocketPanel` heading in the page structure. It is an Unqork component, so the page itself references LogRocket. Not judged as a masking finding.

The LogRocket session for the advisor part started in the Cursor integrated browser at about 3:34 PM EST. The browser tab was then reused for Outlook, so a second LogRocket session (sponsor part) will start when the sponsor link opens.

### G1-A replay review (2026-11-20, 4:35 PM EST, partial)

Session: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 . Plan 542636, onboarding `21448846-45a5-4739-9e7e-ba9ff6ce757d`. Player times are the replay clock (17:21 total). Screenshots are in `evidence/Group1-Ascensus-BalanceForward-Transfer/`.

How to recreate: open the link, pause, click the timeline at the time in the table, read the frame.

| Replay time | Screen and fields | Criteria | Result | Evidence |
| --- | --- | --- | --- | --- |
| 0:55 | Advisor, client business: first, last, business name, address 1 and 2 | C1 | Hatched, empty. Accepted | replay-0055-advisor-client-business-hatched.png |
| 1:06 | Advisor, client business: city, State dropdown and open option list, phone | C1, C5 | Hatched. The open State list is fully hatched. Masked, Pass | replay-0106-advisor-state-dropdown-masked.png |
| 8:44 | Sponsor eligibility: age and service dropdowns | C5 | Hatched. Masked, Pass | replay-0844-sponsor-eligibility-masked.png |
| 8:57 | Sponsor owner: first and last name (read-only), SSN, birth date | C1, C2, C6, C8 | Names hatched. SSN shows "Lorem ips" filler. Birth date hatched. Masked, Pass | replay-0857-sponsor-owner-top-masked.png |
| 9:06 to 9:10 | Sponsor owner: address 1 and 2, city, zip, State, Traditional and Roth account numbers | C1, C3, C5 | Filler text ("Lorem ipsum dol", "Lorem", "Lorem ip") in hatched boxes. State hatched. Masked, Pass | replay-0910-sponsor-owner-address-accounts-masked.png |
| 9:26 to 9:40 | Sponsor spouse: address, city, zip, State, account numbers | C1, C3, C5 | Address, city, zip filler. State hatched. Account boxes hatched, empty at that frame. Masked or empty, Pass | replay-0926-sponsor-spouse-masked.png |
| 9:54 | Sponsor successor: first, last, personal email | C1 | Hatched, empty. Accepted | replay-0954-sponsor-successor-hatched-empty.png |
| 10:14 | Sponsor acknowledgment checkbox | n/a | Checkbox only. Not PII | replay-1014-sponsor-acknowledgment.png |
| 12:27 | Feedback modal: Additional Comments | C7 | **Cleartext, Fail.** The sentence I typed, "QA masking test comment. Please ignore.", is readable. It is a harmless test sentence, but the field is not masked, so a real user could type personal data there | CLEARTEXT-replay-1227-feedback-comment.png |
| list | Session list name | C12 | The session is listed by the business name "QA Aspen Forge (+3 more)" with the onboarding id under it. Business name is client data. Question for Matt (Q10 below) | |
| 10:14 to 12:24 | DocuSign | C13 | No DocuSign frames in the replay. The page URL goes from the acknowledgment to the Welcome page with the envelope id. DocuSign appears not to be recorded, which is good given the cleartext on that page. Confirm with a second look | |

Not yet reviewed in this session: advisor firm info page (firm name, CRD, address, phone, state), plan details (effective date, sequence), sponsor business information (establishment date, EIN, NAICS, tax year end, business type), prior plan screen, participant name and relationship, Network tab (GET and PUT bodies), custom events and user panel, PHI scan. The screenshot tool shows the previous frame after a seek, so take two screenshots after each seek.

### G1-B Startup, Ascensus Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | Ascensus Balance Forward Individual(k), `retsupport-qax` |
| Business | QA Birch Harbor. Client Casey Marlowe. Firm QA Aspen Advisors, business QA Aspen Desk |
| Existing plan | No (Startup). No prior plan transfer screens |
| Advisor part | 4:48 to 4:51 PM EST. Fields: CRD, advisor first, last, email, firm name, business name, **dealer CRD 7310482 (new)**, address 1 and 2, city, State Oklahoma, zip, phone. Client: first, last, business, address 1 and 2, city, State Nebraska, zip, email, phone. Existing plan No, Finish |
| Validation seen | "Please enter a unique Dealer CRD number." when the dealer CRD from G1-A (6249274) was reused. Dealer CRD must be unique per run. Error messages are acceptable under the rules |
| Plan id | 542637 (shown in the DocuSign form and in the Welcome email) |
| Onboarding id | `f604c629-12b3-4191-8ae7-aeca799399b8` |
| Mail | "Individual(k) onboarding link sent to QA Birch Harbor" and "Set-up your Individual(k) plan" 4:50 PM. Mimecast link opened without a prompt (device already enrolled) |
| Sponsor part | 4:52 to 4:58 PM EST. Screens: ready, before you start, review business, business information (establishment date 06/10/2020, tax year end 06/30, EIN, NAICS 332710, business type S Corporation), "Has the business ever had a non-IRA based retirement plan?" (No), "Have the business taxes been filed for the prior tax year?" (Yes), welcome interstitial, anyone else participates (Yes: Riley Marlowe, Spouse), eligibility (age 19, service 3 months), owner (SSN, birth date 04/22/1981, address 1 and 2, city, State Nebraska, zip, Traditional and Roth accounts), spouse (own SSN, birth date, address, State, accounts), successor (Add another person: Jordan Pemberton, email), acknowledgment, DocuSign (e-consent, adopt signature, Sign Here x5 incl. fields that appear after signing, Finish), Welcome, feedback (Easy, free-text comment, Cancel) |
| DB after sponsor | `Final`, 4 documents, Complete |
| Sponsor Welcome email | "Welcome to your Individual(k) plan", Fri 11/20/2026 4:58 PM, "QA Birch Harbor IK Plan: 542637". Confirmation email "QA Birch Harbor Individual(k) onboarding complete" 4:58 PM. Screenshot: `evidence/Group1-Ascensus-BalanceForward-Startup/sponsor-welcome-email-plan-542637.png` |
| Evidence files | `evidence/Group1-Ascensus-BalanceForward-Startup/`: sponsor-welcome-email-plan-542637.png, docusign-start.png, sponsor-feedback-modal-typed.png |
| DocuSign form | Shows plan number 542637, EIN, phone, name, address in cleartext on the DocuSign page (third party). Same question as G1-A (C13) |
| IDs together | Plan 542637. Onboarding `f604c629-12b3-4191-8ae7-aeca799399b8` |
| LogRocket session | To be taken from the session list (name "QA Birch Harbor", about 4:48 PM EST). Replay review not done yet |

### G1-C Transfer, Ameriprise Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | `AmeripriseBalFwdIk` (landing `style=ascensus&partner=ameriprise&product=AmeripriseBalFwdIk`) |
| Plan (client) ID | **542638** |
| Onboarding ID | **`2c13f306-9c3a-4482-a52d-60cb04dedac4`** |
| Business | QA Cedar Ridge, 51 Cedar Ridge Rd Unit 3, Boise ID 83702. Client Avery Lindqvist |
| Existing plan | Yes. Effective date 01/01/2022, sequence 001 |
| Advisor part | about 5:02 to 5:05 PM EST. CRD 6249274 autopopulates firm, advisor name, state and email. Firm and business names are read-only. There is **no Dealer CRD field** on Ameriprise |
| Mail | "Set-up your Individual(k) plan" 5:03 PM, "Get started" link (Mimecast, opens) |
| Sponsor part | about 5:04 to 5:11 PM EST |
| Sponsor screens | Ready, before you start, review business, business info (est. 03/15/2019, tax year end 09/30, EIN 72-4431057, NAICS 541611, LLC), prior plan screen (prefilled 01/01/2022 and 001), welcome interstitial, anyone else (Yes: Mika Lindqvist, Spouse), eligibility (19 years, 3 months), owner (SSN, DOB 05/17/1982, address 417 Alder Park Way Apt 8 Boise ID 83706, Traditional and Roth accounts), spouse (same pattern, DOB 11/02/1984), successor (Add another person: Sloane Ashworth, email), acknowledgment checkbox, DocuSign (4 documents, 4 signatures), Welcome page, feedback modal (comment typed, Cancel) |
| DB | `Final`, 4 documents, Complete (checked 5:11 PM) |
| Emails | Welcome "QA Cedar Ridge IK Plan: 542638" 5:10 PM. Also "Ascensus Request for Prior Plan Information - 542638" 5:10 PM (transfer only) and DocuSign "Completed: Your documents" |
| Evidence | `evidence/Group1-Ameriprise-Transfer/` (`sponsor-welcome-email-plan-542638.png`, `sponsor-feedback-modal-typed.png`, `docusign-adopt-signature.png`) |
| Page note | The accessibility tree of the business-info page lists a heading named `logRocketPanel` (a component on the page). Ask Matt whether it is intended |
| LogRocket session | To be taken from the session list (name "QA Cedar Ridge", about 5:02 PM EST). Replay review not done yet |

Rule for this run: SSN, account numbers and other values were typed as synthetic QA data only. They are not copied here.

### G1-D Startup, Ameriprise Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | `AmeripriseBalFwdIk` |
| Plan (client) ID | **542639** |
| Onboarding ID | **`20d2fab7-9647-4f47-b0e8-e1d93b2300e0`** |
| Business | QA Dune Harbor, 22 Dune Avenue Suite 9, Fargo ND 58102. Client Rowan Pellegrini |
| Existing plan | No (Startup) |
| Advisor part | about 5:12 to 5:14 PM EST. CRD 6249274 autopopulates. No Dealer CRD field |
| Mail | "Set-up your Individual(k) plan" 5:14 PM |
| Sponsor part | about 5:15 to 5:21 PM EST |
| Sponsor screens | Ready, before you start, review business, business info (est. 07/22/2021, tax year end 12/31, EIN 72-4452389, NAICS 238220, Partnership), non-IRA plan question (answered No), taxes filed (Yes), welcome interstitial, anyone else (Yes: Tessa Pellegrini, relationship Business Partner; the list for Partnership is Spouse, Business Partner, Business Partner's Spouse), eligibility (20 years, 4 months), owner (SSN, DOB 02/09/1979, 318 Prairie Rose Lane Unit 12 Fargo ND 58103, Traditional and Roth accounts), partner (SSN, DOB 08/30/1981, 74 Willow Bend Road Apt 3B Moorhead MN 56560, accounts), successor (Add another person: Wren Calloway, email), acknowledgment checkbox, DocuSign (4 signatures), Welcome page, feedback modal (comment typed, Cancel) |
| DB | `Final`, 4 documents, Complete (checked 5:21 PM) |
| Emails | Welcome "QA Dune Harbor IK Plan: 542639" 5:21 PM, DocuSign "Completed: Your documents" 5:21 PM |
| Evidence | `evidence/Group1-Ameriprise-Startup/` (`sponsor-welcome-email-plan-542639.png`, `sponsor-feedback-modal-typed.png`) |
| Observation (not a masking item) | On the non-IRA retirement plan page the question heading appears twice on Startup with Partnership. The page then showed "Has the business taxes been filed" as the next question. Tell the team the duplicate heading is on the page |
| Observation | The "Business partner" flow has no "We live at the same address" checkbox on the partner page |
| LogRocket session | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (the session list names it QA Dune Harbor; it holds G1-B, G1-C and G1-D because the same browser tab was reused) |

### G1-E Transfer, J.P. Morgan Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | `JPMorganBalFwdIk` (landing `style=jpm&partner=jpmorgan&product=JPMorganBalFwdIk`) |
| Plan (client) ID | **542640** (shown as "Client Number: 542640" in the advisor Confirmation email) |
| Onboarding ID | **`0ce6e931-0972-4614-9d49-d66f1f634de1`** |
| Business | QA Elmwood Point, 88 Elmwood Point Road Unit 9, Madison WI 53703. Client Quinn Harrowgate. Advisor Jordan Kellerman, firm QA Elmwood Advisory |
| Existing plan | Yes. Effective date 01/01/2022, sequence 001 |
| Advisor part | about 5:26 to 5:31 PM EST. The landing page has Advisor CRD (optional) OR advisor first, last name and email. Typing a CRD **clears** first, last and email, so type names only. Firm page then asks business name, advisor firm name, first, last, **Advisor CRD number (required)**, address 1 and 2, city, State, zip, email, phone. Then client business page and the existing plan question |
| Mail | "Set-up your Individual(k) plan" 5:31 PM with "Get started" link (Mimecast). "Individual(k) onboarding link sent to QA Elmwood Point" 5:31 PM to the advisor |
| Sponsor part | about 5:32 to 5:38 PM EST |
| Sponsor screens | Ready, before you start, review business, business info (est. 04/18/2020, tax year end 06/30, EIN, NAICS 523930, LLC), prior plan screen (prefilled 01/01/2022 and 001), welcome interstitial, anyone else (Yes: Mara Harrowgate, Spouse), eligibility (20 years, 2 months), owner (SSN, DOB, address, State Wisconsin, Traditional and Roth accounts), spouse (same pattern), successor (Add another person: Tobias Fenwick, email), acknowledgment checkbox, DocuSign (4 signatures), Welcome page, feedback modal (comment typed, Cancel) |
| DB | `Final`, 4 documents, Complete (checked 5:39 PM) |
| Emails | Advisor "Confirmation: QA Elmwood Point Individual(k) onboarding complete" 5:38 PM (has Client Number), "Ascensus Request for Prior Plan Information - 542640 QA Elmwood Point IK Plan" 5:38 PM, DocuSign "Completed: Your documents" 5:39 PM x2. **No sponsor "Welcome to your Individual(k) plan" mail had arrived 3 minutes later** (checked once). J.P. Morgan sends the advisor Confirmation instead; recheck later |
| Evidence | `evidence/Group1-JPMorgan-BalanceForward-Transfer/` (`advisor-confirmation-email-client-number-542640.png`, `sponsor-feedback-modal-typed.png`) |
| Note | The Welcome page URL carries `envelopeId` and `products=JPMorganBalFwdIkSponsor` |
| LogRocket session | To be taken from the session list (name "QA Elmwood Point", about 5:26 PM EST). Replay review not done yet |

Rule for this run: SSN, account numbers and other values were typed as synthetic QA data only. They are not copied here.
### G1-F Startup, J.P. Morgan Balance Forward, 2026-11-20

| Item | Value |
| --- | --- |
| Product | `JPMorganBalFwdIk` (same landing as G1-E) |
| Plan (client) ID | **542641** |
| Onboarding ID | **`377b39de-8a46-4a24-a46e-d70a8a34a4d1`** |
| Business | QA Fernbrook Landing, 41 Fernbrook Lane Suite 12, Boulder CO 80302. Client Elliot Vandermeer. Advisor Dana Whitcombe, firm QA Fernbrook Advisory |
| Existing plan | No |
| Advisor part | about 5:40 to 5:43 PM EST, same screens as G1-E |
| Mail | "Set-up your Individual(k) plan" 5:43 PM with its own Mimecast "Get started" link |
| Sponsor part | about 5:44 to 5:48 PM EST |
| Sponsor screens | Ready, before you start, review business, business info (est. 09/09/2023, tax year end 03/31, EIN, NAICS 541990, **S Corporation**), non-IRA retirement plan question (answered No, then Continue; **one** heading this time, unlike Partnership in G1-D), taxes filed (Yes), welcome interstitial, anyone else (Yes: Nina Vandermeer, the only relationship choice is Spouse), eligibility (19 years, 1 month), owner (SSN, DOB, address, State Colorado, accounts), spouse (same pattern), successor (Add another person: Priya Castellanos, email), acknowledgment checkbox, DocuSign (4 signatures), Welcome page, feedback modal (comment typed, Cancel) |
| DB | At 5:50 PM state `SaveDocumentToCliffSubmitted`, 4 documents, Not final yet. Recheck |
| Evidence | `evidence/Group1-JPMorgan-BalanceForward-Startup/` (`sponsor-feedback-modal-typed.png`) |
| LogRocket session | To be taken from the session list (name "QA Fernbrook Landing", about 5:40 PM EST). Replay review not done yet |

Rule for this run: SSN, account numbers and other values were typed as synthetic QA data only. They are not copied here.
### G1-G Transfer, Ascensus Daily Level Comp (LC), 2026-11-20. Blocked at Funding

| Item | Value |
| --- | --- |
| Product | `AscensusDailyLCIk` (landing `style=ascensus&partner=ascensus&product=AscensusDailyLCIk`) |
| Plan (client) ID | **542642** |
| Onboarding ID | **`513eb92c-2ae6-4493-8cd9-c07967b356e0`** |
| Business | QA Gullwing Terrace, 12 Gullwing Terrace Lane Bldg B, Sarasota FL 34236. Client Marcus Delacroix-Boyd. Advisor Lena Ostrander |
| Existing plan | Yes. Effective date 02/01/2023, sequence 001 |
| Advisor part | about 5:50 to 5:56 PM EST. Landing: names and email (no CRD). Firm page (new for Daily): business name, **Branch number, Rep ID**, advisor CRD, address, phone. **Dealer information page**: Dealer CRD (9120553), dealer business name, address, dealer phone. Client business page. Existing plan Yes with date and sequence. **Create a fund list** page (new for Daily): choose Ticker, pick funds from the list (two added), choose a Default fund. Finish. "You're all set!" |
| Mail | "Set-up your Individual(k) plan" 5:56 PM with Mimecast "Get started" link |
| Sponsor part | about 5:58 to 6:03 PM EST. Ready, before you start, review business, business info (est. 11/03/2018, tax year end 12/31, EIN, NAICS 722511, LLC), prior plan screen, welcome interstitial, anyone else (Yes: Gwen Delacroix-Boyd, Spouse), eligibility (21 years, 3 months), owner, spouse, successor (Add another person: Ingrid Moreau, email), then "You're almost there! Let's set up your plan funding", then **Funding page (Routing number, Account number, Account type)** |
| Stop | **Blocked at Funding.** Routing and account numbers are required. No approved non-real fixture was confirmed for this product, so none was typed. The page is empty in `evidence/Group1-Ascensus-Daily-Transfer/sponsor-funding-screen-stop-empty.png` |
| DB | `OpportunityCreatedInSalesforce`, 0 documents, Not final (6:00 PM). Expected for a stop at Funding |
| Open point | The team's DOE product links note lists a ShareBuilder QA test bank account (`Bank Account # 333555222, Routing # (ANY)`). It is not stated that this is approved for DOE Daily or BAML funding, and a routing number needs a valid format. Not used. Ask Swapnil (Q4) |
| LogRocket session | To be taken from the session list (name "QA Gullwing Terrace", about 5:50 PM EST). Replay review not done yet. The replay will show the Branch number, Rep ID, Dealer and fund list pages, and the empty Funding page |

Rule for this run: SSN, account numbers and other values were typed as synthetic QA data only. They are not copied here.
### Replay review, session 6-01a1faee-a8e4 (2026-11-20 evening, partial)

Link: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 . One session of 33:05 holds G1-B, G1-C and G1-D. Screenshots: `evidence/LR-session-6-01a1faee-a8e4/`.

| Replay time | Run | Screen | Result |
| --- | --- | --- | --- |
| 00:54 | G1-B | Advisor firm info (address 2, city, State, phone) | Masked. Error "Please enter a unique Dealer CRD number." shown (accepted) |
| 01:45 | G1-B | Client business (address, city, State list open, phone) | Masked. "P.O. Box not accepted." text visible (accepted) |
| 04:00 | G1-B | Sponsor business info (EIN, NAICS) | EIN and NAICS masked. Establishment date, tax year end and business type shown blank (accepted) |
| 06:03 | G1-B | Anyone else participating | First, last masked (Lorem), relationship hatched |
| 06:36 and 06:46 | G1-B | Owner page (SSN, DOB, address, city, zip, accounts) | Masked or blank |
| 17:56 | G1-C | Owner address, accounts | Masked |
| 28:14 | G1-D | Non-IRA page | Duplicate question heading (observation) |
| 29:29 | G1-D | Owner address, accounts | Masked (Lorem filler) |
| 32:11 | G1-D | DocuSign "Hang tight" | URL carries a DocuSign `envelopeId` value |
| 32:42 | G1-D | Feedback modal | Comment box empty at this moment. Typed text is not shown in this frame |
| 32:55 | G1-D | Welcome page | No PII |

Not yet reviewed in this session: Network and Session Info & Events panels, spouse and partner pages, successor, eligibility, G1-C business info, G1-D business info. Do not call this session fully cleared.

Extra question for Matt: the replay URL contains the DocuSign `envelopeId` (and `products=...` query). Is an envelope id acceptable in LogRocket URL capture?
### Replay review, session 6-01a1fb1f-8431 (2026-11-20 evening, partial)

Link: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb1f-8431-7b54-afae-eb42f4c242ba/0 . Session of 20:42, started 5:41:48 PM EST. The list names it "QA Gullwing Terrace". It holds the **G1-F** J.P. Morgan Startup client page and Welcome, then the whole **G1-G** Ascensus Daily Transfer run. Screenshots: `evidence/LR-session-6-01a1fb1f-8431/`.

| Replay time | Run | Screen | Result |
| --- | --- | --- | --- |
| 01:01 | G1-F | JPM client business (names, address, city, zip, email, phone) | Every input hatched (masked) |
| 07:52 | G1-F | "You're all set!" | No PII |
| 09:11 | G1-G | Advisor firm info (business name, advisor first and last, **Branch number, Rep ID**, advisor CRD, address) | All masked (hatched or Lorem filler) |
| 09:52 | G1-G | Dealer information (Dealer CRD) | Masked |
| 15:35 | G1-G | Advisor "You're all set!" | No PII |
| 17:55 | G1-G | Sponsor owner page (SSN, DOB, **personal email**, address, city, zip) | Masked or blank |
| 20:42 | G1-G | Funding (Routing number, Account number, empty at the stop) | **Both inputs hatched even though nothing was typed, so masking is attached to the field** |

Not yet reviewed in this session: dealer address and phone rows, fund list page, Network and Session Info & Events panels, eligibility, participant and spouse pages.
### G1-H Transfer, Amundi Daily (Victory brand), 2026-11-20. Complete

| Item | Value |
| --- | --- |
| Product | Landing `style=amundi&partner=amundi&product=AmundiDailyIk`. Sponsor mail opens as **Victory** (`style=victory`) |
| Plan (client) ID | **542645** |
| Onboarding ID | **`dbc86985-8676-4b5b-a83f-4fc056c00ba3`** |
| Business | QA Iris Cove Partners, 27 Iris Cove Lane Bldg C, Seattle WA 98101. Client Helena Voss-Quintana. Advisor Lena Ostrander. Firm QA Iris Cove Advisors. Dealer number 9120991 |
| Existing plan | Yes. Effective date 04/01/2021, sequence 001 |
| Advisor part | about 7:08 to 7:10 PM EST. Landing, firm, dealer, client, existing plan Yes, fund list, "You're all set!" |
| Mail | "Set-up your Individual(k) plan" 7:11 PM Mimecast "Get started" |
| Sponsor part | Through Funding (QA test routing from the tester list + ShareBuilder QA test account, Checking), fee payment **Invoice me**, acknowledgment checkbox, DocuSign (Adoption Agreement + remaining required Sign Here tabs), Welcome page, feedback modal (comment typed, Cancel) |
| Funding fixture | From Swapnil's testing bank list (stored in `qa-tester-profile.md` and `doe-qa-automation\test-data\reference\routing-numbers.md`). Values not repeated here |
| Observation | DocuSign document text showed business type **Sole Proprietorship** even though the form choice was **LLC** |
| DB | **Final**, **5 documents**, Complete (7:34 PM EST) |
| Evidence | `evidence/Group1-Amundi-Daily-Transfer/` (funding stop earlier; `sponsor-feedback-modal-typed.png`) |
| LogRocket sessions | Main (23:24, 7:07 PM EST): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb6d-f032-7335-a641-9d47af5568f2/0 . Tail (04:34, 7:32 PM EST): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb85-36d9-720d-9322-28d4b4929752/0 |

### Replay review, Amundi / Victory sessions (2026-11-20 evening, partial)

Evidence: `evidence/LR-session-6-01a1fb6d-f032/` and `evidence/LR-session-6-01a1fb85-36d9/`.

| Replay time | Session | Screen | Result |
| --- | --- | --- | --- |
| 19:33 | 6-01a1fb6d-f032 | Funding (routing, account, Checking/Savings) before typed values | Fields empty. Empty accepted. (Typed values frame not captured in this pass; live run typed QA fixture) |
| 22:33 | 6-01a1fb6d-f032 | Employer Acknowledgment | Checkbox / acknowledgment text only. No PII fields |
| 23:22 | 6-01a1fb6d-f032 | Preparing documents → DocuSign | No PII. URL later carries `envelopeId` (same as other runs) |
| 00:40 and 01:10 | 6-01a1fb85-36d9 | Feedback modal | Modal open. Additional Comments box present. Typed cleartext not confirmed in these frames (live evidence has typed comment). Treat like G1-A: check again if cleartext appears when the typed moment is found |
| 04:34 | 6-01a1fb85-36d9 | Welcome "You're all set!" | No PII |

Not yet reviewed: advisor firm / dealer / fund list, owner and spouse pages, Network panel. Plan creation is Complete; masking review for Amundi is partial but session links and evidence are in the record.

### G2-A BAML Individual(k), 2026-11-20. Blocked at Funding

Two onboardings were opened. The first was abandoned at the phone OTP. The second used Swapnil's phone ending 4266 and reached Funding.

#### Abandoned attempt (phone OTP miss)

| Item | Value |
| --- | --- |
| Plan (client) ID | **542643** |
| Onboarding ID | **`3b7225a0-5976-41e9-88f3-f96e3ca97602`** |
| Phone on the form | Test number ending 0149 (not Swapnil's). Email OTP (type 3) was in `Msvc_Onboarding.OTP`. The phone OTP row (type 1) had **no** `LastOtpCodeIssued` |
| Stop | Abandoned at phone OTP. Do not continue |

#### Completed to Funding (use this one)

| Item | Value |
| --- | --- |
| Entry | `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik` → Unqork `landingpagebaml` |
| Plan (client) ID | **542644** |
| Onboarding ID | **`f84cebef-48d4-45cf-a84a-9794f2c45d70`** |
| Offering | `BAMLDailyIKNoAdv` |
| Sponsor (synthetic) | Bianca Thornquist. Business **QA Heronsgate Studio**, 48 Heronsgate Court Suite 5, Denver CO 80202. Spouse Odette Thornquist. Successor Ingrid Moreau |
| Phone on the form | Swapnil's cell ending **4266** (profile phone). Email and phone OTP both landed in `OTP` for this onboarding. Query: `SELECT * FROM OTP WHERE UserId IN (SELECT Id FROM dbo.[User] WHERE OnboardingId = @OnboardingId)`. Helper: `doe-qa-automation\Get-QaOtp.ps1 -OnboardingId <id>`. Script source of truth also at `C:\Retirement\Team Ravens\DB Scripts - SQL Server\Msvc_Onboarding DB Scripts.sql` |
| Steps done (about 6:16 to 6:58 PM EST) | Landing → disclosure (CRS PDF tab, close it) → email OTP → "Text me" at ***-***-4266 → phone OTP → Sales Referral Source (Bank/Branch associate) → Before you start (eligibility checkbox) → business info (names, address, State, zip, email, phone) → Tell us more (est. 06/15/2019, tax year end 12/31, EIN, NAICS 541430, LLC) → existing Individual(k) Yes (effective 03/01/2022, sequence 001) → welcome interstitial → Fund Lineup (read-only list, then default funds) → anyone else Yes (Odette, Spouse) → eligibility (21 years, 12 months, left as pre-selected) → owner (SSN, DOB, personal email, address) → spouse (SSN, DOB, distinct email, address) → successor Add another person (Ingrid) → funding thank-you → **Funding** |
| Stop (first pass) | Blocked at Funding initially. Evidence empty stop: `evidence/Group2-BAML-IndividualK/sponsor-funding-screen-stop-empty.png` |
| Resume 2026-11-20 ~7:48 PM | Email "Set up your Solo(k) plan" Get started → phone OTP → click-through → Funding. QA bank fixture accepted (tester routing list + ShareBuilder test account). Review Completed for Business / Plan / Funding. Almost done → Employer acknowledgment → **DocuSign "Preparing the documents" hung** (still spinning after several minutes, 0 docs). Abandoned; restarted from initialize |
| DB | Still blank / 0 docs on 542644 |
| LogRocket sessions | Main run (44:24, started 6:06 PM EST, list name **baml User**, onboarding id in list): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb35-ed98-77c3-9836-d6c22c400525/0 . Short tail session (03:13, 6:56 PM, name **QA Heronsgate Studio**): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb64-46a3-790b-adb7-904b44edfde9/0 |

#### Restart e2e (DocuSign hang fix), 2026-11-20 ~7:47 to 8:20 PM EST

| Item | Value |
| --- | --- |
| Entry | Fresh `baml/initialize?plandesigntype=ik` |
| Plan (client) ID | **542646** |
| Onboarding ID | **`f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4`** |
| Submission | `6b00ee75fad1b764c05ecccb` |
| Offering | `BAMLDailyIKNoAdv` |
| Sponsor (synthetic) | Bianca Thornquist. Business **QA Heronsgate Studio 2**, Denver CO. Successor Ingrid Moreau. Additional participant **No** (no spouse this run) |
| Phone | Ending **4266**. Email + phone OTP via `Get-QaOtp.ps1` (codes not saved) |
| Bank fixture | Tester routing list default + ShareBuilder QA account (Checking). Fee page then contribution page (same-account checkbox) |
| Steps | Landing → disclosure → email OTP → phone OTP → referral Skip → business → Tell us more → existing IK **No** → non-IRA **No** → taxes → plan design → fund list → additional participant No → eligibility → owner → successor Add another → Funding → Review → Almost done → Employer ack → DocuSign (signed) → You're all set → feedback (typed, Close) |
| DocuSign | Preparing reached 100% and opened. Electronic records agree → Required Sign Here ×4 → Finish. `event=signing_complete` |
| DB at ~8:21 PM | Plan **542646**, state blank, **3** documents. Not `Final` yet (BAML may differ from Group 1). Live flow reached You're all set |
| LogRocket | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb92-f651-7385-836d-9ea736122cec/0 (list name **baml User**, onboarding id in list, ~32:37, started 7:47 PM EST) |

OTP note for next runs: with Swapnil's phone ending 4266 both email (type 3) and phone (type 1) codes are stored in `OTP.LastOtpCodeIssued`. With a disposable test phone, the phone row can stay empty. Never save the OTP in the story folder. Confirmed against the Team Ravens `Msvc_Onboarding DB Scripts.sql` query.

### Replay review, BAML sessions (2026-11-20 evening)

Evidence: `evidence/LR-session-6-01a1fb35-ed98/`, `evidence/LR-session-6-01a1fb64-46a3/`, and `evidence/LR-session-6-01a1fb92-f651/`.

| Replay time | Session | Screen | Result |
| --- | --- | --- | --- |
| 11:43 | 6-01a1fb35-ed98 | Phone OTP choice ("Text me" / "Call me") | Phone shown as `***-***-4266` (last four visible, same as live UI). Ask Matt if last-four on this screen is acceptable (Q) |
| 15:43 and 19:43 and 44:24 | 6-01a1fb35-ed98 | Owner "Tell us more about yourself" (first, last, SSN, DOB, personal email, address 1 and 2) | Masked (hatched). Email shows Lorem filler (accepted) |
| 03:13 | 6-01a1fb64-46a3 | Funding (Routing number, Account number) | Both inputs hatched / masked even though empty. Account type radios visible (accepted) |
| ~04:09 | 6-01a1fb92-f651 | Funding contributions (routing, account) after typed values | **Masked** (Lorem + hatch). Account type radios visible (accepted). Evidence: `funding-contributions-masked.png` |
| ~30:31 | 6-01a1fb92-f651 | Feedback Additional Comments | **Fail: typed comment is cleartext** (same pattern as G1-A). Evidence: `feedback-comments-cleartext.png`. Value not copied here |

Not yet reviewed on restart session: landing/disclosure, email OTP boxes, business EIN/NAICS, owner SSN frame (events exist), Network panel.

### G2-B ShareBuilder purchase simulator, 2026-11-20. Not run with fixture yet

| Item | Value |
| --- | --- |
| Entry | `https://retsupport-qax.unqork.io/app/partner-site` (route `#/workflow/partner-site/purchase`) |
| Form | First Name, Last Name, Business Email Address, Phone Number, Business Name, Address 1 and 2, City, State, ZIP, Group or Individual(k), existing plan Yes or No, Safe Harbor Yes or No, Routing Number, Account Number, Account Type, Default model portfolio, partner fee discount fields, Partner Redirect URL, Submit Purchase |
| Stop | Form was opened earlier without submit. Bank fixture now exists (same QA routing + account as BAML Funding). **Still to run** with fixture + LogRocket |
| Plan and onboarding IDs | None created |

### Results summary

| Combination | Result | Session link |
| --- | --- | --- |
| G1-A Transfer | Created end to end. Replay reviewed in part: owner, spouse, successor, eligibility, State dropdowns masked or hatched. **Fail: feedback Additional Comments is cleartext.** Business info, advisor firm info, Network not yet reviewed | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 (one session). Plan 542636, onboarding `21448846-45a5-4739-9e7e-ba9ff6ce757d` |
| G1-B Startup | Created end to end (plan 542637, onboarding `f604c629-12b3-4191-8ae7-aeca799399b8`, Final, 4 docs). Replay (shared session, about 0 to 10 min): advisor firm page, client business page (address, city, State list open, phone), participant page, sponsor business info (EIN, NAICS), owner page all masked or blank. No cleartext seen on these screens. Other screens not yet seen | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (one session for G1-B, G1-C, G1-D; add ?t=1795211359632 for 00:54) |
| G1-C Transfer, Ameriprise | Created end to end (plan 542638, onboarding `2c13f306-9c3a-4482-a52d-60cb04dedac4`, Final, 4 docs). Replay (same session, about 14 to 23 min): owner address, city, zip, Traditional and Roth account numbers masked (hatched). Other screens not yet seen | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (same session) |
| G1-D Startup, Ameriprise | Created end to end (plan 542639, onboarding `20d2fab7-9647-4f47-b0e8-e1d93b2300e0`, Final, 4 docs). Replay (same session, about 24 to 33 min): non-IRA page shows duplicate heading (observation), owner address, city, zip, accounts show Lorem filler (masked), Welcome page has no PII, feedback modal seen empty. **Note: the URL carries a DocuSign envelopeId query value (see Q below).** | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (same session) |
| G1-E Transfer, J.P. Morgan | Created end to end (plan 542640, onboarding `0ce6e931-0972-4614-9d49-d66f1f634de1`, Final, 4 docs). Session linked; deep field scrub thin | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb13-1d88-7dec-a71f-94cd7d746c0f/0 |
| G1-F Startup, J.P. Morgan | Created end to end (plan 542641, onboarding `377b39de-8a46-4a24-a46e-d70a8a34a4d1`, Final, 4 docs). Replay (session 6-01a1fb1f-8431, 01:01 and 07:52): client business page masked, Welcome has no PII. Other screens of this run (advisor firm, owner) not seen | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb1f-8431-7b54-afae-eb42f4c242ba/0 (shared with G1-G) |
| G1-G Transfer, Ascensus Daily LC | Created through the advisor part and the sponsor part up to **Funding** (plan 542642, onboarding `513eb92c-2ae6-4493-8cd9-c07967b356e0`). Blocked at Funding, no routing or account fixture. Replay: advisor firm incl. Branch number and Rep ID, Dealer CRD, owner page, Funding inputs all masked. Dealer address, fund list, Network not yet seen | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb1f-8431-7b54-afae-eb42f4c242ba/0 |
| G1-H Transfer, Amundi Daily | **Complete** end to end (plan **542645**, onboarding `dbc86985-8676-4b5b-a83f-4fc056c00ba3`, Final, 5 docs). Replay (partial): Funding empty frame, acknowledgment, DocuSign, Welcome no PII, feedback modal seen. Advisor/owner/Network not yet seen | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb6d-f032-7335-a641-9d47af5568f2/0 and https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb85-36d9-720d-9322-28d4b4929752/0 |
| G2-A BAML | **E2E done** on restart plan **542646** / onboarding `f263bfd2-97bb-4ec3-9c3b-c9a3d9f66bb4` (prior 542644 DocuSign hang; 542643 abandoned). Replay: Funding masked; **Fail: feedback Additional Comments cleartext**. Earlier session also had owner masked and phone last-four on OTP choice | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb92-f651-7385-836d-9ea736122cec/0 (plus prior 6-01a1fb35-ed98 / 6-01a1fb64-46a3) |
| G2-B ShareBuilder | Simulator form seen earlier. Fixture now available. **Not submitted yet** | n/a |






