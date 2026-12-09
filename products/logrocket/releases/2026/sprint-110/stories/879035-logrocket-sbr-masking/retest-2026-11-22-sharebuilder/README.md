# ShareBuilder LogRocket retest — 2026-11-22

Story **879035** · Task **887607** (Group 2 ShareBuilder portion). QA only. Do not update TFS.

## Combinations under test

| Id | Combination | Status |
| --- | --- | --- |
| **SB-A** | SoloK Plus · 2 owners · LLC · startup (no transfer) · successor designated · Balanced model | **Pass** (sensitive fields). Feedback cleartext = observation only. |
| **SB-B** | SoloK Plus · Sole Prop · **transfer = Yes** (Traditional IRA) · 2 owners (self+spouse) · spouse as successor · Balanced model | **Pass**. Feedback observation only. |
| **SB-C** | Additional participant (**spouse**) | **Covered in SB-B** (Alex SoleHarbor spouse + successor). |
| **SB-D** | Group (`/Company/WithEmployees`) · Safe Harbor · trustee + limited trustee · employee · loans Yes | **Pass**. Feedback observation only. |

### Path note (sole / loans)

- True **1-owner** SoloK quote lands on **Solo 401(k) Saver** (not Ascensus / no LogRocket on Ascensus Unqork).
- Ascensus-linked SoloK **Plus** for sole-style business requires **2+ owners** (self+spouse) and/or the transfer/Plus pricing path used in SB-B.
- Homepage “loans” copy is not a separate quote-funnel control on portal-p1; Group plan options include loans Yes (SB-D).

## Verdict rule (Paul / team)

- **Overall Pass** when typed SSN, DOB, EIN, NAICS, bank, address, successor PII are masked / hatched / blank in LogRocket.
- Feedback **Additional Comments** cleartext is an **observation** (same as G1/BAML). It does **not** fail the combo. Paul: acceptable / low concern.

## Entry path

- Real QA: `https://portal-p1.sharebuilder401k.com/` (SoloK Plus / WithEmployees).
- Simulator `partner-site` is **struck through / dead** — do not use.
- LogRocket project: `smallbusinessonboarding-qa` only.

## Deliverables

Open `deliverables/README.md`.

## Evidence

| Folder | Combo |
| --- | --- |
| `evidence/Group2-ShareBuilder-SoloPlus-LLC-Cove/` | SoloK Plus LLC (plan 542647) |
| `evidence/Group2-ShareBuilder-SoloPlus-SoleProp-Transfer/` | Sole Prop transfer + spouse (542648) |
| `evidence/Group2-ShareBuilder-Group-WithEmployees/` | Group WithEmployees (542649) |

Meeting pack (legend + stand-up + coverage): `../meeting-2026-11-23/`
