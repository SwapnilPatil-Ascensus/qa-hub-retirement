# PRO fee-form page steps — **ROLL TO PRO 2026-12-10**

**PRO day:** Thursday **December 10, 2026** (`MMDD` = `1210`).  
**Story / task:** [882650](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/882650) / [900867](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900867).  
**Day pack:** [`TOMORROW-ROLL-TO-PRO-2026-12-10.md`](./TOMORROW-ROLL-TO-PRO-2026-12-10.md) · HTML tab **ROLL TO PRO**.

**Proven in QA:** GRP-07 `554532` Firm EIN `728891361`; LOCKED-GRP-08 / LOCKED-RJ-08 Opt2 after template lock; CURRENT IK-04 Opt2.  
**PRO scope:** **Advisor flow only** through DocuSign Finish + **Download Combined PDF**. No sponsor Complete.  
**PRO:** Swapnil runs every click. Agent never opens PRO hosts. No `token=` / OTP in files.  
**SIGN HERE / dates:** Jodi confirmed baseline OK — do not fail for yellow tags / date stamps.

---

## PRO portal

| | |
| --- | --- |
| Sales Portal (PRO) | https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 |
| Host check | Must be `retsupport.unqork.io` — **no** `-qa` / `-qax` |
| Outlook | https://outlook.cloud.microsoft/mail/inbox |

---

## What must be true on the PDF (pass)

| Check | Pass | Fail |
| --- | --- | --- |
| Option 2 checkbox | CHECKED | unchecked while `%` is filled |
| Annual rate | `0.5` / `0.50` | blank / wrong |
| Advisor's Firm EIN | digits only | blank **or** firm name in EIN |
| Firm Name | dealer/RIA name | missing |
| CRD / Account | advisor CRD + RIA account | blank |

**Critical lesson (GRP-06 FAIL → GRP-07 PASS):** On **Fee Collection**, check *same as dealer*, then **type Dealer EIN + Account and confirm they still show on Review → Fee Collection** before Continue. If Review shows blank EIN/account, Edit Fee and re-enter — do not Continue.

---

## Dec 10 copy values (unique — do not reuse QA)

| Field | Case 1 IK | Case 2 GRP | Case 3 RJ |
| --- | --- | --- | --- |
| Business | `PRO 882650 IK 1210` | `PRO 882650 GRP 1210` | `PRO 882650 RJ 1210` |
| Street | `1 Fake Drive` | `2 Fake Drive` | `3 Fake Drive` |
| City / ST / ZIP | Harrisburg PA `17110` (or Raleigh NC `27601`) | same pattern | same pattern |
| Firm EIN | `27-9991210` | `36-9991210` | `45-9991210` |
| Account | `99912101` | `99912102` | `99912103` |
| Fee | Opt2 `0.50%` Pro rata | same | same |
| Advisor CRD | `6249274` | same | same |
| Dealer CRD | `7310482` | same | same |
| Phone (OTP) | `4435644600` (SMS) | same | same |
| Email | `swapnil.patil@ascensus.com` | same | same |

PDF Firm EIN merge drops the hyphen (`279991210`, etc.).

---

## Page-by-page (shared — Case 2 GRP wording; IK/RJ only change Sales Portal)

### 1) Sales Portal (create)

1. Open PRO Sales Portal link above. Sign in if asked (you only).
2. Pick the Case row (IK / Essentials Group Newport / Raymond James) · Advisor Sold · Fee Based · Startup.
3. AE / related questions as your PRO script requires.
4. Advisor CRD lookup `6249274`.
5. Advisor email = `swapnil.patil@ascensus.com`.
6. Unique business name from Dec 10 table.
7. **Generate welcome email** → OK.

### 2) Advisor start mail → landing

1. Open start link from Outlook (do not paste `token=` into chat/files).
2. Confirm CRD / name / email prefilled.
3. Phone: SMS-capable (`4435644600`).
4. **Get started** → email OTP → Text me → SMS OTP → Continue.

### 3–5) Welcome / IRA / Related Groups

1. Welcome → Continue → transition Continue.
2. Existing qualified plan? **No**. Never SIMPLE IRA → Save.
3. Controlled group **No** · other plan **No** · Non-union → Save.

### 6–8) Advisor / Dealer / Fund lineup

1. Advisor Information → Save.
2. Dealer CRD `7310482` (fill name/address/phone if blank) → Save.
3. Fund lineup **Hybrid** → Save ×2.

### 9) Fee Collection — **Firm EIN bind**

1. **Collect an asset-based amount from the plan assets** (Option 2).
2. Annual fee **`0.50`**. Deduction **Pro rata**.
3. RIA: check **same as dealer** → type Firm EIN + Account → Tab/blur → Save.
4. If fields clear on Save — retype before leaving.

### 10) Review — **gate**

1. Expand Fee Collection: Asset Based · `0.5%` · Pro rata · **EIN digits** · Account.
2. If EIN/account missing → Edit → retype → re-check.
3. Only then **Continue**.

### 11) Client minimum → Acknowledgement

1. Client landing Continue → Your Business (name/address/email/phone) → Save.
2. More about business → Skip (or fill if required).
3. Additional information? **No** → Confirm end of advisor portion.

### 12) DocuSign

1. **Let’s do it**.
2. **More Options → Download Combined PDF** *before* Finish.
3. Spot-check Opt2 CHECKED + `0.5` + Firm EIN digits.
4. Sign → Finish → `signing_complete`.
5. Save as `PRO-882650-<IK|GRP|RJ>-Combined.pdf` under `evidence/PRO-checkout/`.

---

## After PRO — what the agent waits for

Say: **“882650 PRO PDFs ready — validate evidence/PRO-checkout”**

Agent will:

1. Verify each Combined PDF (Opt2 + rate + Firm EIN digits).  
2. Update `observations.md`, ROLL TO PRO results, rebuild HTML + Word, refresh Stories Home.  
3. Draft close text for task **900867** (you paste — agent never writes ADO).  
4. You tick HTML checklist + mark task Done.

---

## Same steps for other cases

| Case | Change only this | Rest |
| --- | --- | --- |
| 1 — Individual(k) | Sales Portal: Individual(k) / CoPilot Daily | Same Fee Collection + Review gate |
| 2 — Essentials Group | Sales Portal: Group · Newport | This playbook |
| 3 — Raymond James | Sales Portal: Group · Raymond James | Same; note 3(38) if preselected |

Evidence of QA pass: `evidence/GRP-07/`, `evidence/LOCKED-GRP-08/`, `evidence/LOCKED-RJ-08/`, CURRENT IK-04.  
Day pack: `TOMORROW-ROLL-TO-PRO-2026-12-10.md`.
