# OneNote test-data pack — Swapnil Patil (DOE / IST)

**How to use in OneNote:** create one page (or tab) per section below. Copy each table as-is. All values are **synthetic / QA** unless the section says **PRO**. Never paste passwords, OTPs, or portal `token=` links here.

**Quick rules**

| Env | SSN | EIN | Notes |
| --- | --- | --- | --- |
| **QA** | Area `900-xx-xxxx` | Unique every plan | Do not reuse a used EIN |
| **PRO checkout** | `999-<PP>-<MMDD>` | `<prefix>-999<MMDD>` | Swapnil runs PRO manually |
| Naming | `QA SWP <MMDD> <case>` | — | Easy to find later |

---

## TAB 1 — Person & phone (always)

| Field | Value |
| --- | --- |
| First name | Swapnil |
| Last name | Patil |
| Full name | Swapnil Patil |
| Email (all roles when allowed) | swapnil.patil@ascensus.com |
| Phone (form) | (714) 307-4266 |
| Phone (digits) | 7143074266 |
| Advisor CRD phone after lookup (often locks) | (443) 564-4600 |
| Role habit | Advisor + sponsor same person unless case needs two |

---

## TAB 2 — Bank routing & account numbers

### Routing numbers (from your OneNote / QA profile)

| Bank / label | Routing # |
| --- | --- |
| Bank of America | 011000138 |
| Regions Bank | 062005690 |
| Metro Credit Union | 211381990 |
| Capitol Federal Savings Bank | 301171285 |
| Ballston Spa's Bank | 021582934 |
| Hicksville's Bank | 021308671 |
| Santa Monica's Bank | 021206676 |
| Shreveport's Bank | 021307054 |

### Account numbers (synthetic — pick a fresh row per plan)

| Id | Account # | Type / note |
| --- | --- | --- |
| ACCT-01 | 333555222 | Preferred ShareBuilder / Funding default with BoA `011000138` · Checking |
| ACCT-02 | 999900001230 | From your OneNote |
| ACCT-03 | 9911000001 | From your OneNote |
| ACCT-04 | 88001122 | Traditional (Pershing-style QA) |
| ACCT-05 | 88002233 | Traditional (Ascensus BF QA) |
| ACCT-06 | 88003344 | Traditional (Ascensus retry QA) |
| ACCT-07 | 88001203 | Dealer / RIA payment account pattern |
| ACCT-08 | 88001342 | Fresh-style dealer acct |
| ACCT-09 | 88001360 | Fresh-style dealer acct |
| ACCT-10 | 88001401 | **Unused spare** |
| ACCT-11 | 88001402 | **Unused spare** |
| ACCT-12 | 88001403 | **Unused spare** |
| ACCT-13 | 88001404 | **Unused spare** |
| ACCT-14 | 88001405 | **Unused spare** |
| ACCT-15 | 999121401 | PRO-style pattern `999<MMDD><P>` example (replace MMDD) |

### Ready pairs (copy one row)

| Pair | Routing | Account | Account type |
| --- | --- | --- | --- |
| Funding default | 011000138 | 333555222 | Checking |
| Alt 1 | 062005690 | 88001401 | Checking |
| Alt 2 | 211381990 | 88001402 | Checking |
| Alt 3 | 301171285 | 88001403 | Savings |
| Alt 4 | 021582934 | 9911000001 | Checking |

---

## TAB 3 — Test SSNs

### QA SSNs (area 900 — not real issued numbers)

| Id | SSN | Status |
| --- | --- | --- |
| SSN-QA-01 | 900-12-3456 | Used (Ameriprise-style) — prefer not reuse |
| SSN-QA-02 | 900-22-3344 | Used (JPM) |
| SSN-QA-03 | 900-33-4455 | Used (Pershing) |
| SSN-QA-04 | 900-44-5566 | Used (Ascensus BF) |
| SSN-QA-05 | 900-55-6677 | Used (Ascensus retry) |
| SSN-QA-06 | 900-70-1001 | **Fresh** |
| SSN-QA-07 | 900-70-1002 | **Fresh** |
| SSN-QA-08 | 900-70-1003 | **Fresh** |
| SSN-QA-09 | 900-70-1004 | **Fresh** |
| SSN-QA-10 | 900-70-1005 | **Fresh** |
| SSN-QA-11 | 900-71-2001 | **Fresh** |
| SSN-QA-12 | 900-71-2002 | **Fresh** |
| SSN-QA-13 | 900-71-2003 | **Fresh** |
| SSN-QA-14 | 900-72-3001 | **Fresh owner** |
| SSN-QA-15 | 900-72-3002 | **Fresh spouse / 2nd person** |
| SSN-QA-16 | 900-73-4001 | **Fresh employee 1** |
| SSN-QA-17 | 900-73-4002 | **Fresh employee 2** |
| SSN-QA-18 | 900-73-4003 | **Fresh employee 3** |

### PRO checkout SSNs (pattern only — replace MMDD)

| Plan slot | Pattern | Example for release `1214` |
| --- | --- | --- |
| P1 | 999-01-MMDD | 999-01-1214 |
| P2 | 999-02-MMDD | 999-02-1214 |
| P3 | 999-03-MMDD | 999-03-1214 |
| P4 | 999-04-MMDD | 999-04-1214 |
| P5 | 999-05-MMDD | 999-05-1214 |
| Spare | 999-09-MMDD | 999-09-1214 |

---

## TAB 4 — Test EINs

**Rule:** every new QA plan needs a new EIN. If the form says “Is this the right EIN?”, pick the next spare.

### Fresh QA EIN pool (do not reuse after a run — strike through in OneNote)

| Id | EIN | Suggested use |
| --- | --- | --- |
| EIN-F01 | 72-8891401 | Next G1 Startup |
| EIN-F02 | 72-8891402 | Next G1 Transfer |
| EIN-F03 | 72-8891403 | Next G2 BAML |
| EIN-F04 | 72-8891404 | Next G2 ShareBuilder |
| EIN-F05 | 72-8891405 | Next G2.2 IK |
| EIN-F06 | 72-8891406 | Next G2.2 Group |
| EIN-F07 | 72-8891407 | Next G2.2 RJ |
| EIN-F08 | 72-8891408 | Dealer / firm EIN (must ≠ sponsor when both required) |
| EIN-F09 | 72-8891409 | Dealer spare |
| EIN-F10 | 72-8891410 | RIA payment EIN |
| EIN-F11 | 27-8891411 | Alt prefix spare |
| EIN-F12 | 36-8891412 | Alt prefix spare |
| EIN-F13 | 45-8891413 | Alt prefix spare |
| EIN-F14 | 58-8891414 | Alt prefix spare |
| EIN-F15 | 82-8891415 | Alt prefix spare |

### PRO EIN pattern (replace MMDD)

| Plan | Pattern | Example `1214` |
| --- | --- | --- |
| P1 | 27-999MMDD | 27-9991214 |
| P2 | 36-999MMDD | 36-9991214 |
| P3 | 45-999MMDD | 45-9991214 |
| P4 | 58-999MMDD | 58-9991214 |
| P5 | 71-999MMDD | 71-9991214 |
| Spare | 38-999MMDD | 38-9991214 |

---

## TAB 5 — CRD numbers (FINRA)

| Role | CRD | When to use |
| --- | --- | --- |
| Advisor (QA default) | 6249274 | Most Group 1 / G2.2 walks; lookup may return A. Reiley Crosby / Greenspring |
| Dealer (QA — must ≠ advisor) | 7310482 | G2.2 CoPilot / fee forms when dealer required |
| Advisor (PRO checkout) | 009211 | Type with leading zeros |
| Dealer (PRO when needed) | 009211 | Same as PRO advisor unless release lead says otherwise |
| Swap pair A | Advisor 7310482 · Dealer 6249274 | When testing reverse lookup |
| Branch (Victory-style) | Branch `001` · Rep ID `1001` | Partner landings that ask |

**G2.2 rule:** Dealer CRD ≠ Advisor CRD or Review can stay InProgress / fee form wrong.

---

## TAB 6 — NAICS codes (industry)

| NAICS | Plain meaning | Good for |
| --- | --- | --- |
| 541511 | Custom computer programming | Default / Road-to-PRO |
| 541810 | Advertising agencies | G2.2 / marketing-style business |
| 541430 | Graphic design | Creative firm |
| 541330 | Engineering services | Spare |
| 511110 | Newspaper publishers | Press / media business name |
| 511130 | Book publishers | Merrill / publishing |
| 459210 | Book retailers | Harbor Books style |
| 311811 | Retail bakeries | Bakery / muffin shop |
| 423840 | Industrial supplies merchant | Oak Supply style |
| 512110 | Motion picture / video | Spare |
| 424410 | Grocery wholesale | Spare |
| 236118 | Residential remodelers | Spare |

---

## TAB 7 — Addresses (fresh + preferred)

| Id | Street | City | State | ZIP | Note |
| --- | --- | --- | --- | --- | --- |
| ADDR-01 | 1 Test Drive | Harrisburg | PA | 17110 | Preferred default |
| ADDR-NEW-01 | 1201 QA Cedar St | Harrisburg | PA | 17110 | **Fresh** |
| ADDR-NEW-02 | 1202 QA Maple Ave | Fort Washington | PA | 19034 | **Fresh** |
| ADDR-NEW-03 | 1203 QA Harbor Rd | Boston | MA | 02110 | **Fresh** |
| ADDR-NEW-04 | 1204 QA Lake View | Austin | TX | 78701 | **Fresh** |
| ADDR-NEW-05 | 1205 QA Market St | Columbus | OH | 43215 | **Fresh** |
| ADDR-NEW-06 | 1206 QA Pine Ct | Denver | CO | 80202 | **Fresh** |
| ADDR-NEW-07 | 1207 QA Oak Ave | Phoenix | AZ | 85004 | **Fresh** |
| ADDR-NEW-08 | 1208 QA River Rd | Atlanta | GA | 30303 | **Fresh** |
| ADDR-NEW-09 | 1 Fake Drive | Raleigh | NC | 27601 | PRO P1 style |
| ADDR-NEW-10 | 2 Fake Drive | Portland | OR | 97201 | PRO P2 style |
| Advisor firm street | 1 Test Drive | Harrisburg | PA | 17110 | Dealer / RIA address habit |

Use a **new street** every new plan so plans do not collide.

---

## TAB 8 — Dates, entity, eligibility (generic)

| Field | Value |
| --- | --- |
| Establishment date | 01/01/2018 |
| Tax year end | 12/31 |
| Owner / participant DOB | 01/01/1980 |
| Alt DOB | 06/15/1985 |
| Spouse DOB | 03/22/1984 |
| Plan effective (transfer) | 01/01/2026 |
| Business type | LLC |
| Prior non-IRA plan | No |
| Prior-year taxes filed | Yes |
| Other participants (IK) | No |
| Age / service default | 21 years / 12 months |
| Asset-based fee (G2.2) | 0.5 (means 50 bps — percentage points) |
| Flat fee Opt1 example | 2500 |

---

## TAB 9 — IST quick pack

| Field | Value |
| --- | --- |
| Smoke Command Center | 23 |
| Plan type on create | 401(k) |
| Managed account | None |
| Installation Startup | Startup |
| Installation Transfer | Transfer (set planType) |
| Fund 1 | VFIAX |
| Fund 2 | VTSAX |
| Fund 3 | VBTLX |
| Optional fund 4 | VBILX |
| Business name pattern | QA SWP MMDD IST C23 Startup |
| Proposal id | New every run (yyMMddHHmmss) — never reuse |
| Submit on Review | **Do not click** unless told |

Other useful CC rows: `160` (ML models), `189` (Hybrid QDIA), `288` (Mercer Fixed models). Trust GET `commandCenterCode` flags.

---

## TAB 10 — Naming cheat sheet

| Env | Pattern | Example |
| --- | --- | --- |
| QA DOE | QA SWP MMDD G1\|G2\|G22 case | QA SWP 1214 G22 FeeForm IK |
| QA IST | QA SWP MMDD IST Ccc case | QA SWP 1214 IST C23 Startup |
| PRO | QA SWP MMDD Partner PlanType | QA SWP 1214 Ameriprise Transfer |
| Advisor firm | QA SWP MMDD Partner Advisors | QA SWP 1214 Pershing Advisors |
| Dealer name | QA River Dealer (or new QA Cedar Dealer) | Keep CRD ≠ advisor |

**Search later:** business `QA SWP%` · QA SSN `900%` · PRO SSN `999%` · email `swapnil.patil@ascensus.com`.

---

## TAB 11 — One-row “start a plan” cards

### DOE QA Startup (copy)

| Field | Value |
| --- | --- |
| Business | QA SWP 1214 G1 Startup A |
| Street | 1201 QA Cedar St |
| City / ST / ZIP | Harrisburg / PA / 17110 |
| EIN | 72-8891401 |
| SSN | 900-70-1001 |
| NAICS | 541511 |
| Type | LLC |
| Established | 01/01/2018 |
| DOB | 01/01/1980 |
| Advisor CRD | 6249274 |
| Dealer CRD | 7310482 |
| Phone | (714) 307-4266 |
| Email | swapnil.patil@ascensus.com |
| Routing / Acct | 011000138 / 333555222 Checking |

### DOE G2.2 fee form (copy)

| Field | Value |
| --- | --- |
| Business | QA SWP 1214 G22 FeeForm IK |
| Sponsor EIN | 72-8891405 |
| Dealer name | QA River Dealer |
| Dealer CRD | 7310482 |
| Advisor CRD | 6249274 |
| Dealer EIN | 72-8891408 |
| Dealer acct | 88001401 |
| Fee | 0.5 % asset-based |
| Address | 1 Test Drive · Harrisburg PA 17110 |

### IST Startup CC23 (copy)

| Field | Value |
| --- | --- |
| Business | QA SWP 1214 IST C23 Startup |
| CC | 23 |
| Funds | VFIAX, VTSAX, VBTLX |
| Email | swapnil.patil@ascensus.com |
| Phone | (714) 307-4266 |
| Submit | Stop before Submit |

---

## Do not put in OneNote

- Passwords, Authenticator codes, OTPs
- Portal links with `token=`
- Real customer SSNs / EINs / bank accounts
- Cleartext LogRocket PII

Hub source of truth also lives at:
`knowledge/team-ravens/02-doe-product/qa-tester-profile.md`
`products/doe/Docs/PROD-TEST-DATA-STANDARD.md`
`products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md`
`products/ist/Docs/ROAD-TO-PRO-TEST-DATA.md`
