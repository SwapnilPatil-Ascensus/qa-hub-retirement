# Analysis — 895865 / QA task 901235

Pulled read-only 2026-12-07. Sprint 112. QA only.

## Story intent

Founding employees hired on the business’s first day were rejected because validation treated **equal** hire and establishment dates as an error (`H <= E`). Product wants **equal allowed**; only **before** is rejected (`H < E`).

## Product confirmation

| Signal | Value |
| --- | --- |
| Parent PBI | **809070 Group 2.2** |
| Story title | “… (all products)” |
| Acceptance criteria | Hire date **>=** establishment date allowed; **across all Group 2 and Group 2.2** products / group plans |
| Swapnil session scope | **New applications (Startup) only** — do not run Transfer for this pass |
| Dev Testing screenshots | `retsupport-devx.unqork.io` … `style=Ascensus` … `sponsor-plan-onboarding` / Employment information → **Group 2.2 Ascensus path** |

**QA primary:** Group 2.2 Sales Portal (`Dynamic:Ascensus`) Startup.  
**QA secondary (from AC):** Group 2 BAML and/or ShareBuilder Startup group / employee entry that uses the same DOH vs establishment check.

## Acceptance criteria → test mapping

| AC | How we prove it |
| --- | --- |
| Hire date >= establishment → allow | TC equal (H=E) and after (H>E) |
| Error only when before | TC before (H&lt;E) still shows exact message |
| All G2 / G2.2 (group plans) | At least one G2.2 Startup run + one G2 Startup run that hits Employment Information |
| New apps only (Swapnil) | Installation type **Startup** on every planned run |

## Prior related work (context, not retest of that bug)

Release notes reference **Bug 840868** — Group Plans / Employee Upload hire-date equal-to-establishment. This PBI extends / re-applies the same rule for the onboarding Employment Information path across G2 / G2.2.

## Teams confirmation (Erik / Ian)

Screenshot: `evidence/teams/03-teams-erik-ian-confirm-H-lt-E.png`

- Himanshu showed current formula: `IF(H<=E, "Date of hire cannot be before business establishment date.", "")`
- Erik: should be `H<E` — equal is allowed
- Ian: “Erik is correct”
- Himanshu confirmed

## Dev Testing evidence (task 901230, Done)

Comment (2026-12-04): “Now its allowing If the Date of Hire is Equals to the business Establishment date also”

| Shot | DOH | Establishment | UI |
| --- | --- | --- | --- |
| `evidence/dev-testing/01-*` | 12/01/2026 | 2026-12-02 | Red error shown |
| `evidence/dev-testing/02-*` | 12/02/2026 | 2026-12-02 | No hire-date error (equal allowed) |

Sample business in Dev shots (do **not** reuse in QA): Acme Corporation LLC, EIN `46-5324579`, channel Direct Sold. QA runs use a fresh ADDR + unique EIN from `qa-tester-profile.md`.

## Config / logic change (expected)

| Before | After |
| --- | --- |
| Error when `H <= E` | Error when `H < E` |
| Equal rejected | Equal accepted |

Message text stays: `Date of hire cannot be before business establishment date.`

## What QA will and will not do

**Will**

- Validate on Employment Information during **Startup** onboarding
- Confirm `businessEstablishmentDate` in submission/console matches the date used for comparison
- Log every new plan in `Docs/PLAN-LEDGER.md`
- Stop before Review Submit on G2.2 unless Swapnil says otherwise
- Draft `901235-tfs-comment.html` only (no TFS write)

**Will not**

- Open PRO hosts
- Run Transfer / existing-plan paths this pass
- Reuse Dev Acme EIN or reserved QA EINs
- Type passwords / store OTPs

## Open questions for Swapnil / Dev

1. Minimum product matrix for “all Group 2 and 2.2”: is **one G2.2 IK Startup + one G2.2 Essentials Group Startup + one G2 BAML Startup** enough, or must ShareBuilder also run?
2. Does employee **CSV / bulk upload** need a case this story, or only the Employment Information screen (Dev tested UI)?
3. Confirm QA Promotion **901232** landed the Unqork change on `retsupport-qax` / Sales Portal QA (Dev shots were **devx**).
