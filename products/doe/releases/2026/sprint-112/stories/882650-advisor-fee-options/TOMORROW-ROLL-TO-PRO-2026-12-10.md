# 882650 — ROLL TO PRO day pack · **Thursday 2026-12-10**

**You run PRO.** Agent never opens PRO hosts. Pause today; resume tomorrow with this sheet + the HTML **ROLL TO PRO** tab.

| Item | Link / path |
| --- | --- |
| HTML report (open **ROLL TO PRO** tab) | [`882650-Advisor-Fee-Options-QA-Report.html`](./882650-Advisor-Fee-Options-QA-Report.html) |
| Word twin | [`882650-Advisor-Fee-Options-QA-Report.docx`](./882650-Advisor-Fee-Options-QA-Report.docx) |
| Page-by-page playbook | [`PRO-FEE-FORM-PAGE-STEPS.md`](./PRO-FEE-FORM-PAGE-STEPS.md) |
| Drop Combined PDFs here | [`evidence/PRO-checkout/`](./evidence/PRO-checkout/) |
| ADO story / task | [882650](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/882650) · [900867](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900867) |
| Paste draft (after Pass) | [`900867-tfs-comment.html`](./900867-tfs-comment.html) |
| Stories Home | `http://qahub.localhost` or `http://localhost:5090` → DOE → 882650 |

---

## PRO portal (Sales Portal — Group 2.2)

**Host must be `retsupport.unqork.io` (no `-qa` / `-qax`).** Stop if wrong host.

| | |
| --- | --- |
| **Open in PRO** | https://retsupport.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 |
| Outlook (OTP / start mail) | https://outlook.cloud.microsoft/mail/inbox |

---

## What you are proving (all three forms)

| Check | Pass | Fail |
| --- | --- | --- |
| Option 2 checkbox | **CHECKED** | unchecked while `%` filled |
| Annual rate | `0.5` / `0.50` | blank / wrong |
| Advisor's Firm EIN | **digits only** | blank **or** firm name in EIN field |
| Firm Name / CRD / Account | dealer name + advisor CRD + RIA account | blank |

**Critical:** Fee Collection → same-as-dealer → type EIN + Account → **Review must show EIN + account** before Continue.

**Scope:** Advisor flow only → DocuSign → **More Options → Download Combined PDF** → Finish. No sponsor Complete required.

**SIGN HERE / dates:** Jodi baseline OK — do not fail.

---

## Dec 10 test data (MMDD = `1210`) — do not reuse QA EINs

Shared person: `Swapnil` `Patil` · email `swapnil.patil@ascensus.com`  
OTP phone (SMS): prefer CRD phone `4435644600` (or `(714) 307-4266` if that receives SMS in PRO)  
Advisor CRD (fee-form proven): `6249274` · Dealer CRD (≠ advisor): `7310482` · Dealer name if blank: `QA River Dealer` · Address: `1 Test Drive`, Harrisburg PA `17110`

| Case | Sales Portal pick | Business name | Street | Firm EIN | Account |
| --- | --- | --- | --- | --- | --- |
| **1 IK** | Individual(k) · Daily · Advisor Sold · Fee Based · Startup | `PRO 882650 IK 1210` | `1 Fake Drive` | `27-9991210` | `99912101` |
| **2 GRP** | Group · Newport (or None) · Advisor Sold · Fee Based · Startup | `PRO 882650 GRP 1210` | `2 Fake Drive` | `36-9991210` | `99912102` |
| **3 RJ** | Group · Raymond James · Advisor Sold · Fee Based · Startup | `PRO 882650 RJ 1210` | `3 Fake Drive` | `45-9991210` | `99912103` |

Fee every case: **Asset-based 0.50%** · **Pro rata** · RIA **same as dealer** + type EIN + Account.

---

## Recreate path (same pages; only Sales Portal row changes)

1. PRO Sales Portal → pick Case row → Generate welcome email.  
2. Outlook start mail → Get started → email OTP → SMS OTP.  
3. Welcome → Continue ×2 → IRA **No** / never SIMPLE → Related Groups **No** / **No** / Non-union.  
4. Advisor Information → Dealer (CRD `7310482`) → Fund lineup Hybrid → **Fee Collection** (Opt2 + EIN bind).  
5. **Review Fee Collection** gate → client business minimum → Additional info **No** → Confirm.  
6. Let’s do it → DocuSign → **Download Combined PDF** → Sign → Finish.  
7. Save PDF as `PRO-882650-IK-Combined.pdf` / `-GRP-` / `-RJ-` under `evidence/PRO-checkout/`.

Full click detail: `PRO-FEE-FORM-PAGE-STEPS.md`.

---

## After each case / when all three are done

1. Tick the **ROLL TO PRO** checklist in the HTML (statuses save in the browser).  
2. Tell the agent: *“882650 PRO PDFs ready — validate evidence/PRO-checkout”* (or drop files in chat).  
3. **Agent will:** PdfPig / field-verify Opt2 + Firm EIN on each Combined PDF; update observations, ROLL TO PRO results, checklist notes, rebuild HTML+Word, refresh Stories Home; draft TFS close comment — **never** post to ADO.  
4. You paste TFS + mark task Done when agent says Pass.

---

## Known OBS (not blocking)

Firm Phone may show advisor CRD phone `4435644600` instead of dealer phone.

---

## Cleanup later

Write plan / client IDs from PRO. Ops cleanup email pattern: `Docs/PROD-TEST-DATA-STANDARD.md` (Rebecca Wichner).
