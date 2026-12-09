# Test plan — 895865 (DOH vs business establishment date)

Sprint 112. QA only. Do not update TFS. Comment draft: `901235-tfs-comment.html`.  
**Installation type: Startup (new applications) only.**

## In scope

| Track | Entry | What to hit |
| --- | --- | --- |
| **G2.2-A** | Sales Portal QA → Individual(k) / Ascensus / Startup (Daily Fee Based or Balance Forward — pick one available) | Business establishment date on business info → Employment Information → Date of hire |
| **G2.2-B** | Sales Portal QA → Group Plan / Ascensus / Startup (Essentials Group; not Raymond James unless needed) | Same DOH vs establishment check on employee/owner employment screen |
| **G2-A** | BAML QA initialize **or** ShareBuilder SoloK Plus Startup | Same validation if Employment Information uses `participantDOH` / `businessEstablishmentDate` |

Primary pass/fail is the **Employment Information** Date of hire rule. Full E2E to Welcome is optional once the three boundary checks pass on that screen; prefer at least one G2.2 Startup plan through Continue past Employment Information with H = E.

## Out of scope (this pass)

- Transfer / existing plan Yes
- Group 1 partners
- PRO / prod checkout
- LogRocket
- Employee bulk upload CSV (unless Swapnil adds it)
- Clicking Submit on G2.2 Review without Swapnil’s go-ahead

## Pass criteria

1. **H = E** — no hire-date error; user can continue (or leave the field without that red message).
2. **H = E − 1 day** — exact message `Date of hire cannot be before business establishment date.`
3. **H = E + 1 day** — no hire-date error.
4. Console / submission `businessEstablishmentDate` matches the business date used for the comparison (ISO or UI date — same calendar day as E).
5. Behavior holds on at least **one Group 2.2 Startup** path; AC coverage for Group 2 Startup as time allows.

## Runs (planned)

| Run | Product | Establishment (E) | Cases |
| --- | --- | --- | --- |
| G22-IK-01 | G2.2 Individual(k) Startup | Fixed known date (e.g. 12/02/2026 or ADDR run date) | H&lt;E, H=E, H&gt;E |
| G22-GRP-01 | G2.2 Essentials Group Startup | Same pattern | H=E required; H&lt;E smoke |
| G2-BAML-01 | G2 BAML Startup (if time) | Same pattern | H=E + H&lt;E |

Use a **new ADDR + unique EIN** from `knowledge/team-ravens/02-doe-product/qa-tester-profile.md`. Do not reuse Dev Acme `46-5324579` or reserved atlas EINs.

## Verdict key

| Result | Meaning |
| --- | --- |
| Pass | H=E and H&gt;E allow; H&lt;E blocks with correct message on the product under test |
| Fail | Equal still blocked, wrong message, or H&lt;E does not block |
| Blocked | SSO / Unqork login / QA promotion missing |
| Not run | Planned, not executed |

## Evidence

Screenshots under `evidence/qa-runs/<run>/` (no tokens in URL bars if possible; crop `token=`). Refresh `Docs/PLAN-LEDGER.md` when a plan id appears.
