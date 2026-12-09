# 04 — Group 2: BAML (Merrill Edge) and ShareBuilder

> Area code `G2`. Sources: exploration 2026-11-05 `[Seen]` for landing and fees; release notes and data-dictionary notes `[Doc]` for deeper steps. BAML offering keys: `BAMLDailyIKNoAdv`, `BAMLDailyGroup`. ShareBuilder: `ShareBuilderDailyIKNoAdv`, `ShareBuilderDailyGroup`. Both use OTP sign-in for the sponsor. The real ShareBuilder site is third-party — use the **Purchase Site Simulator** only.

## Reference — BAML landing content `[Seen]`

| Plan | Heading | Setup fee | Recurring fee | Participant fee |
|------|---------|-----------|---------------|-----------------|
| Individual(k) | Complete your Solo(k) setup in just a few minutes! | $0 | $67.50 billed quarterly | $15 quarterly plus 0.70% asset costs |
| Group | A simple, affordable 401(k) plan tailored to fit your business. | $0 | $285 billed quarterly | $15 quarterly plus 0.70% asset costs |

0.70% breakdown shown on the page: fiduciary services 0.08% + call-center servicing 0.20% + account services, trading, custody and financial wellness 0.42%.

## A. BAML entry and landing

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-G2-001 | BAML Individual(k) entry from the Merrill Edge demo | P1 | Smoke | P1 | Seen | Merrill Edge QA demo page | 1. Choose the Individual(k) entry<br>2. Wait for redirects | 2. The onboarding portal initialises, an onboarding ID is created and the Merrill-branded landing page opens |
| TC-G2-002 | BAML Group entry from the Merrill Edge demo | P1 | Smoke | P1 | Seen | Merrill Edge QA demo page | 1. Choose the Group entry<br>2. Wait for redirects | 2. Group landing page opens with Merrill branding |
| TC-G2-003 | No error text visible during the redirect | P3 | Func | P3 | Seen | Slow network profile | 1. Start the entry<br>2. Watch the interstitial page | 2. Only the loading message is visible; no Error heading is shown to the user |
| TC-G2-004 | BAML Individual(k) fees and heading | P1 | Content | P1 | Seen | BAML Individual(k) landing | 1. Read heading and fees | 1. Content matches the reference table |
| TC-G2-005 | BAML Group fees and heading | P1 | Content | P1 | Seen | BAML Group landing | 1. Read heading and fees | 1. Content matches the reference table |
| TC-G2-006 | 0.70 percent breakdown text | P2 | Content | P2 | Seen | BAML landing | 1. Expand the fee detail | 1. Components sum to 0.70 percent and match the approved wording |
| TC-G2-007 | Things to know accordions | P3 | Content | P2 | Seen | BAML landing | 1. Expand each accordion including whether progress can be saved | 1. Text matches approved copy |
| TC-G2-008 | BAML start form required fields | P1 | Neg | P1 | Guess | BAML landing | 1. Submit the start form empty | 1. Required messages for first name, last name, business email and phone for secure sign-in |
| TC-G2-009 | BAML start with valid data triggers OTP | P1 | Func | P1 | Doc | BAML landing | 1. Enter valid data<br>2. Continue | 2. OTP step is displayed and a code is sent |
| TC-G2-010 | How did you hear about us options | P3 | Func | P3 | Doc | Relevant screen reached | 1. Open the referral source list | 1. Options include Bank or branch associate, Flyer, BankOfAmerica.com or MerrillEdge.com, and Other; Merrill Edge FSA name is requested for associate or Other |

## B. BAML plan design and sponsor steps

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-G2-020 | BAML Individual(k) happy path to documents | P1 | Reg | P1 | Doc | Fresh BAML Individual(k) onboarding; OTP method available | 1. Complete landing, OTP and all sponsor screens<br>2. Reach document review | 2. All screens advance and documents are listed |
| TC-G2-021 | BAML Group plan design choices | P1 | Func | P2 | Doc | BAML Group onboarding after OTP | 1. Choose eligibility, match formula, safe harbor, automatic enrollment and profit-sharing allocation in turn | 1. Dependent fields appear and validate for each choice |
| TC-G2-022 | Group employee upload validation | P2 | Neg | P3 | Doc | Group onboarding on the employee step | 1. Upload a valid file<br>2. Upload a file with an invalid hire date | 1. Employees load<br>2. Error identifies the offending rows |
| TC-G2-023 | BAML transfer from prior recordkeeper | P2 | Func | P3 | Doc | Transfer onboarding | 1. Mark that a prior plan exists<br>2. Provide prior recordkeeper information and documents | 2. Required prior-plan fields validate and the workflow flags pre-onboarding complete when satisfied |
| TC-G2-024 | BAML directed trustee defaults | P2 | Int | P3 | Doc | Completed BAML onboarding | 1. Read the saved plan trustee settings | 1. Directed trustee with Ascensus Trust Company is saved for BAML (see TC-INT-019) |
| TC-G2-025 | BAML duplicate EIN hard stop | P1 | Func | P2 | Doc | EIN already used | 1. Enter an existing EIN | 1. Hard stop or follow-up behaviour as defined |
| TC-G2-026 | Merrill FSA referral data reaches Salesforce | P3 | Int | Spike | Doc | Completed BAML onboarding with referral info | 1. Check the CRM record | 1. Referral source and FSA name are stored (see TC-INT-031) |

## C. ShareBuilder (simulator)

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-G2-040 | Simulator form loads with all inputs | P1 | Smoke | P1 | Seen | Simulator URL | 1. Open the simulator | 1. Form shows contact, business, address, EIN, plan type, transfer, safe harbor, bank, model portfolio, profit sharing, discounts, Submit Purchase and a read-only redirect URL |
| TC-G2-041 | Submit an Individual(k) purchase | P1 | Reg | P1 | Doc | Fresh unique EIN and email | 1. Fill the form for an Individual(k) purchase<br>2. Submit Purchase | 2. An onboarding is created and the redirect leads to the ShareBuilder landing page |
| TC-G2-042 | Submit a Group purchase | P1 | Reg | P1 | Doc | Fresh unique EIN and email | 1. Fill the form for a Group purchase<br>2. Submit Purchase | 2. An onboarding is created for the Group offering |
| TC-G2-043 | Simulator field validation | P2 | Neg | P2 | Guess | Simulator form | 1. Submit with invalid EIN, email and routing number | 1. Each invalid field is rejected or the API returns a clear error |
| TC-G2-044 | Transfer and startup variants | P2 | Func | P2 | Doc | Simulator form | 1. Submit with transfer yes<br>2. Submit with transfer no | 1. Transfer-specific steps appear later<br>2. Startup flow proceeds without transfer questions |
| TC-G2-045 | Default model portfolio options | P2 | Func | P2 | Doc | Simulator form | 1. Open the model portfolio list | 1. Options are Conservative, Balanced, Moderate and Growth and map to the matching Ascensus Essentials model IDs |
| TC-G2-046 | Profit-sharing formula options | P2 | Func | P2 | Doc | Simulator form for Group | 1. Open the profit-sharing list | 1. Options are Social Security Integrated, Salary Proportionate, Age Weighted and New Comparability |
| TC-G2-047 | Partner discounts carried to the plan | P2 | Int | P3 | Doc | Simulator with admin and setup fee discounts | 1. Submit with discounts<br>2. Check the sponsor fee display and saved data | 2. Discount amounts and percentages appear as entered |
| TC-G2-048 | ShareBuilder welcome email is sent once | P2 | Int | P3 | Doc | Mailbox available | 1. Submit a purchase<br>2. Open the landing page<br>3. Check the mailbox | 3. One welcome email is received and the sent flag is persisted |
| TC-G2-049 | ShareBuilder hard-stop email goes to the right recipient | P3 | Int | P3 | Doc | Duplicate EIN purchase | 1. Submit a purchase with a duplicate EIN<br>2. Check mailboxes | 2. Hard-stop notice goes to the configured recipient |
| TC-G2-050 | ShareBuilder sponsor OTP and plan design | P1 | Reg | P2 | Doc | Created via simulator | 1. Open the landing page<br>2. Complete OTP and the sponsor screens | 2. Screens advance and documents are produced |
| TC-G2-051 | Simulator prevents accidental real-partner traffic | P3 | Sec | P2 | Guess | Environment configuration | 1. Inspect the redirect URL host | 1. Redirect host is a QA host; framework refuses non-QA hosts |
