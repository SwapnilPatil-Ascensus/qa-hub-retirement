# DOE — Road to PRO / release test data

**Click any value in backticks to copy.** Change the release code `MMDD` for each release day, then rebuild names/EINs/SSNs with the same pattern.

Source standard: [`PROD-TEST-DATA-STANDARD.md`](PROD-TEST-DATA-STANDARD.md). Swapnil runs PRO manually. Agents never open PRO hosts.

> **This pack uses release code `1207` (example).** For another day, replace every `1207` with that day’s `MMDD`.

```mermaid
flowchart LR
  R[Pick MMDD] --> G1[Group 1 partners]
  R --> G2[Group 2 BAML / ShareBuilder]
  R --> G22[Group 2.2 Sales Portal]
  G1 --> Send[Paste pack to team / Ops cleanup later]
  G2 --> Send
  G22 --> Send
```

## How to use

1. Set **Release code** = release date as `MMDD`.
2. Assign plan slots `P1`, `P2`, … in the order you will run them.
3. Click each field when typing in PRO (or copy the whole plan block below).
4. After PRO runs: write down each **client / plan number** for the cleanup email to Ops.

## Shared person (every plan, every group)

| Field | Value |
| --- | --- |
| First name | `Swapnil` |
| Last name | `Patil` |
| Full name | `Swapnil Patil` |
| Email (advisor / sponsor / business) | `swapnil.patil@ascensus.com` |
| Phone (form) | `(714) 307-4266` |
| Phone (digits) | `7143074266` |
| Advisor CRD (PRO checkout — leading zeros) | `009211` |
| Dealer CRD when the form needs one | `009211` |

## Naming template (copy the pattern)

| Data | Pattern | Example for `1207` |
| --- | --- | --- |
| Business name | `QA SWP <MMDD> <Partner> <Plan type>` | `QA SWP 1207 Ameriprise Transfer` |
| Advisor firm (when typed) | `QA SWP <MMDD> <Partner> Advisors` | `QA SWP 1207 Pershing Advisors` |
| SSN | `999-<PP>-<MMDD>` | P1 `999-01-1207` |
| EIN | `<prefix>-999<MMDD>` (unique prefix per plan) | P1 `27-9991207` |
| Account # if required | `999<MMDD><P>` (8 digits) | P1 `99912071` |
| Street | `<n> Fake Drive` (n = plan #) | `1 Fake Drive` |
| Dates | Prefer `01/01/xxxx` | DOB `01/01/1980`, establishment `01/01/2018` |

**Search later:** business `QA SWP%` · SSN `999%` · EIN `%9991207` · email above.

---

## Group 1 — Individual(k) partner landings

Use the PRO row on [DOE Links Dev / QA / Prod](DOE-LINKS-DEV-QA-PRO.md). One section = one plan. **Do not reuse an EIN.**

### P1 — Ameriprise · Transfer

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Ameriprise Transfer` |
| Street | `1 Fake Drive` |
| City | `Raleigh` |
| State | `North Carolina` |
| ZIP | `27601` |
| EIN | `27-9991207` |
| SSN | `999-01-1207` |
| Existing IK transferring? | `Yes` |
| Plan effective date | `01/01/2026` |
| Plan sequence | `001` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| NAICS | `541511` |
| Business type | `LLC` |
| Owner DOB | `01/01/1980` |
| Owner address | Same as business |
| Welcome expect | Template **B** · partner Ameriprise |

### P2 — J.P. Morgan · Transfer

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 JPM Transfer` |
| Street | `2 Fake Drive` |
| City | `Charlotte` |
| State | `North Carolina` |
| ZIP | `28202` |
| EIN | `45-9991207` |
| SSN | `999-02-1207` |
| Existing IK transferring? | `Yes` |
| Plan effective date | `01/01/2026` |
| Establishment date | `01/01/2018` |
| NAICS | `541511` |
| Business type | `LLC` |
| Owner DOB | `01/01/1980` |

### P3 — Pershing · Transfer

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Pershing Transfer` |
| Advisor firm (if typed) | `QA SWP 1207 Pershing Advisors` |
| Street | `3 Fake Drive` |
| City | `Madison` |
| State | `Wisconsin` |
| ZIP | `53703` |
| EIN | `58-9991207` |
| SSN | `999-03-1207` |
| Dealer CRD | `009211` |
| Existing IK transferring? | `Yes` |
| Plan effective date | `01/01/2026` |

### P4 — Ascensus Balance Forward · Startup

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Ascensus BF Startup` |
| Street | `4 Fake Drive` |
| City | `Harrisburg` |
| State | `Pennsylvania` |
| ZIP | `17110` |
| EIN | `71-9991207` |
| SSN | `999-04-1207` |
| Existing IK transferring? | `No` |
| Establishment date | `01/01/2018` |
| NAICS | `541511` |
| Business type | `LLC` |

### P5 — Ascensus Daily Fee Based · Startup

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Ascensus Daily FB` |
| Street | `5 Fake Drive` |
| City | `Boise` |
| State | `Idaho` |
| ZIP | `83702` |
| EIN | `38-9991207` |
| SSN | `999-05-1207` |
| Existing IK transferring? | `No` |
| Fund (if lineup required) | Partner fee-based list · e.g. ticker used in QA pack |
| Notes | Daily valuation · Template B Welcome |

### P6 — Ascensus Daily Level Comp · Startup

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Ascensus Daily LC` |
| Street | `6 Fake Drive` |
| City | `Columbus` |
| State | `Ohio` |
| ZIP | `43215` |
| EIN | `62-9991207` |
| SSN | `999-06-1207` |
| Existing IK transferring? | `No` |
| Fund note | Level Comp R-share lineup (QA used AAARX) — confirm PRO list |
| Notes | Advisor Finish often skips fee DocuSign · Template B |

### P7 — Victory (AmundiDailyIk) · Startup

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Iris Cove Startup` |
| Street | `7 Fake Drive` |
| City | `Harrisburg` |
| State | `Pennsylvania` |
| ZIP | `17110` |
| EIN | `82-9991207` |
| SSN | `999-07-1207` |
| Branch | `001` |
| Rep ID | `1001` |
| Dealer CRD (≠ advisor if form requires) | Confirm with release lead |
| Notes | Avoid literal word `Victory` in business name if PRO validates like QA did |

### P8 — State Farm · Startup (if in scope)

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 State Farm Startup` |
| Street | `8 Fake Drive` |
| City | `Phoenix` |
| State | `Arizona` |
| ZIP | `85004` |
| EIN | `91-9991207` |
| SSN | `999-08-1207` |
| Agent / Rep fields | Per State Farm landing |

### Spares (Group 1)

| Field | Values |
| --- | --- |
| Spare EINs | `36-9991207` · `47-9991207` · `53-9991207` |
| Spare SSNs | `999-09-1207` · `999-10-1207` |
| Spare street | `9 Fake Drive` · `Denver` · `Colorado` · `80202` |

---

## Group 2 — BAML / ShareBuilder

### P9 — BAML Individual(k)

| Field | Value |
| --- | --- |
| Entry | PRO BAML onboarding portal (PRO row on links page) |
| Business name | `QA SWP 1207 BAML IK` |
| Street | `10 Fake Drive` |
| City | `Boston` |
| State | `Massachusetts` |
| ZIP | `02110` |
| EIN | `12-9991207` |
| SSN | `999-11-1207` |
| Email / phone | Shared person above |
| Notes | Dual OTP may apply in PRO — Swapnil only · referral / funding per run sheet |

### P10 — ShareBuilder SoloK / Group (if in scope)

| Field | Value |
| --- | --- |
| Entry | PRO ShareBuilder partner-site |
| Business name | `QA SWP 1207 ShareBuilder SoloK` |
| Street | `11 Fake Drive` |
| City | `Seattle` |
| State | `Washington` |
| ZIP | `98101` |
| EIN | `23-9991207` |
| SSN | `999-12-1207` |
| Notes | Watch purchase-simulator redirect quirks documented in QA atlas |

---

## Group 2.2 — Sales Portal (`Dynamic:Ascensus`)

### P11 — Ascensus IK · Balance Forward · Startup

| Field | Value |
| --- | --- |
| Entry | PRO Sales Portal |
| Plan type | `Individual(k) Plan` |
| Partner | `Ascensus` |
| Valuation | `Balance Forward` |
| Installation | `Startup` |
| Business name | `QA SWP 1207 Ascensus G22 Startup` |
| Street | `12 Fake Drive` |
| City | `Portland` |
| State | `Oregon` |
| ZIP | `97201` |
| EIN | `36-9991207` |
| SSN | `999-13-1207` |
| NAICS | `541810` |
| Business type | `LLC` |
| Welcome expect | Template **A** |

### P12 — Ascensus IK · Daily · Advisor Sold · Fee Based · Startup (fee-form stories)

| Field | Value |
| --- | --- |
| Valuation | `Daily` |
| Path | Advisor Sold · Fee Based · Startup |
| Business name | `QA SWP 1207 Ascensus G22 Daily FB` |
| Street | `13 Fake Drive` |
| City | `Harrisburg` |
| State | `Pennsylvania` |
| ZIP | `17110` |
| EIN | `48-9991207` |
| SSN | `999-14-1207` |
| Advisor CRD | `009211` |
| Dealer CRD | Confirm ≠ advisor if negative rule is in scope |
| Asset-based fee (if form) | Per story AC (QA often `0.50%`) |

### P13 — Essentials Group / Raymond James variants (if in scope)

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 Ascensus G22 Group` or `QA SWP 1207 Ascensus G22 RJ` |
| Street | `14 Fake Drive` / `15 Fake Drive` |
| EIN / SSN | Next free spare from list above |
| Notes | Fee-form iTag checks are story-specific — follow AC |

---

## Banking / ACH (only if the PRO form requires it)

Prefer leave blank. If the screen will not continue:

| Field | Value |
| --- | --- |
| Bank name | Per form / Ops guidance for PRO |
| ABA / routing | Do **not** invent PRO routing — ask release lead |
| Account number pattern | `9991207` + plan digit |
| RK fee payment | `Invoice me` when that option exists |

QA fixture `011000138` / `333555222` is for **QA only**, not assumed safe for PRO.

---

## Paste to the team (whole block)

Click **Copy** on the code block, then paste into Teams / email.

```
DOE Road-to-PRO test data — release MMDD = 1207 (Swapnil Patil)

Shared:
- Name: Swapnil Patil
- Email: swapnil.patil@ascensus.com
- Phone: (714) 307-4266
- Advisor CRD: 009211

Group 1
- P1 Ameriprise Transfer | QA SWP 1207 Ameriprise Transfer | 1 Fake Drive, Raleigh NC 27601 | EIN 27-9991207 | SSN 999-01-1207
- P2 JPM Transfer | QA SWP 1207 JPM Transfer | 2 Fake Drive, Charlotte NC 28202 | EIN 45-9991207 | SSN 999-02-1207
- P3 Pershing Transfer | QA SWP 1207 Pershing Transfer | 3 Fake Drive, Madison WI 53703 | EIN 58-9991207 | SSN 999-03-1207
- P4 Ascensus BF Startup | QA SWP 1207 Ascensus BF Startup | 4 Fake Drive, Harrisburg PA 17110 | EIN 71-9991207 | SSN 999-04-1207
- P5 Ascensus Daily FB | QA SWP 1207 Ascensus Daily FB | 5 Fake Drive, Boise ID 83702 | EIN 38-9991207 | SSN 999-05-1207
- P6 Ascensus Daily LC | QA SWP 1207 Ascensus Daily LC | 6 Fake Drive, Columbus OH 43215 | EIN 62-9991207 | SSN 999-06-1207
- P7 Victory / Iris Cove | QA SWP 1207 Iris Cove Startup | 7 Fake Drive, Harrisburg PA 17110 | EIN 82-9991207 | SSN 999-07-1207
- P8 State Farm | QA SWP 1207 State Farm Startup | 8 Fake Drive, Phoenix AZ 85004 | EIN 91-9991207 | SSN 999-08-1207

Group 2
- P9 BAML IK | QA SWP 1207 BAML IK | 10 Fake Drive, Boston MA 02110 | EIN 12-9991207 | SSN 999-11-1207
- P10 ShareBuilder | QA SWP 1207 ShareBuilder SoloK | 11 Fake Drive, Seattle WA 98101 | EIN 23-9991207 | SSN 999-12-1207

Group 2.2
- P11 Ascensus G22 BF Startup | QA SWP 1207 Ascensus G22 Startup | 12 Fake Drive, Portland OR 97201 | EIN 36-9991207 | SSN 999-13-1207
- P12 Ascensus G22 Daily FB | QA SWP 1207 Ascensus G22 Daily FB | 13 Fake Drive, Harrisburg PA 17110 | EIN 48-9991207 | SSN 999-14-1207

Spares: EIN 47-9991207, 53-9991207 | SSN 999-09-1207, 999-10-1207
After run: send client/plan numbers to Ops for PRO cleanup (Rebecca Wichner process).
```

## Cleanup email skeleton

```
Subject: Test Plans created in PRODUCTION on <date> for Cleanup

Please inactivate the following DOE test plans created for the <release> checkout:

- <planId> | <offering> | IK or Group | Business: QA SWP …
- …

Tester: Swapnil Patil (swpatil)
```

## Related

- Standard rules: [`PROD-TEST-DATA-STANDARD.md`](PROD-TEST-DATA-STANDARD.md)
- Prior checkout sheet: `releases/2026/sprint-111/prod-checkout-trakit-29415/02-test-data.md`
- QA atlases (screens): `knowledge/onboarding-kb/doe/`
