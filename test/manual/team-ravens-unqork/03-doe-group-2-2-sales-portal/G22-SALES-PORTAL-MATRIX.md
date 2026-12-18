# Sales Portal QA — combination matrix (Group 2.2)

**Environment:** `retsupport-qax` · Sales Portal module (Ascensus style). Sign in with team QA user.

**Portal URL:** https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74

## Cascade (order matters)

1. **Plan type** — Individual(k) · Group  
2. **Partner / product line** — Ascensus IK/Group variants (Essentials, Raymond James, Digital, etc. when Group)  
3. **Valuation** — Daily · Balance Forward (IK paths)  
4. **Channel** — Advisor Sold · Direct Sold  
5. **Compensation** (Advisor Sold only) — Fee Based · Level Commission  
6. **Installation** — Startup · Transfer  
7. **Business + advisor fields** → **Generate welcome email**

Changing any control can change **downstream screens**, fee forms, and **email Template A** copy.

## P0 email smokes (already filed)

| Case | Combination |
| --- | --- |
| RAV-G22-EMAIL-01 | IK · Startup (minimal) |
| RAV-G22-EMAIL-02 | Group · Startup |
| RAV-G22-EMAIL-03 | · Transfer |

## Combination cases (portal + advisor path)

| Case file | Plan | Valuation | Channel | Comp | Install | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| [RAV-G22-COMBO-01-ik-daily-adv-fb-startup](combos/RAV-G22-COMBO-01-ik-daily-adv-fb-startup.md) | IK | Daily | Advisor Sold | Fee Based | Startup | Atlas walk; dual OTP on advisor landing |
| [RAV-G22-COMBO-02-ik-daily-adv-fb-transfer](combos/RAV-G22-COMBO-02-ik-daily-adv-fb-transfer.md) | IK | Daily | Advisor Sold | Fee Based | Transfer | Transfer-specific email + sponsor questions |
| [RAV-G22-COMBO-03-ik-daily-adv-lc-startup](combos/RAV-G22-COMBO-03-ik-daily-adv-lc-startup.md) | IK | Daily | Advisor Sold | Level Commission | Startup | Level comp fee UI |
| [RAV-G22-COMBO-04-ik-bf-adv-fb-startup](combos/RAV-G22-COMBO-04-ik-bf-adv-fb-startup.md) | IK | Balance Forward | Advisor Sold | Fee Based | Startup | BF fee copy |
| [RAV-G22-COMBO-05-ik-daily-direct-startup](combos/RAV-G22-COMBO-05-ik-daily-direct-startup.md) | IK | Daily | Direct Sold | n/a | Startup | No advisor comp block |
| [RAV-G22-COMBO-06-grp-daily-adv-fb-startup](combos/RAV-G22-COMBO-06-grp-daily-adv-fb-startup.md) | Group | Daily | Advisor Sold | Fee Based | Startup | Essentials-style group |
| [RAV-G22-COMBO-07-grp-rj-adv-fb-startup](combos/RAV-G22-COMBO-07-grp-rj-adv-fb-startup.md) | Group | Daily | Advisor Sold | Fee Based | Startup | Raymond James variant |
| [RAV-G22-COMBO-08-grp-daily-adv-fb-transfer](combos/RAV-G22-COMBO-08-grp-daily-adv-fb-transfer.md) | Group | Daily | Advisor Sold | Fee Based | Transfer | Group transfer |

## QA status legend

| Status | Meaning |
| --- | --- |
| Draft | Steps written; not executed this sprint |
| Verified | Swapnil passed in QA on date in case header |
| Blocked | AuthServer / secure-qa / mail — note in case |

## Group 2 note

BAML / ShareBuilder **portal** cases (RAV-G2-*) are **blocked** when `secure-qa` AuthServer login fails. Sales Portal (2.2) uses Unqork employee login — usually separate.