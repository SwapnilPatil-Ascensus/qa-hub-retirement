# 879035 — Full PRO test data through DocuSign (release **1209**)

**Goal:** Fill **every** field on every page through **DocuSign Finish** (`signing_complete`) so LogRocket PRO records a full masked walk.  
**HTML chips:** `879035-LogRocket-ROLL-TO-PRO-QA-Report.html` → **ROLL TO PRO** → **PRO test data**.  
**Standard:** `products/doe/Docs/PROD-TEST-DATA-STANDARD.md`

Click backticks (or HTML chips) to copy. Use these exact business names for Ops cleanup later.  
**Never** file OTP, passwords, or portal `token=`.

**DocuSign:** click every **Sign Here** → **Finish** → Ready to Finish? → **Finish**. After return, feedback **Cancel** is OK if you do not want free-text in LogRocket.

**Bank (fees / ACH):** Ascensus documented test fixture — Bank of America routing `011000138` + account `333555222` · **Checking**. Prefer this over inventing ABA. If PRO rejects, ask release lead and note it.

---

## Shared person (every case)

| Field | Value |
| --- | --- |
| First name | `Swapnil` |
| Last name | `Patil` |
| Full name | `Swapnil Patil` |
| Email (advisor / sponsor / business / personal) | `swapnil.patil@ascensus.com` |
| Phone (form) | `(714) 307-4266` |
| Phone (digits) | `7143074266` |
| Advisor CRD | `009211` |
| Dealer CRD (when required) | `009211` |
| Advisor firm street | `1 Test Drive` |
| Advisor firm city / state / ZIP | `Harrisburg` / `Pennsylvania` / `17110` |
| Owner DOB | `01/01/1980` |
| Spouse first / last | `Jane` / `Patil` |
| Spouse full | `Jane Patil` |
| Spouse DOB | `01/01/1982` |
| Spouse SSN | `999-06-1209` |
| NAICS | `541511` |
| Business type | `LLC` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| Prior-year taxes filed | `Yes` |
| Prior non-IRA retirement plan | `No` |
| Other participants on the plan | `No` |
| Eligibility age / service | Leave default (`21` years / `12` months) |
| Owner address | Same as business (check the box) |
| Bank name label | `Bank of America` |
| ABA / routing | `011000138` |
| Bank account | `333555222` |
| Account type | `Checking` |
| Same bank for contributions (BAML) | `Yes` |
| RK fee payment (if asked) | `Invoice me` |

---

## Index + cleanup

| Slot | Case | Business name | EIN | Owner SSN | Traditional acct | PRO plan # |
| --- | --- | --- | --- | --- | --- | --- |
| P1 | PRO-G1-01 | `QA SWP 1209 Ascensus BF Transfer` | `27-9991209` | `999-01-1209` | `88001201` | |
| P2 | PRO-G2-S | `QA SWP 1209 BAML IK Startup` | `12-9991209` | `999-02-1209` | n/a (ACH bank) | **313477** |
| P3 | PRO-G2-T | `QA SWP 1209 BAML IK Transfer` | `36-9991209` | `999-03-1209` | n/a (ACH bank) | |
| P4 | PRO-G22-S | `QA SWP 1209 Ascensus G22 Startup` | `45-9991209` | `999-04-1209` | `88001204` | |
| P5 | PRO-G22-T | `QA SWP 1209 Ascensus G22 Transfer` | `58-9991209` | `999-05-1209` | `88001205` | |

Search later: `QA SWP%` · `%9991209` · `999%` · email above.

**Spares:** EIN `71-9991209` · `82-9991209` · `91-9991209` · SSN `999-07-1209` · `999-08-1209` · `9 Fake Drive` · `Denver` · `Colorado` · `80202`

---

# P1 — PRO-G1-01 · Group 1 Ascensus BF · Transfer → DocuSign

**PRO entry:** https://retsupport.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk  
Confirm title/logo = Ascensus. Welcome expect = **Template B**.

### Selects / options (in order)

| Screen | What to choose / do |
| --- | --- |
| Landing | **Get started** (CRD optional — enter it) |
| Firm | Type firm (Ascensus is typed, not locked) |
| Client business | Fill all; Transfer **Yes** |
| Transfer details | Effective `01/01/2026` · sequence `001` |
| Advisor Finish | **Finish** → You're all set |
| Setup mail | Open sponsor link from your inbox |
| Sponsor ready | **I'm ready to get started** |
| Before you start | Continue / acknowledge |
| Review business | Confirm prefill; Continue |
| More business | EIN, NAICS, dates, type |
| EIN duplicate | If asked “Is this the right EIN?” → **Go Back**, use a spare EIN |
| Prior non-IRA | **No** |
| Prior-year taxes | **Yes** |
| Anyone else on plan | **No** |
| Eligibility | Leave 21 / 12 |
| Owner | SSN, DOB, same-as-business address; Traditional acct required |
| Successor | **Skip** (or Jane Patil - Spouse if you want LR coverage) |
| Employer acknowledgment | Check certify → Continue |
| DocuSign | All Sign Here → Finish → Finish |
| Feedback | **Cancel** (optional) |

### Click-copy values

| Field | Value |
| --- | --- |
| Advisor CRD | `009211` |
| Advisor firm | `QA SWP 1209 Ascensus Advisors` |
| Advisor street | `1 Test Drive` |
| Advisor city | `Harrisburg` |
| Advisor state | `Pennsylvania` |
| Advisor ZIP | `17110` |
| Advisor first / last | `Swapnil` / `Patil` |
| Advisor email / phone | `swapnil.patil@ascensus.com` / `(714) 307-4266` |
| Dealer CRD | `009211` |
| Sponsor first / last | `Swapnil` / `Patil` |
| Business name | `QA SWP 1209 Ascensus BF Transfer` |
| Business street | `1 Fake Drive` |
| City | `Raleigh` |
| State | `North Carolina` |
| ZIP | `27601` |
| Business email / phone | `swapnil.patil@ascensus.com` / `(714) 307-4266` |
| Transferring existing IK? | `Yes` |
| Plan effective date | `01/01/2026` |
| Plan sequence | `001` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| EIN | `27-9991209` |
| NAICS | `541511` |
| Business type | `LLC` |
| Prior non-IRA | `No` |
| Prior-year taxes | `Yes` |
| Other participants | `No` |
| Owner SSN | `999-01-1209` |
| Owner DOB | `01/01/1980` |
| Owner address | Same as business |
| Traditional account # | `88001201` |
| Roth account # | leave blank |
| Successor | Skip |
| PRO plan / client # (after Welcome) | |

---

# P2 — PRO-G2-S · Group 2 BAML IK · Startup → DocuSign

**PRO plan #:** `313477` · email subject / name: `313477 QA SWP 1209 BAML IK Startup Ik Plan`  
**onboardingId:** `073b1b58-98a1-481a-9195-b6657edc589b` · **submission:** `6b198ba009c764ac7394f03d`  
**LR PRO:** [baml User · 25:28](https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bbe-2589-7adf-ac98-a616d7164562/0) · Replay **Pass** (2026-12-09)

**PRO entry:** https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik  
OTP: you handle (email + phone). Agent never types codes.

### Selects / options (in order)

| Screen | What to choose / do |
| --- | --- |
| Landing | **Get started** |
| IK Disclosure | Open PDF → acknowledge checkbox → Continue |
| Email OTP | Enter code yourself |
| Phone | Text me → enter OTP yourself |
| Referral source | Google / web search (or first sensible option) |
| Before you start | Check owner / authorized-signer → Continue |
| Business Information | Fill all fields below |
| Transfer existing qualified plan? | **No** (Startup) |
| Prior non-IRA plan? | **No** |
| Taxes filed prior year? | **Yes** |
| Fund lineup | Accept Merrill read-only set → Continue |
| Additional participant? | **No** (spouse later only if shown; use Jane if you want extra masking) |
| Eligibility | Leave 21 / 12 |
| Plan contact | Self / Swapnil |
| Funding intro | Continue; monthly contribution as form allows (leave default or minimal) |
| Banking — fees | Routing + account + **Checking** → Save |
| Banking — contributions | **Same bank as fees = Yes** → Save |
| Review | Expand sections if you want; Continue |
| Almost Done | **Let's do it** |
| Employer Acknowledgement | Check authorize → Continue |
| Doc prep loader | Wait (do not refresh) |
| DocuSign | All Sign Here → Finish |
| Feedback | Cancel OK |

### Click-copy values

| Field | Value |
| --- | --- |
| First / last (landing) | `Swapnil` / `Patil` |
| Business email | `swapnil.patil@ascensus.com` |
| Phone for secure login | `7143074266` |
| Legal / display business name | `QA SWP 1209 BAML IK Startup` |
| Street | `2 Fake Drive` |
| City | `Boston` |
| State | `Massachusetts` |
| ZIP | `02110` |
| Business phone | `(714) 307-4266` |
| EIN | `12-9991209` |
| NAICS | `541511` |
| Business type | `LLC` |
| Establishment | `01/01/2018` |
| Tax year end | `12/31` |
| Transfer? | `No` |
| Prior non-IRA | `No` |
| Taxes filed | `Yes` |
| Owner SSN (if collected) | `999-02-1209` |
| Owner DOB | `01/01/1980` |
| Fee ABA / routing | `011000138` |
| Fee account | `333555222` |
| Fee account type | `Checking` |
| Same bank for contributions | `Yes` |
| PRO plan / client # | `313477` |

---

# P3 — PRO-G2-T · Group 2 BAML IK · Transfer → DocuSign

**PRO entry:** same BAML IK link — **fresh** initialize (new onboarding).

### Selects / options

Same as P2 **except:**

| Screen | Choose |
| --- | --- |
| Transfer existing qualified plan? | **Yes** |
| Transfer details (if shown) | Effective `01/01/2026` · sequence `001` (or form defaults) |

### Click-copy values (deltas vs P2)

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1209 BAML IK Transfer` |
| Street | `3 Fake Drive` |
| City / state / ZIP | `Boston` / `Massachusetts` / `02110` |
| EIN | `36-9991209` |
| Owner SSN | `999-03-1209` |
| Transfer? | `Yes` |
| Plan effective date | `01/01/2026` |
| Plan sequence | `001` |
| Fee ABA / account / type | `011000138` / `333555222` / `Checking` |
| Same bank for contributions | `Yes` |
| All other shared fields | Same as Shared + P2 |
| PRO plan / client # | |

---

# P4 — PRO-G22-S · Group 2.2 Sales Portal · Ascensus IK BF Startup → DocuSign

**PRO Sales Portal:** https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74  
Unqork SSO — you sign in. Welcome expect = **Template A**.

### Sales Portal selects

| Field | Choose / paste |
| --- | --- |
| Plan type | `Individual(k)` / Individual(k) Plan |
| Partner | `Ascensus` |
| Valuation | `Balance Forward` |
| Channel (if shown) | Direct / as required for BF |
| Installation | `Startup` |
| Sponsor first / last | `Swapnil` / `Patil` |
| Sponsor email | `swapnil.patil@ascensus.com` |
| Referral (if asked) | Google / web search |
| Action | **Generate welcome email** |

Then open the **Set up your Individual(k) plan** mail → sponsor link → OTP yourself.

### Sponsor screens (options)

| Screen | Choose |
| --- | --- |
| I'm ready / Before you start | Continue |
| Business info | Fill chips below |
| Transfer? | **No** |
| Prior non-IRA | **No** |
| Taxes filed | **Yes** |
| Other participants | **No** (or add spouse Jane for LR coverage) |
| Eligibility | Leave defaults |
| Owner PII | SSN / DOB / same address; Traditional acct if required |
| Successor | Jane Patil - Spouse **or** Skip |
| Employer ack | Check → Continue |
| DocuSign | All Sign Here → Finish |
| Feedback | Cancel OK |

### Click-copy values

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1209 Ascensus G22 Startup` |
| Street | `4 Fake Drive` |
| City | `Portland` |
| State | `Oregon` |
| ZIP | `97201` |
| Business email / phone | `swapnil.patil@ascensus.com` / `(714) 307-4266` |
| EIN | `45-9991209` |
| NAICS | `541511` |
| Business type | `LLC` |
| Establishment | `01/01/2018` |
| Tax year end | `12/31` |
| Transfer | `No` |
| Owner SSN | `999-04-1209` |
| Owner DOB | `01/01/1980` |
| Traditional account # | `88001204` |
| Roth | blank |
| Spouse (optional LR) | `Jane` / `Patil` · SSN `999-06-1209` · DOB `01/01/1982` |
| Successor (optional) | `Jane Patil` - Spouse |
| PRO plan / client # | |

---

# P5 — PRO-G22-T · Group 2.2 Sales Portal · Ascensus IK BF Transfer → DocuSign

### Sales Portal selects

Same as P4 except:

| Field | Choose |
| --- | --- |
| Installation | `Transfer` |
| Business name | `QA SWP 1209 Ascensus G22 Transfer` |

### Sponsor options

| Screen | Choose |
| --- | --- |
| Transferring existing IK? | **Yes** |
| Effective date | `01/01/2026` |
| Sequence | `001` |
| Rest | Same path as P4 through DocuSign |

### Click-copy values (deltas)

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1209 Ascensus G22 Transfer` |
| Street | `5 Fake Drive` |
| City / state / ZIP | `Portland` / `Oregon` / `97201` |
| EIN | `58-9991209` |
| Owner SSN | `999-05-1209` |
| Transfer | `Yes` |
| Effective / sequence | `01/01/2026` / `001` |
| Traditional account # | `88001205` |
| Bank if Funding shown | `011000138` / `333555222` / `Checking` |
| PRO plan / client # | |

---

## DocuSign + after (all cases)

| Step | Do this |
| --- | --- |
| Preparing documents | Wait; do not refresh |
| DocuSign | Every **Required - Sign Here** → **Finish** → confirm Finish |
| Return URL | Should include `event=signing_complete` |
| You're all set / feedback | **Cancel** feedback unless you want a free-text observation |
| Welcome mail | Note client / plan # into the blank above for Ops cleanup |
| LogRocket | Tell agent which case is done + approximate time |

---

## Paste block (Teams)

```
879035 LogRocket PRO — full walk through DocuSign — release 1209
Shared: Swapnil Patil · swapnil.patil@ascensus.com · (714) 307-4266 · CRD 009211
Bank fixture: ABA 011000138 · Acct 333555222 · Checking

P1 G1 Ascensus BF Transfer | QA SWP 1209 Ascensus BF Transfer | 1 Fake Drive Raleigh NC 27601 | EIN 27-9991209 | SSN 999-01-1209 | Trad 88001201
P2 G2 BAML IK Startup      | QA SWP 1209 BAML IK Startup   | 2 Fake Drive Boston MA 02110  | EIN 12-9991209 | SSN 999-02-1209 | ACH above
P3 G2 BAML IK Transfer     | QA SWP 1209 BAML IK Transfer  | 3 Fake Drive Boston MA 02110  | EIN 36-9991209 | SSN 999-03-1209 | ACH above
P4 G22 Startup             | QA SWP 1209 Ascensus G22 Startup | 4 Fake Drive Portland OR 97201 | EIN 45-9991209 | SSN 999-04-1209 | Trad 88001204
P5 G22 Transfer            | QA SWP 1209 Ascensus G22 Transfer | 5 Fake Drive Portland OR 97201 | EIN 58-9991209 | SSN 999-05-1209 | Trad 88001205

Through DocuSign Finish. Write plan/client # per row for Ops cleanup.
```
