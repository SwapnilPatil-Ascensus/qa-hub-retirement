# 01 — Landing pages and start form (Group 1)

> Area code `LND`. Applies to the 8 Group 1 offerings; run each case once **per offering** using the reference table (do not copy the case per partner). Source: Ravens exploration 2026-11-05 `[Seen]` — see [`team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md`](../../team-ravens/02-doe-product/02-qa-links-and-partner-matrix.md). Fee values and headings may change; **the approved copy owner (Product/Ravens) is the oracle**, this table is the baseline.

## Reference table — expected landing content per offering

| Offering key | `style=` | Heading / plan name | Setup | 1st participant | Each extra | Participant fee | Identifier fields on start form |
|--------------|----------|---------------------|------:|----------------:|-----------:|-----------------|---------------------------------|
| `AmundiDailyIk` | amundi → victory | Get started with Victory - Individual(k) | $125 | $150 | $150 | 0% asset based | Advisor CRD (optional) or first/last/email |
| `AmeripriseBalFwdIk` | ascensus | Get started with an Ameriprise - Individual(k) | $125 | $375 | $150 | none shown | same |
| `PershingBalFwdIk` | bny-pershing | Get started with Pershing (BNY Pershing logo) | $125 | $375 | $150 | none shown | same |
| `JPMorganBalFwdIk` | jpm | Get started with JP Morgan | $125 | $345 | $150 | none shown | same |
| `AscensusBalFwdIk` | ascensus | Balance Forward Individual(k) | $125 | $425 | $150 | none shown | same |
| `AscensusDailyLCIk` | ascensus | Daily Level Comp 50 Individual(k) (+ Common Remitter Agreement note) | $125 | $425 | $150 | 0.07% | same |
| `AscensusDailyFBIk` | ascensus | Direct Fee Based Individual(k) | $125 | $425 | $150 | 0.07% | same |
| `StateFarmDailyIk` | statefarm | Get started with State Farm | $125 | $235 | $150 | none shown | **Agent** first/last/email — no CRD field |

All pages: three FAQ accordions (what information is needed, how long it takes, how I am notified), employer-fee block, "Let's get started" card, footer.

## A. Page load and content

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-LND-001 | Landing page loads for the offering | P1 | Smoke | P1 | Seen | QA environment up; no login needed | 1. Open the offering URL from the QA links page (style and product parameters)<br>2. Wait for the page to finish loading | 1. Page loads without an error screen<br>2. Heading matches the reference table and the partner logo is shown |
| TC-LND-002 | Employer fees match the approved values | P1 | Content | P1 | Seen | Offering from reference table | 1. Open the landing page<br>2. Read the employer fees block | 1. Setup, first participant and each extra participant fees equal the reference table values for the offering |
| TC-LND-003 | Participant fee shown only where expected | P1 | Content | P1 | Seen | Offering from reference table | 1. Open the landing page<br>2. Look for the participant fee block | 2. Victory shows 0% asset based; Ascensus Daily LC and Fee Based show 0.07%; other offerings show no participant fee |
| TC-LND-004 | Branding follows the style parameter | P2 | Content | P1 | Seen | Offering from reference table | 1. Open the landing page<br>2. Compare logo, colours and wording with the partner brand | 2. Logo and colours match the partner; no other partner name appears anywhere on the page |
| TC-LND-005 | Victory style rewrite from amundi | P3 | Func | P2 | Seen | Victory offering | 1. Open the URL with style amundi<br>2. Wait for the page to settle<br>3. Read the final browser address | 3. Victory branding is shown; the application has rewritten the address to internal identifiers without an error |
| TC-LND-006 | FAQ accordions expand and collapse | P3 | Func | P2 | Seen | Any offering | 1. Click each of the three FAQ headings<br>2. Click each heading again | 1. Each answer text is revealed<br>2. Each answer collapses; no layout break |
| TC-LND-007 | FAQ text matches approved copy | P2 | Content | P2 | Seen | Any offering | 1. Expand all FAQs<br>2. Compare text with the approved content file | 2. Text matches approved copy exactly (after whitespace normalisation) |
| TC-LND-008 | Common Remitter Agreement note on Daily Level Comp | P2 | Content | P2 | Seen | Offering AscensusDailyLCIk | 1. Open the landing page<br>2. Read the timing text | 2. Text states five days assuming a Common Remitter Agreement is in place |
| TC-LND-009 | State Farm uses agent wording and no CRD | P1 | Content | P1 | Seen | Offering StateFarmDailyIk | 1. Open the landing page<br>2. Inspect the start form | 2. Fields are Agent first name, last name and email; there is no CRD field |
| TC-LND-010 | CRD field present for non State Farm offerings | P2 | Func | P1 | Seen | Any Group 1 offering except State Farm | 1. Open the landing page<br>2. Inspect the start form | 2. Optional Advisor CRD field is shown with the helper text about pulling in advisor information |
| TC-LND-011 | Unknown product parameter is handled gracefully | P3 | Neg | P3 | Guess | None | 1. Open the app URL with an invalid product value<br>2. Observe the result | 2. A friendly message or default page is shown; no technical stack trace or blank page |
| TC-LND-012 | Missing style parameter falls back to a default | P3 | Neg | P3 | Guess | None | 1. Open the app URL with a valid product and no style<br>2. Observe the result | 2. Default branding is shown; flow still starts |
| TC-LND-013 | Footer copyright year is current | P3 | Content | P2 | Seen | Any offering | 1. Scroll to the footer<br>2. Read the copyright line | 2. Year equals the current year (known observation: 2025 shown in November 2026) |
| TC-LND-014 | Page title and tab text are correct | P3 | Content | P2 | Guess | Any offering | 1. Open the landing page<br>2. Read the browser tab title | 2. Tab title is meaningful and partner appropriate |
| TC-LND-015 | No placeholder or forbidden text on landing page | P2 | Content | P1 | Guess | Any offering | 1. Open the landing page<br>2. Scan page text for placeholders and retired brand names | 2. No text such as Lorem, TODO, undefined, curly-brace tokens, CoPilot, or the wrong partner name |
| TC-LND-016 | Landing page is usable at mobile width | P3 | Func | P3 | Guess | Browser window at about 390 pixels wide | 1. Open the landing page<br>2. Scroll through all content | 2. No horizontal scroll; start form and fees are readable and usable |
| TC-LND-017 | Landing page passes automated accessibility scan | P3 | A11y | P4 | Guess | Any offering | 1. Open the landing page<br>2. Run an accessibility scan | 2. No critical or serious violations; any known issues are listed |
| TC-LND-018 | Debug fields not visible to the user | P3 | Func | P2 | Seen | QA environment | 1. Open the landing page and the next screen<br>2. Inspect visible content | 2. Onboarding ID, planId and preview bar are not visibly rendered to the user (they exist only in the page markup in QA) |

## B. Start form (landing screen)

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-LND-020 | Start manually with name and email | P1 | Smoke | P1 | Seen | Offering from reference table | 1. Enter first name, last name and email<br>2. Click Get started | 2. Firm Information screen opens with the entered advisor values shown |
| TC-LND-021 | Required fields on the start form | P1 | Neg | P1 | Guess | Any offering | 1. Leave all start fields empty<br>2. Click Get started | 2. Navigation is blocked and a required message appears for each empty required field |
| TC-LND-022 | Invalid email format is rejected | P2 | Neg | P1 | Guess | Any offering | 1. Enter valid names and an invalid email such as name-at-domain<br>2. Click Get started | 2. Email format message is shown; flow does not advance |
| TC-LND-023 | Email boundary and special characters | P3 | Neg | P3 | Guess | Any offering | 1. Enter a very long but valid email and a plus-address<br>2. Click Get started | 2. Valid forms are accepted; over-limit input is rejected with a clear message |
| TC-LND-024 | Names accept hyphen, apostrophe and accents | P2 | Func | P2 | Doc | Any offering | 1. Enter a first name with an apostrophe and a last name with a hyphen and accent<br>2. Click Get started | 2. Values accepted and shown unchanged on the next screen |
| TC-LND-025 | CRD lookup populates advisor details | P1 | Func | Spike | Doc | Valid CRD from the QA reference data | 1. Enter a valid CRD<br>2. Move focus out of the field | 2. Advisor name and firm details are populated (observation: sample CRD 6249274 did not populate on 2026-11-05 — confirm valid QA CRDs first) |
| TC-LND-026 | Invalid CRD handled | P2 | Neg | P2 | Guess | Offering with CRD field | 1. Enter letters or a CRD that does not exist<br>2. Move focus out of the field | 2. A clear message appears; the user can continue manually |
| TC-LND-027 | Start with CRD then continue | P1 | Func | Spike | Doc | Valid CRD | 1. Enter a valid CRD and leave the field<br>2. Click Get started | 2. Firm Information opens pre-filled with the looked-up advisor data |
| TC-LND-028 | Start form retains values after Back from Firm Information | P3 | Func | P3 | Guess | Reached Firm Information | 1. Click Back<br>2. Check the start form | 2. Previously entered values are retained |

## C. Sales flow preview (Group 1)

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-LND-030 | Sales flow landing loads | P2 | Smoke | P2 | Seen | Sales flow URL with preview parameter | 1. Open the sales flow URL<br>2. Read the heading | 2. Heading reads Let us help you find the right Individual(k) plan and FAQs are shown |
| TC-LND-031 | Sales flow fee values before product selection | P3 | Content | P3 | Seen | Sales flow URL | 1. Look at the fee block | 1. Fee amounts are either hidden or clearly explained (known observation: dollar sign with no number is shown — confirm expected design with Ravens) |
| TC-LND-032 | Sales flow FAQ content | P3 | Content | P3 | Doc | Sales flow URL | 1. Expand the three FAQs | 1. Is an Individual(k) right for my client, Are nonprofits eligible and Why choose an Individual(k) are present with approved text |
