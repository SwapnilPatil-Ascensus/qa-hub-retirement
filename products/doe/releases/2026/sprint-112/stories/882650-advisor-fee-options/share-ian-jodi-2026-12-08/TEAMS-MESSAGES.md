# Teams messages — Advisor Fee Options PDFs (882650)

Paste one message per attachment when sharing with Ian / Jodi. Files live in this folder.

**Overall (2026-12-08 evening):** All three CURRENT templates **PASS** — Opt2 checkbox + Firm EIN numeric (IK-04, GRP-05, RJ-04). Prior GRP-04 Firm EIN FAIL PDF moved to `prior-GRP-04-FirmEIN-FAIL/`.

**PROD call-out (vocal):** Essentials Group PROD masked baseline (old Rev. 1/2020) still shows **blank Firm EIN** — different failure mode from the QA name-in-EIN defect that GRP-05 closed.

---

## 1) Individual(k) — IK-04 (plan 553421)

**File:** `IK-04_plan553421_Advisor-Fee-Options_DocuSign-presign_Opt2-PASS.pdf`

```
Hi Ian / Jodi — Individual(k) Advisor Fee Options retest (IK-04, plan 553421, QA DocuSign advisor pre-sign).

Criteria tested
• Template Rev. 9/2026 (CP iTags)
• Section B Option 2 checkbox + 0.5% asset-based rate (Ajay mapping fix)
• Section A merge (firm / EIN / advisor / address / phone)
• Yellow SIGN HERE tags + signature date behavior (pre-sign)

What we ran
• Sales Portal G2.2 Advisor Sold Fee Based Startup → advisor onboarding → asset-based 0.5% → DocuSign advisor packet (not signed through sponsor)

Result: PASS
• Option 2 checkbox CHECKED and rate shows 0.5%
• Firm EIN numeric 728891347
• Section A merges as expected on this run

Observations (this PDF)
• Pre-sign “In Process” watermark (expected — not countersigned)
• Yellow SIGN HERE marks present for advisor/employer
• Firm Phone still shows advisor CRD phone (4435644600) vs dealer — same observation class as prior runs

Story 882650 / task 900867. QA only.
```

---

## 2) Essentials Group — GRP-05 (plan 553433)  ← replaces GRP-04 FAIL package

**File:** `GRP-05_plan553433_Advisor-Fee-Options_DocuSign-presign_Opt2-PASS_FirmEIN-PASS.pdf`

```
Hi Ian / Jodi — Essentials Group Advisor Fee Options retest (GRP-05, plan 553433, QA DocuSign advisor pre-sign). Replaces earlier GRP-04 package where Firm EIN mapped the firm name.

Criteria tested
• Template Rev. 9/2026 (UFE iTags, 3 pages)
• Section B Option 2 checkbox + 0.5%
• Plan Name / Plan ID merge
• Section A Firm EIN mapping (entered EIN 72-8891353 / 728891353 vs firm name)
• Yellow SIGN HERE + signature date (pre-sign)

What we ran
• G2.2 Ascensus Essentials Group Newport Daily Advisor Sold Fee Based Startup → asset-based 0.5% → DocuSign advisor pre-sign only (no sponsor)
• Business: QA SWP 1208 G22 FeeForm GRP5 / onboarding 9e6b3b49-9150-44e4-8774-34384fb4a725

Result: PASS (Opt2 + Firm EIN)
• Option 2 checkbox CHECKED with 0.5%
• Firm EIN now shows numeric 728891353 (not “QA River Dealer”)
• Firm Name still correctly QA River Dealer

PROD observation (please note)
• Current PRO Essentials Group form (old Rev. 1/2020 masked baseline) still leaves Firm EIN BLANK — not the name-mapping issue. Worth confirming PRO merge when Rev. 9/2026 ships.

Prior FAIL (history only, not for upload): prior-GRP-04-FirmEIN-FAIL/ (plan 553422)

Story 882650 / task 900867. QA only.
```

---

## 3) Raymond James — RJ-04 (plan 553425)

**File:** `RJ-04_plan553425_Advisor-Fee-Options_email-signed_Opt2-PASS.pdf`

```
Hi Ian / Jodi — Raymond James 3(38) Advisor Fee Options retest (RJ-04, plan 553425, QA SWP 1208 G22 FeeForm RJ4).

Criteria tested
• Template h.PAI Raymond James iTags Rev. 9/2026 (2 pages)
• Plan Name / Plan ID merge
• Section B Option 2 checkbox + 0.5% rate
• Section A merge (firm / EIN / advisor / address / phone)
• Yellow SIGN HERE + signature dates (completed packet)

What we ran
• G2.2 Group Raymond James 3(38) Daily Advisor Sold Fee Based → advisor 0.5% → advisor + sponsor DocuSign → Complete (Cliff Doc 36731602)

Result (RJ-04): PASS
• Option 2 checkbox CHECKED with 0.5%
• Firm EIN maps numeric 728891351
• Plan Name / Plan ID / Section A merge PASS
• Completed-documents email PDF attached (same content class as Cliff)

Observations
• CRD No. and Account Number blank on Section A
• Firm Phone still shows advisor CRD phone 4435644600
• Prior RJ-03 Opt2 FAIL PDF kept under prior-RJ-03-Opt2-FAIL/ for history only

Story 882650 / task 900867. QA only.
```

---

## One-shot summary (optional first message)

```
Hi Ian / Jodi — Advisor Fee Options QA wrap (882650 / 900867) — evening refresh after Group Firm EIN retest:

• Individual(k) IK-04 plan 553421 — Opt2 CHECKED + 0.5% PASS; Firm EIN numeric PASS (PDF attached)
• Essentials Group GRP-05 plan 553433 — Opt2 CHECKED + 0.5% PASS; Firm EIN 728891353 PASS (PDF attached; replaces GRP-04 FAIL)
• Raymond James RJ-04 plan 553425 — Opt2 CHECKED + 0.5% PASS; Firm EIN numeric PASS; Complete (PDF attached)

PROD note: Essentials Group PROD old template still shows blank Firm EIN on masked baseline — call out before release.

No open QA mapping defects on the three CURRENT fee forms.
```

---

## Folder path

`products/doe/releases/2026/sprint-112/stories/882650-advisor-fee-options/share-ian-jodi-2026-12-08/`
