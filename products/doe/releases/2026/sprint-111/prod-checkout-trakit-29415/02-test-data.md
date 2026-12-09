# 02 - Test data (copy and paste)

Click a value in the HTML page to copy it. In markdown, copy what is inside the backticks.

**The standard behind these values is `Docs/PROD-TEST-DATA-STANDARD.md`** (in the DOE repo). In short: business names start `QA SWP 1120 <Partner> <Plan type>`, SSNs start `999`, EINs end `9991120`, addresses are `<n> Fake Drive`, dates are `01/01/xxxx` unless the form needs a specific one, and every email and phone is yours.

All values are made up. Names, streets, EINs, birth dates, and SSNs are synthetic (SSN area `900` is not issued). **None of it has been tried in PRO.** None of it was used in QA before. No password, code, or token belongs in this file or in your screenshots.

## 1. You, everywhere

Every mail this test creates goes to your Ascensus mailbox, because the advisor email, the sponsor email, and the business email are all yours.

| Field | Value |
| --- | --- |
| First name | `Swapnil` |
| Last name | `Patil` |
| Full name | `Swapnil Patil` |
| Email (advisor, sponsor, business, personal) | `swapnil.patil@ascensus.com` |
| Phone (form mask) | `(714) 307-4266` |
| Phone (digits only, if the mask needs it) | `7143074266` |
| Advisor CRD (your standing test CRD, **not yet tried in PRO**) | `009211` |
| Dealer CRD (Pershing only, same value) | `009211` |

Type `009211` with the leading zeros. If the box drops them or rejects it, try `9211`, and write what happened in the results log.

Open your Outlook inbox in its own browser window before you start. The mails are `[EXTERNAL]`-tagged.

## 2. Plan data

Use one section per plan. Do not mix values between plans. **Use each EIN once.** Spare EINs are in section 4.

### P1 - Group 1, Ameriprise, Transfer (story 867081 B and story 875477)

| Field | Value |
| --- | --- |
| Landing URL | PRO Ameriprise Balance Forward link, copied from the DOE Product Links page (PRO row). Check the title says Ameriprise |
| **Advisor** firm | Locked: `Ameriprise Financial Svcs, LLC` (do not edit) |
| Advisor address | `1 Test Drive`, `Harrisburg`, `Pennsylvania` (PA), `17110` |
| Sponsor first, last | `Swapnil`, `Patil` |
| **Business name** | `QA SWP 1120 Ameriprise Transfer` |
| Business street | `1 Fake Drive` |
| City, state, zip | `Raleigh`, `North Carolina` (NC), `27601` |
| Business email | `swapnil.patil@ascensus.com` |
| Business phone | `(714) 307-4266` |
| Already has an Individual(k) plan, transferring? | **Yes** |
| Plan effective date | `01/01/2026` (anything but today. Must be `MM/DD/YYYY`) |
| Plan sequence number | `001` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| EIN | `27-9991120` |
| NAICS | `541511` |
| Business type | `LLC` |
| Prior non-IRA plan | See run sheet step S6 |
| Prior-year taxes filed | Yes |
| Other participants | No |
| Age and service | Leave as preselected (21 years, 12 months) |
| Owner SSN | `999-01-1120` |
| Owner birth date | `01/01/1980` |
| Owner address | Check "It is the same as my business address" |
| Account numbers | Leave blank |
| Successor administrator | Skip |

Expected in the Welcome mail: `QA SWP 1120 Ameriprise Transfer IK Plan: <6-digit client number>`, `Dear Swapnil Patil,`, partner **Ameriprise**.

### P2 - Group 2.2, Sales Portal, Ascensus Balance Forward, Startup (story 867081 A)

| Field | Value |
| --- | --- |
| Entry | PRO Sales Portal link (PRO row on the DOE Product Links page). Employee sign-in may be asked |
| Sales Portal: plan type | Individual(k) Plan |
| Sales Portal: partner | Ascensus |
| Sales Portal: valuation | Balance Forward (not Daily) |
| Sales Portal: installation | Startup |
| Sales Portal: sponsor first, last | `Swapnil`, `Patil` |
| Sales Portal: sponsor email | `swapnil.patil@ascensus.com` |
| Sales Portal: referral source | The Google / web search option (the choice used in QA) |
| **Business name** | `QA SWP 1120 Ascensus G22 Startup` |
| Business street | `2 Fake Drive` |
| City, state, zip | `Portland`, `Oregon` (OR), `97201` |
| Business email | `swapnil.patil@ascensus.com` |
| Business phone | `(714) 307-4266` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| EIN | `36-9991120` |
| NAICS | `541810` |
| Business type | `LLC` |
| Prior non-IRA plan | No |
| Prior-year taxes filed | Yes |
| Other participants | No |
| Owner SSN | `999-02-1120` |
| Owner birth date | `01/01/1980` |
| Owner address | Same as business address |
| Account numbers | Leave blank unless the screen will not continue (QA Ascensus Group 1 needed one. If needed: `99911202`) |
| Successor administrator | Skip |

Expected in the Welcome mail: `<client number> QA SWP 1120 Ascensus G22 Startup` on one line, then `Swapnil Patil,`. Template A. "your investment provider".

### P3 (optional) - Group 1, J.P. Morgan, Transfer (story 875477)

| Field | Value |
| --- | --- |
| Landing | PRO J.P. Morgan Balance Forward link. Title says J.P. Morgan |
| Advisor firm | Typed, not locked: `QA SWP 1120 JPM Advisors` at `1 Test Drive`, `Harrisburg`, PA, `17110`. CRD `009211` |
| Sponsor first, last | `Swapnil`, `Patil` |
| **Business name** | `QA SWP 1120 JPM Transfer` |
| Business street | `3 Fake Drive` |
| City, state, zip | `Charlotte`, `North Carolina` (NC), `28202` |
| Transfer | Yes, `01/01/2026`, `001` |
| Establishment date | `01/01/2018` |
| EIN | `45-9991120` |
| NAICS | `512110` |
| Business type | `LLC` |
| Owner SSN | `999-03-1120` |
| Owner birth date | `01/01/1980` |
| Account numbers | Blank |

Everything else as P1.

### P4 (optional) - Group 1, Pershing, Transfer (story 875477)

| Field | Value |
| --- | --- |
| Landing | PRO Pershing Balance Forward link. Title says Pershing |
| Advisor firm | Typed: `QA SWP 1120 Pershing Advisors` at `1 Test Drive`, `Harrisburg`, PA, `17110`. Advisor CRD `009211`. **Dealer CRD** `009211` (required) |
| Sponsor first, last | `Swapnil`, `Patil` |
| **Business name** | `QA SWP 1120 Pershing Transfer` |
| Business street | `4 Fake Drive` |
| City, state, zip | `Madison`, `Wisconsin` (WI), `53703` |
| Transfer | Yes, `01/01/2026`, `001` |
| Establishment date | `01/01/2018` |
| EIN | `58-9991120` |
| NAICS | `424410` |
| Business type | `LLC` |
| Owner SSN | `999-04-1120` |
| Owner birth date | `01/01/1980` |
| Account numbers | Traditional `99911204` (required to continue on Pershing in QA). Roth blank |

Everything else as P1.

## 3. Rules the form enforces (seen in QA)

- Street: **no P.O. Box**. These are street addresses.
- Phone: `(XXX) XXX-XXXX`. EIN: `XX-XXXXXXX`. Dates typed `MM/DD/YYYY`. Tax year end is a list of month ends.
- State is a searchable list. Type the name, then click it.
- Plan effective date on a Transfer **cannot be today**. QA error text: "Plan effective date cannot be today."
- Plan sequence is 3 digits.
- CRD is optional on the landing page and **required** on Review business information.
- Email code boxes accept six digits typed into the first box.

## 4. Spare values (use only if a value is rejected)

| Use | Value |
| --- | --- |
| Spare EIN 1 | `38-9991120` |
| Spare EIN 2 | `62-9991120` |
| Spare EIN 3 | `71-9991120` |
| Spare NAICS | `541330`, `236118` |
| Spare SSN | `999-05-1120`, `999-06-1120` |
| Spare birth date | `01/01/1981`, `01/01/1979` |
| Spare business names | `QA SWP 1120 Spare One`, `QA SWP 1120 Spare Two` |
| Spare address | `5 Fake Drive`, `Boise`, `Idaho` (ID), `83702` |
| Spare transfer effective date (if `01/01/2026` is rejected) | `11/13/2026` |

If PRO rejects a value, do not try more than twice. Write the error text in the results log and ask Erik.

## 5. Record these as you go (ids only)

| Item | P1 | P2 |
| --- | --- | --- |
| Client number / plan id (6 digits, in the Confirmation and Welcome mails) | | |
| Start time | | |
| Finish time (DocuSign done) | | |
| Welcome mail time | | |

Ids are fine to share. Do not paste a DocuSign link, a sign-in code, or a mail link that contains a token.
