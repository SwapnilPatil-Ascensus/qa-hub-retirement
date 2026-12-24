# PRO manual steps — BAML IK + RCMA PDF (908357)

**Swapnil only.** Stop for SSO, Authenticator, or Merrill login prompts. Never put `token=`, OTP, or real SSNs in repo files.

**Target:** One **signed** BAML Individual(k) plan proving **January 4, 2027** RCMA brochure ships in PRO on/after **2027-01-03**.

## Before you start

- [ ] Confirm promote completed (Teams / TrakIT note for 908357 / RCMA).
- [ ] Host check: address bar shows **`secure.ascensus.com`** and later **`retsupport.unqork.io`** — **not** `-qa` or `-qax`.
- [ ] Test data from `ROLL-TO-PRO-2027-01-03.md` (`PRO 908357 BAML IK 0103`, EIN `12-9990103`).
- [ ] Empty folder: `evidence/PRO-checkout/`.
- [ ] Phone ready for **email + SMS** OTP.

## Step table

| Step | Page / gate | What you do | Expected | Screenshot |
| --- | --- | --- | --- | --- |
| 1 | PRO BAML IK entry | Open portal link (`plandesigntype=ik`) | Merrill-themed landing; onboarding starts | `01-landing.png` |
| 2 | IK disclosure | Open **Individual (k) Plan Disclosure** PDF link | PDF opens (CRS host) | `02-disclosure-pdf.png` |
| 3 | Disclosure ack | Check acknowledge → **Continue** | Advances only after PDF opened | `03-disclosure-ack.png` |
| 4 | Email OTP | Enter code from inbox | 6-digit boxes accept | `04-email-otp.png` (mask code) |
| 5 | Phone OTP | Text or Call me → enter code | Phone verified | `05-phone-otp.png` |
| 6 | Referral | Choose referral source | Continues | `06-referral.png` |
| 7 | Before you start | Authorized-signer style checkbox | Continues | `07-before-start.png` |
| 8 | Business information | Legal name **`PRO 908357 BAML IK 0103`**, address Boston, EIN **`12-9990103`**, email/phone | Saves without duplicate-EIN hard stop | `08-business.png` |
| 9 | Transfer / prior plan | Transfer **No**, prior non-IRA **No** | Plan details | `09-transfer.png` |
| 10 | Plan details | Defaults (eligibility 21 / 12 mo, fund lineup read-only) | Funding | `10-plan-details.png` |
| 11 | Banking | Fee (+ contribution if prompted); same-bank path if offered | Review | `11-banking.png` (mask account) |
| 12 | Review | Expand Business / Plan / Funding | Values match step 8 | `12-review.png` |
| 13 | Almost Done | **Let's do it** | Employer acknowledgement | `13-almost-done.png` |
| 14 | Employer ack | Checkbox + **Continue** | “Preparing documents” loader | `14-emp-ack.png` |
| 15 | Loader | Wait (can be 1–3 min) | DocuSign opens (`apps.docusign.com` in PRO) | `15-loader.png` |
| 16 | DocuSign | **Download** Combined PDF first (if offered) → all **Sign Here** → **Finish** | `signing_complete` return; You're all set / hang tight | `16-docusign.png` |
| 17 | Mail | Outlook: **Completed Docs** / plan package mail | PDF attached or link | `17-completed-docs-mail.png` |
| 18 | PDF file | Save as `evidence/PRO-checkout/PRO-908357-BAML-IK-Combined.pdf` | File opens; ~**94** pages | — |

## DocuSign tips (PRO)

- Use **More Actions → Download Combined PDF** before or right after signing (same envelope).
- If browser viewer breaks, open downloaded PDF locally — that file is the **source of truth** for 908357.
- Every required tab must be signed or **Finish** stays blocked.

## After signing — PDF checks (quick)

Use full list in **`PDF-VERIFICATION-PRO-CHECKLIST.md`**. Minimum on PRO Combined PDF:

1. **Page count** ≈ **94** (not 92).
2. **~Page 42** — brochure effective **January 4, 2027**.
3. **~Page 43** — Item 2 shows **FSA** / updated **Analytics** interim (not old Support Fees-only interim).
4. **Pages 3–4** — `PRO 908357 BAML IK 0103`, Boston address, EIN **12-9990103**, fiduciary name you entered.
5. **Signature** — signed sponsor block (not `[[SertifiSStamp_1]]` placeholder).

## If something fails

| Symptom | Likely | Action |
| --- | --- | --- |
| Duplicate EIN | EIN reused in PRO | New EIN (`xx-9990104`) and new business suffix |
| Disclosure Continue disabled | PDF not opened | Open CRS PDF in new tab, return, acknowledge |
| Loader stuck >5 min | PAS / envelope | Note time + onboarding id if visible; do not refresh blindly |
| 92-page PDF / Sept 2026 brochure | Promote miss | Stop; capture PDF + tell release lead |
| Wrong merge fields | Data entry | Re-run with checklist screenshots |

## Handoff

Message agent: **908357 PRO PDF ready** + path or attach PDF in chat. Agent updates HTML report and TFS draft; you paste TFS comment and close **909061** when satisfied.