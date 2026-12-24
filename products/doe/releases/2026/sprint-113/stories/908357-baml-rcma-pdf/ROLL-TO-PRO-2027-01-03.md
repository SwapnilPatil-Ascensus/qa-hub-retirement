# 908357 — ROLL TO PRO · Sunday 2027-01-03

**Story:** [908357](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/908357) — BAML RCMA Agreement Update **effective 1/4/2027**  
**QA task:** [909061](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909061)  
**Release window:** Promote / roll **2027-01-03** (Sunday; exact time TBD). **Swapnil runs PRO only** — agent documents and validates PDFs you provide.

## What shipped (expectation in PRO)

After promotion, a **full BAML Individual(k)** onboarding that reaches **signed DocuSign** should produce the **Merrill Small Business 401(k) package** with:

| Check | QA baseline (Jan 2027 WithData) | PRO expectation |
| --- | --- | --- |
| Page count | **94** pages (was 92 in Sept 2026 band) | **94** |
| Brochure cover (~p.42) | **January 4, 2027** interim ADV | Same date band |
| Item 2 (~p.43) | FSA incentive disclosure + updated Analytics interim | Same wording band as release PDF |
| History (~p.44+) | Sept 18, 2026 brochure update section | Present on release layout |
| RCMA Application (~p.3–4) | Six merge fields populated | Your PRO business / EIN / fiduciary |
| Signature block | `[[SertifiSStamp_1]]` on unsigned stub | **Signed** sponsor block + date on PRO |

QA already **Pass (PDF-only)** against `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf`. PRO checkout proves the **live pipeline** still emits that document family after promote.

## Day-of pack (open in order)

| # | Document | Purpose |
| --- | --- | --- |
| 1 | **`MANUAL-STEPS-PROD-BAML-RCMA-E2E.md`** | End-to-end PRO clicks: portal → OTP → business → DocuSign → mail / download |
| 2 | **`PDF-VERIFICATION-PRO-CHECKLIST.md`** | What to eyeball on the Combined / RCMA PDF (and what to send the agent) |
| 3 | **`908357-BAML-RCMA-PDF-QA-Report.html`** → tab **ROLL TO PRO** | Checklist + QA reference crops |
| 4 | `reference/FIELD-MAPPING-RETEST.md` | Six field names for spot-check |
| 5 | `evidence/pdf-pages/AFTER_p*.png` | QA reference images (not PRO secrets) |

Drop PRO artifacts here (no `token=` in filenames):

`evidence/PRO-checkout/`

Suggested names:

- `PRO-908357-BAML-IK-Combined.pdf` (DocuSign download or Completed Docs attachment)
- `PRO-908357-dashboard.png` (optional — plan / client # if visible)

## PRO test data (single E2E case — BAML IK)

Use **fresh** synthetic data; do **not** reuse QA ledger EINs (`72-889…`).

| Field | Value |
| --- | --- |
| **Label** | `PRO 908357 BAML IK 0103` (business legal / display) |
| **Entry** | `https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik` |
| **Street** | `10 Fake Drive` |
| **City / ST / ZIP** | `Boston` · `Massachusetts` · `02110` |
| **EIN** | `12-9990103` (unique for this run) |
| **Sponsor SSN** | `900-99-0103` (synthetic; chat only if needed) |
| **Email** | `swapnil.patil@ascensus.com` |
| **Phone** | SMS-capable number you control for dual OTP |
| **NAICS** | `541810` |
| **Entity** | LLC |
| **Established** | e.g. `01/15/2018` |
| **Tax year end** | `12/31` |
| **Transfer existing IK** | **No** |
| **Prior non-IRA plan** | **No** |
| **Banking** | Prefer PRO-safe blanks; if blocked, follow ops / `PROD-TEST-DATA-STANDARD.md` |

Atlas for screen order: `knowledge/onboarding-kb/doe/group2/FIELDS-BAML-IK.md` (QA host names → swap to **secure.ascensus.com** / **retsupport.unqork.io**).

## Flow scope (what “E2E” means here)

Group **2** BAML **Individual(k)** is **sponsor-led** (no G2.2 Sales Portal advisor spine):

1. **Invitation / entry** — PRO BAML portal initialize → Merrill-themed landing → **Get started**
2. **Disclosure** — Open IK Plan Disclosure PDF (CRS) → acknowledge → continue
3. **Dual OTP** — Email + phone (Authenticator / SMS as PRO requires)
4. **Business + plan + funding** — Through **Review** → **Almost Done** → **Employer Acknowledgement**
5. **DocuSign** — Envelope with RCMA package → every **Sign Here** → **Finish** → return with `event=signing_complete`
6. **Artifacts** — **Completed Docs** / plan-doc mail **and/or** DocuSign **Download Combined PDF**
7. **PDF verify** — Use `PDF-VERIFICATION-PRO-CHECKLIST.md`; save PDF under `evidence/PRO-checkout/` or send in chat for agent Pass/Fail

## Cue for agent after PRO

> **908357 PRO PDF ready** — validate `evidence/PRO-checkout/PRO-908357-BAML-IK-Combined.pdf`

Agent will: PdfPig / visual compare brochure pages against Jan 2027 release expectations, update report **ROLL TO PRO** matrix, draft `909061-tfs-comment.html` (you paste to TFS).

## Cleanup

After checkout, send **client / plan numbers** to Ops for PRO inactivation (Rebecca Wichner process) per `products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md`.

## Links

| Item | URL |
| --- | --- |
| PRO BAML IK portal | https://secure.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik |
| PRO Unqork host | `retsupport.unqork.io` (no `-qa` / `-qax`) |
| Outlook | https://outlook.cloud.microsoft/mail/inbox |
| Prior RCMA rollout | [850005](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/850005) |