# ROLL TO PRO — 901461 Dual Document Issue

**Release window:** Friday 2026-12-11 ~3:00 PM ET  
**Story:** [901461](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901461)  
**QA task:** [905304](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/905304) · Promotion: [905858](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/905858)  
**Agent never opens PRO.** Swapnil runs this checkout manually.

---

## What to test in PRO (one BAML plan covers the story)

| Priority | Product | Path | Why |
| --- | --- | --- | --- |
| **1 — do this** | **BAML Group Startup** | Safe Harbor Yes → Basic Match, then change to NonElective 3%, then Safe Harbor No | Main Dual Document matrix on the demo path |
| **2 — if time** | **Group 2.2 Group Startup** | Fresh Safe Harbor No, then fresh NonElective 3% | Same shared Effective Date rules on G2.2 |

Stop before Review **Submit** unless you need the generated documents for a dual-document check.

---

## Production links (Swapnil only)

| Use | Link |
| --- | --- |
| **BAML Group** | `https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group` |
| Group 2.2 Sales Portal | `https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74` |
| Outlook (OTP / start mail) | Outlook inbox |

Do not paste portal `token=` into any file.

---

## Copy-paste fixture — BAML Group PRO plan (P1)

Release code **1211**. Use a **new** business / EIN every PRO run.

| Field | Value (click / copy) |
| --- | --- |
| Business name | `PRO SWP 1211 DualDoc BAML` |
| Street | `11 Fake Drive` |
| City | `Harrisburg` |
| State | `PA` / `Pennsylvania` |
| ZIP | `17110` |
| Phone | `(714) 307-4266` |
| Email | `swapnil.patil@ascensus.com` |
| Name | `Swapnil` `Patil` |
| Establishment date | `01/01/2018` |
| Tax year end | `12/31` |
| EIN | `27-9991211` |
| NAICS | `541511` |
| Business type | `LLC` |
| Transferring / related | No / No / Non-union |
| SIMPLE IRA (priorSimple) | **No, the business has never sponsored a SIMPLE IRA** (for the happy Dual Doc matrix) |
| Payroll frequency | Bi-Weekly |
| Pay date 1 | `12/18/2026` |
| Pay date 2 | `01/01/2027` |
| Banking routing | Use your standard **PRO** banking fixture (QA `011000138` / `333555222` is QA-only) |
| Account type | Checking |
| Account number | `99912111` (or your PRO standard) |
| Employee first / last | `Alex` `Rivera` |
| Employee DOB | `05/14/1988` |
| Employee hire | `06/01/2020` |
| Employee SSN | `999-01-1211` |
| Employee email | `alex.rivera.1211@example.com` |
| Key / HCE | Non-Key / Non-HCE |
| Eligibility | Age **21**, service **3 months**, entry **Immediate**, waiver **No** |
| Auto-enrollment | **No** |
| Profit sharing | Salary Proportionate (Pro Rata) |
| First-year compensation | Plan Year Comp |
| Vesting | Immediate |

Spare EIN if collision: `36-9991211`, `45-9991211`. Spare street: `12 Fake Drive`.

---

## Copy-paste fixture — Group 2.2 PRO plan (P2, optional)

| Field | Value |
| --- | --- |
| Business name | `PRO SWP 1211 DualDoc G22` |
| Street | `22 Fake Drive` |
| City / State / ZIP | `Portland` / `OR` / `97201` |
| EIN | `36-9991211` |
| NAICS | `541511` |
| Establishment / tax year end | `01/01/2018` / `12/31` |
| SSN (employee) | `999-02-1211` |
| Account number | `99912112` |
| Product create | Group Plan · Direct Sold · fiduciary None · Startup |

---

## PRO Case A — BAML Group Dual Document matrix (primary)

### Setup (once)

1. Open the **BAML Group** production link.
2. Get started with Swapnil / email / phone. Complete email OTP and SMS OTP from Outlook.
3. Pre-onboarding: transferring **No**; priorSimple **never sponsored**; controlled group **No**; other plan **No**; Non-union.
4. Fill Your Business + Tell us more with the **P1** table (EIN, NAICS `541511`, establishment `01/01/2018`, tax year end `12/31`).
5. Contacts: assign payroll contact + limited trustee (Select existing → Assign yourself).
6. Payroll / banking / one employee / Eligibility as in the fixture table.
7. Contribution Elections: auto-enrollment **No**. Then walk the three Safe Harbor paths below without leaving the plan.

### A1 — Safe Harbor Yes · Basic Match

1. Safe Harbor **Yes** · type **Basic Match**.
2. Save through Plan Options / Plan Design Review to **Effective Date**.
3. Open **Choose the recordkeeping effective date**.
4. **Expect:** sentence *Because your plan year ends within 35 days, the earliest you can elect for a safe harbor match contribution is the first day of the following plan year, as indicated.*
5. **Expect:** default **January 1, 2027**.
6. Choose a different date → try a date before 1/1/2027 (e.g. `12/23/2026`). **Expect:** blocked. Note whether an error message is visible (QA Group 2: often blocked with **no** visible error; Group 2.2: visible error).
7. Optionally try a date after 1/1/2027 (e.g. `01/08/2027`). **Expect:** accepted and **Save and continue advances** (Dec 11 fix for custom-date continue).
8. Select **January 1, 2027** → Save and continue. **Expect:** advances. `dualDocument` = **No**.
9. Screenshot the Match recordkeeping screen.

### A2 — Safe Harbor Yes · NonElective 3% (same plan)

1. Back to Contribution Elections → Safe Harbor **Yes** · **NonElective 3%**.
2. Return to Effective Date / recordkeeping.
3. **Expect:** **no** 35-day sentence. Default ≈ **7 days from today** (on 12/11 QA that was **December 18, 2026**).
4. Select the default date. Timing modal *Safe harbor timing rules for new plans* may appear — Close / Escape.
5. Save and continue. **Expect:** advances. `dualDocument` = **Yes**.
6. On plan effective date, select **First day of the plan year**. **Expect:** `planEffectiveDateNew` = **01/01/2026** (not 2027).
7. Screenshot NonElective default date + First day result if DevTools / submission is handy.

### A3 — Safe Harbor No (same plan)

1. Contribution Elections → Safe Harbor **No** (discretionary match Yes is fine; e.g. 50% / 6%).
2. Return to recordkeeping.
3. **Expect:** date choices appear (not blank). **Not** stuck to 01/01/2027.
4. Default should look like NonElective (~+7 days). Save default. **Expect:** advances. `dualDocument` = **No**.
5. Screenshot Safe Harbor No recordkeeping screen.
6. Stop before Review **Submit** unless you need documents.

### Pass / Fail for Case A

| Check | Pass when |
| --- | --- |
| Match 35-day | Sentence + January 1, 2027 shown |
| Match before-2027 | Date does not continue as a valid Match date |
| Custom date continue | After a valid custom date, Save and continue leaves the recordkeeping screen |
| NonElective | No 35-day sentence; default ~+7 days; dualDocument Yes; First day → 1/1/2026 |
| Safe Harbor No | Dates shown; not stuck to 01/01/2027; dualDocument No after default |

---

## PRO Case B — Group 2.2 (optional, if time)

1. Create / open a Group 2.2 Group Startup with **P2** fixture.
2. Complete Business more-info **before** trusting Effective Date (blank dates = establishment / EIN / tax year end empty).
3. **Fresh Safe Harbor No:** expect December ~+7 days (not blank, not stuck to 01/01/2027); Save advances; dualDocument No.
4. **Fresh NonElective 3%** (new plan or change): no 35-day sentence; default ~+7 days; dualDocument Yes; First day → 1/1/2026.
5. **Match** (if time): 35-day sentence + 1/1/2027; before-2027 shows **visible** error on G2.2 in QA.

---

## QA reference (already walked — do not re-run unless needed)

| Plan | Product | Role |
| --- | --- | --- |
| 563325 | BAML Group | Dec 11 Dual Doc combinations (Match / Enhanced / NoSH / NE) |
| 563327 | BAML Group | SIMPLE priorSimple regression (incomplete — session error) |
| 562240 / 562244 / 562245 | BAML Group | Dec 10 retest after first fix |
| 562248 / 562249 / 562250 | Group 2.2 | Dec 10 G2.2 walks |
| 562247 | BAML Individual(k) | Shared-code regression — group Dual Doc UI stayed off |

Full screenshots: `evidence/retest-2026-12-11/` and `evidence/retest-2026-12-10/`. HTML report tab **How we tested** + **ROLL TO PRO**.

---

## Observations to watch in PRO

1. **Custom-date Save and continue** — Dec 11 QA (after 905757) showed continue working again on Match / NoSH / NE. Confirm in PRO.
2. **Match before-2027 error text** — still often invisible on Group 2 BAML; visible on Group 2.2. Blocking without visible text is OBS, not a Dual Doc blocker if the date does not save.
3. **Reused-plan dualDocument** — after NonElective Yes, switching to Safe Harbor No can leave a stale dualDocument Yes until Match is saved again. Prefer a clean path or re-check after Match.
4. **SIMPLE priorSimple “replace with this safe harbor”** — Ian: SH should be required / no opt-out. QA Dec 11: Safe Harbor **No** was still selectable. Treat as separate OBS unless product confirms intended. Not required for the Dual Doc matrix above (use never sponsored).
5. **Timing modal** — Close may stick; Escape works.

---

## Sign-off

| Item | Done |
| --- | --- |
| BAML Case A1 Match | ☐ |
| BAML Case A2 NonElective | ☐ |
| BAML Case A3 Safe Harbor No | ☐ |
| Custom date continue | ☐ |
| G2.2 Case B (optional) | ☐ |
| PRO plan id written down | ☐ |
| Submit not clicked (unless docs needed) | ☐ |
| Cleanup list ready for Ops | ☐ |
