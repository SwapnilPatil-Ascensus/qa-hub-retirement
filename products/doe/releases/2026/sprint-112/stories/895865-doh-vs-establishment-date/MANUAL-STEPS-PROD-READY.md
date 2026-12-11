# Manual steps — 895865 DOH vs business establishment date (PROD-ready)

**Story:** [895865](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895865) — Allow participant date of hire equal to business establishment date  
**QA task:** [901235](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901235)  
**Dev Testing:** [901230](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901230)  
**QA Promotion:** [901232](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901232)  
**Report:** [895865-DOH-Equals-Establishment-QA-Report.html](./895865-DOH-Equals-Establishment-QA-Report.html)  
**Rule:** Error **only** when hire date **H &lt; E** (business establishment). **H = E** and **H &gt; E** must be allowed. Message: `Date of hire cannot be before business establishment date.`

Use the same steps in **QA** first, then mirror in **PRO** on checkout day (Swapnil only opens PRO). Never reuse a Not final onboarding.

---

## Dates that matter (read before you type)

| Symbol | Field | Where entered | What to use |
| --- | --- | --- | --- |
| **E** | Business **establishment date** | Sponsor → Your Business → *Tell us more about the business* | Pick one fixed calendar day for the run (QA example: `12/02/2026`) |
| **H** | Employee **Date of hire** | Sponsor → **Employees** → Add employee → Employment information | Compare to **E** only |
| H &lt; E | Negative | Same employee modal | `E − 1 day` → must show red error |
| H = E | Critical positive | Same | Same calendar day as E → **no** hire-date error |
| H &gt; E | Positive | Same | `E + 1 day` → **no** hire-date error |

**Do not confuse with:** birth date, pay dates, plan year end, tax year end, effective date, eligibility date. Those are unrelated to this story’s validation.

**Console check (optional):** with H = E, confirm `businessEstablishmentDate` / `hiddenEstablishmentDate` is the same calendar day as the UI establishment date (ISO `YYYY-MM-DD` is fine).

---

## Who does what (advisor Group path)

```text
Sales Portal  →  Generate email  →  Advisor start mail
      →  Advisor OTP + advisor spine (+ DocuSign fees if Advisor Sold Fee Based)
      →  Sponsor start mail
      →  Sponsor OTP + Business (set E here) + Contacts/Payroll…
      →  Employees  ←  TEST H vs E HERE
```

Direct Sold skips most of the advisor fee spine; you still set **E** on Business more info and test **H** on Employees.

---

## A. Group 2.2 — Sales Portal (three advisor products)

QA entry: `https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74`  
(`.\products\doe\Open-QaApp.ps1 -Group 2.2 -App SalesPortal`)  
If Unqork Employee Login / Google SSO appears → **stop; Swapnil signs in**.

Partner on this module is **Ascensus** only. The three products that matter for Group 2.2 advisor coverage:

| # | Product | Sales Portal selections | Hire-date screen? |
| --- | --- | --- | --- |
| 1 | **Essentials Group** | Plan type **Group Plan** · Advisor Sold · Fee Based · Fiduciary **Newport Group Consulting** (or Direct Sold · **None**) · **Startup** · Significant turnover **No** · Seasonal **No** · 3(16) **No** | Yes — Employees |
| 2 | **Raymond James Group** | Group Plan · Advisor Sold · Fee Based · Fiduciary **Raymond James** · **Startup** (+ same Yes/No gates) | Yes — Employees |
| 3 | **One Digital 3(38) Group** | Group Plan · Advisor Sold · Fee Based · Fiduciary **One Digital 3(38)** · **Startup** (+ same Yes/No gates) | Yes — Employees (confirm on run) |

**Individual(k) / CoPilot** (Daily · Advisor Sold · Fee Based · Startup) is a fourth Sales Portal path but **CoPilot has no Employment Information hire-date screen** — do not use it to prove this story.

Also valid for a fast DOH smoke (QA plan 551242): **Group Plan · Direct Sold · fiduciary None · Startup** — reaches sponsor Employees without the full advisor fee DocuSign.

### A1. Sales Portal → get the start email

1. Open Sales Portal QA (PRO: PRO Sales Portal — Swapnil only).
2. Choose the product row from the table above.
3. Advisor block:
   - CRD `6249274` (lookup may overwrite email — **retype** `swapnil.patil@ascensus.com`).
   - Name: Swapnil Patil.
4. Sponsor / client business name: unique per run (e.g. `QA SWP MMDD DOH Essentials` / `… RJ` / …).
5. Click **Generate welcome email** → expect **Email sent successfully!**
6. Open Outlook → subject like `[EXTERNAL] Set up your client's 401(k) plan` (Group) or `… Individual(k) plan` (IK).
7. Click **Get started** in the mail (this creates the onboarding / plan id).

### A2. Advisor spine (Advisor Sold)

1. Landing: phone `(714) 307-4266` → Get started.
2. Email OTP + Phone OTP (`.\products\doe\Get-QaOtp.ps1 -OnboardingId <guid>` — show in chat only; never save).
3. Advisor Information + **Dealer** (Dealer CRD must **≠** Advisor CRD; use `7310482`). ZIP + phone required on dealer.
4. Fund lineup / fees / RIA as product requires → Review → continue into client/sponsor handoff.
5. Complete advisor DocuSign if presented → You’re all set → wait for **sponsor** start mail.

### A3. Sponsor spine → where E and H are entered

1. Open sponsor start mail → Get started → OTPs.
2. **Your Business** (name, address, phone) → Save and continue.
3. **Tell us more about the business** — set **E** (establishment date), tax year end, **new EIN**, NAICS, business type → Save and continue.  
   *Screenshot this page with E visible (PROD checkout evidence).*
4. Contacts (payroll + limited trustee as required) → Payroll → Banking (skip OK in QA if optional) → Business Review → **Continue**.
5. **Employees** → Add employees → **Enter manually**.
6. On **Employment information**:
   - Set **Date of hire = E − 1** → blur → screenshot red error.
   - Set **Date of hire = E** → screenshot **no** hire-date error.
   - Set **Date of hire = E + 1** → screenshot **no** hire-date error.
7. Stop before Review **Submit** unless instructed. Log plan id + onboarding id in `Docs/PLAN-LEDGER.md`. Do not reuse Not final.

### A4. Test data pattern (QA)

| Field | Pattern |
| --- | --- |
| Business | `QA SWP MMDD DOH <Product>` |
| Address | New ADDR row from `qa-tester-profile.md` (never reuse EIN) |
| EIN | Next unused `72-8891xxx` |
| NAICS | `541511` |
| Phone / email | `(714) 307-4266` / `swapnil.patil@ascensus.com` |
| Synthetic SSN | Area `900` only if you fully add the employee; never real / 999-PRO in files |

---

## B. Group 2 Startup (BAML / ShareBuilder)

AC requires Group 2 as well as Group 2.2.

| Path | QA entry | Notes |
| --- | --- | --- |
| **BAML Group** | `.\products\doe\Open-QaApp.ps1 -Group 2 -App BamlGroup` | Preferred for employee hire-date coverage |
| **BAML Individual(k)** | `-App BamlIk` | Use if Group initialize unavailable |
| **ShareBuilder** | `-App ShareBuilder` → SoloK Plus Startup | Alternate |

Steps (same date rule):

1. Initialize / start the Group 2 Startup plan (unique business + EIN).
2. Reach sponsor Business more info → set **E**.
3. Reach employee / employment entry → test H&lt;E, H=E, H&gt;E with screenshots.
4. Log plan in PLAN-LEDGER. Stop before Submit unless told.

---

## C. Evidence checklist (every product)

Folder pattern: `evidence/qa-<product>/`

| File | Content |
| --- | --- |
| `00-establishment-date-E.png` | Business more info with **E** visible |
| `01-doh-before-establishment-error.png` | H = E−1 + red message |
| `02-doh-equals-establishment-allowed.png` | H = E, no hire-date error |
| `03-doh-after-establishment-allowed.png` | H = E+1, no hire-date error |

Link those from the HTML report header and gallery. Paste `901235-tfs-comment.html` into ADO (agent never posts).

---

## D. Already executed (QA)

| Product | Plan | Result | Evidence |
| --- | --- | --- | --- |
| G2.2 Essentials Group Direct Sold None Startup | **551242** | **Pass** H&lt;E / H=E / H&gt;E | `evidence/qa-g22-group/` |
| G2.2 IK CoPilot Fee Based Startup | 551240 | N/A — no hire-date screen | — |
| G2.2 Raymond James | — | Still open in QA (optional PRO smoke) | `evidence/qa-g22-rj/` portal fill only |
| G2.2 Essentials Advisor Sold (Newport) | — | Pending (optional second Group confirm) | — |
| Group 2 BAML Startup | **551283** | **Pass** H&lt;E / H=E / H&gt;E | `evidence/qa-g2-baml/` |
| Group 2 ShareBuilder | — | Not required after BAML Pass | — |
