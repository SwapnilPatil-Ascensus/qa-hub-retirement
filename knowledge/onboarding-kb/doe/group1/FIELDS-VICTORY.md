# Victory Individual(k) — field atlas (`AmundiDailyIk`)

QA atlas plan **550736**. Advisor spine complete 2026-12-04; **sponsor not started** (paused for PC shutdown, resumed 2026-12-07 for docs). Style URL may start as `amundi` and rewrite to `victory`.

| Field | Value |
| --- | --- |
| Plan | **550736** |
| Offering | `AmundiDailyIk` |
| Onboarding | `e4016ef0-473a-4401-a0a9-a13d745838d9` |
| Submission | `6b1365a60c394d744321875e` |
| Business (sponsor) | **QA KB Iris Cove Press** |
| Address | ADDR-21 · `980 Victory Way` · Harrisburg PA 17110 |
| EIN reserved | `72-8891320` (do not reuse) |
| DB (last) | `OpportunityCreatedInSalesforce` · 0 docs · Not final |
| Fees on landing | Setup `$125` · first participant `$150` · extra `$150` · asset `0%` |
| Welcome (expected) | Template **B** |

> Avoid the literal word **Victory** in the **business name** field. QA returned `Invalid business name` for `QA KB Victory Press`. Iris Cove (historical retest name) worked.

```mermaid
flowchart TB
  L[Landing style amundi→victory] --> F[Firm Information]
  F --> D[Dealer information]
  D --> C[Client business]
  C --> T{Existing IK transfer?}
  T -->|No Startup| FL[Fund list AOBLX + default]
  FL --> Fin[Finish → You're all set]
  Fin --> Mail[Sponsor start mail]
  Mail --> Sp[Sponsor spine · pending]
  Sp --> DS[DocuSign]
  DS --> W[Welcome Template B]
```

## Advisor path (done)

| Step | What we entered |
| --- | --- |
| Landing | Advisor CRD `6249274` · Swapnil Patil · `swapnil.patil@ascensus.com` |
| Firm | **QA KB Victory Advisors** · Branch `001` · Rep ID `1001` · CRD `6249274` · `980 Victory Way` · Harrisburg PA 17110 · `(714) 307-4266` |
| Dealer | CRD **`7310482`** (≠ advisor) · **QA KB Victory Dealer** · `981 Dealer Way` · Harrisburg PA 17110 · phone `(714) 307-4266` · field id `advisorDealerCRDNumber` (label “Dealer number”) |
| Client | Swapnil Patil · **QA KB Iris Cove Press** · ADDR-21 · same email/phone |
| Transfer | **No** → `existingPlan=no` · `installationType=Startup` |
| Fund list | Search mode **Ticker** · add **AOBLX** (Pioneer Balanced ESG A · Amundi US) · Default = AOBLX |
| Finish | **You're all set** (no advisor fee / DocuSign on this path — same pattern as Daily LC) |

## Angular / UI gotchas (Victory)

| Issue | Fix |
| --- | --- |
| State `ui-select` with bare `"PA"` | Select choice object `{label:'Pennsylvania',value:'PA'}` or force string after select; double-nested `value.value` breaks Continue |
| Dealer phone empty → `ng-invalid-required` | `setExternalSubmissionValue` / fill masked phone `(714) 307-4266` |
| Client Continue stuck with visible “required” | Clear `submission.validationErrors`; avoid business name containing `Victory` |
| Fund Add | `$select.activate()` + select fund object + emit `btnAdd` |

## Screenshots

Folder: `screenshots-victory/`

| # | File | Screen |
| --- | --- | --- |
| 01 | `01-landing.png` | Landing + fees |
| 02 | `02-firm-info.png` | Firm Information |
| 03 | `03-dealer-info.png` | Dealer information |
| 04 | `04-client-business.png` | Client business |
| 05 | `05-existing-plan.png` | Transfer Yes/No |
| 06 | `06-fund-list-empty.png` | Fund list empty |
| 07 | `07-fund-list-aoblx.png` | AOBLX + default + Finish |
| 08 | `08-advisor-all-set.png` | You're all set |

## Sponsor path (in progress — 2026-12-07)

| Step | Status |
| --- | --- |
| Sponsor mail | Found: `[EXTERNAL] Set-up your Individual(k) plan` Fri 12/4 **8:22 PM** (Victory) |
| Mimecast → QA Unqork | Opened (never store `authString` from URL) |
| Sponsor landing | Done · fees $125/$150/$150 · **I'm ready to get started** · shot `09` |
| Before you start | **No OTP** (same as Daily FB/LC) · shot `10` |
| Review business | Prefill OK (Iris Cove / ADDR-21) |
| Tell us more | EIN `72-8891320` · NAICS `541511` · est `01/01/2018` · type **LLC** · tax year **12/31** |
| Prior non-IRA plan | **No** |
| Next | Modal “Before you start” re-appeared after prior-plan Continue (sticky). Resume: dismiss/continue modal → taxes / participants / About you → funding ACH+Invoice → ack → DocuSign → Welcome B |

Screenshots added: `09-sponsor-landing.png`, `10-before-you-start.png`.

## Open QA landing

`.\products\doe\Open-QaApp.ps1 -Group 1 -App Victory`

**Do not reuse** onboarding `e4016ef0-…` if abandoned; start a new plan.

**Next in learn path →** [Other G1 partners](OTHER-PARTNERS.md) · [Group 1 home](README.md) · [LEARN.md](../../LEARN.md)
