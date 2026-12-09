# DOE overview

DOE creates the plan record: advisor start → ARK plan id → sponsor invite / OTP → business details → DocuSign → installation / Welcome mail.

```mermaid
flowchart LR
  A[Advisor start] --> B[InitializePlanDesign]
  B --> C[Sponsor invite + OTP]
  C --> D[Business / EIN / owners]
  D --> E[PAS docs + DocuSign]
  E --> F[Installation + Cliff + Welcome]
```

## Groups

| Group | Entry | Welcome mail | Notes |
| --- | --- | --- | --- |
| Group 1 | Public partner landings on Unqork | Template B | Unique EIN; partner-specific contribution wording |
| Group 2 | BAML secure-qa / ShareBuilder partner-site | Confirm per product | CommandState sagas |
| Group 2.2 | Sales Portal → Dynamic:Ascensus | Template A | Plan id on `Onboarding.PlanId`; advisor fee DocuSign before sponsor |

```mermaid
flowchart TB
  G1[Group 1 partner URL] --> W1[Welcome B]
  G2[Group 2 BAML / ShareBuilder] --> W2[Partner welcome]
  G22[Group 2.2 Sales Portal] --> Adv[Advisor spine + fee DocuSign]
  Adv --> Sp[Sponsor mail + DocuSign]
  Sp --> W22[Welcome A]
```

## Atlas captures (2026-12-04 / 05)

| Group | Plan | Artifacts |
| --- | --- | --- |
| 1 Ascensus BF | **550728** Final · 4 docs | [group1/README](group1/README.md) screenshots 01–15 |
| 1 Ascensus Daily FB | **550734** Final · 7 docs | [FIELDS-ASCENSUS-DAILY-FB](group1/FIELDS-ASCENSUS-DAILY-FB.md) · screenshots 01–30 |
| 1 Ascensus Daily LC | **550735** Final · 5 docs | [FIELDS-ASCENSUS-DAILY-LC](group1/FIELDS-ASCENSUS-DAILY-LC.md) · screenshots 01–19 |
| 1 Victory | **550736** advisor done · sponsor pending | [FIELDS-VICTORY](group1/FIELDS-VICTORY.md) · screenshots 01–08 |
| 1 Other partners | Guided cards | [OTHER-PARTNERS](group1/OTHER-PARTNERS.md) |
| 2 BAML | **550729** | [FIELDS-BAML-IK](group2/FIELDS-BAML-IK.md) + screenshots 01–27 |
| 2 ShareBuilder | (redirect quirk) | [FIELDS-SHAREBUILDER](group2/FIELDS-SHAREBUILDER.md) |
| 2.2 | **550730** Not final | [FIELDS-IK-DAILY-FEE](group2.2/FIELDS-IK-DAILY-FEE.md) + screenshots 01–24 |

### G2.2 traps from the live walk

1. Dealer ZIP + phone required or advisor Review stays **InProgress**.
2. Dealer CRD ≠ Advisor CRD.
3. Asset-based fee uses percentage points (`.5` = 50 bps).
4. DocGen loader can stall near 98% — do not navigate away mid-prep.

## QA tools in this repo

- `products/doe/Open-QaApp.ps1 -List`
- `products/doe/Get-QaOtp.ps1` (chat only)
- `products/doe/Get-QaPlanStates.ps1`
- QA Hub → DOE Hub → Live SQL / QA Apps

## Sample data rule

Always pick unused synthetic people from `knowledge/team-ravens/02-doe-product/qa-tester-profile.md`. Never reuse an EIN that already exists in QA.
