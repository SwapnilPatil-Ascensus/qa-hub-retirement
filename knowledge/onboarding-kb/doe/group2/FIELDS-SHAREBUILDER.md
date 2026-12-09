# ShareBuilder Purchase Site Simulator — field atlas (QA)

Host: `https://retsupport-qax.unqork.io/app/partner-site` → `#/workflow/partner-site/purchase`

Purpose: QA stand-in for real ShareBuilder purchase payload. After a good Submit, **Partner Redirect URL** should open the Ascensus onboarding (SoloK Plus). Real SB site tip: pick **SoloK Plus** (loans / multiple owners); credit-card prompt = wrong product.

```mermaid
flowchart LR
  Sim[partner-site form] --> Submit[Submit Purchase]
  Submit --> Success[Success toast]
  Success --> Redirect[Partner Redirect URL]
  Redirect --> Onboard[Unqork / secure-qa onboarding]
```

## Live attempt — 2026-12-04 evening

| Field | Value |
| --- | --- |
| Submission | `6b134ecc0c394d7443216d95` |
| Contact | Swapnil Patil · swapnil.patil@ascensus.com · 7143074266 |
| Business | QA KB ShareBuilder Studio |
| EIN | `72-8891303` |
| Address | 900 Share Way · Harrisburg PA 17110 |
| Plan design | **Individual(k) Plan** |
| Transfer | No |
| Safe Harbor | No |
| Bank | `011000138` / `333555222` / Checking |
| Model | Growth |
| Profit sharing | Salary Proportionate (ProRata) |
| Auto funding | No · $0 |
| Result | **Success!** toast; **Partner Redirect URL stayed empty** (module execute echoed request only). Sponsor spine not entered this run — skip/retry later. |

Screenshot: `screenshots/30-sharebuilder-purchase-form.png`

## Fields (Unqork ids)

| Id | UI |
| --- | --- |
| `planContactFirstName` / `LastName` / `EmailAddress` / `PhoneNumber` | Contact |
| `businessEIN` / `businessName` | Business |
| `businessAddressLine1` / `City` / `ZipCode` | Address |
| `businessAddressState` | ui-select (set Angular model e.g. `PA`) |
| `planDesignType` | Group Plan · Individual(k) Plan |
| `existingPlan` | Yes/No transfer |
| `safeHarborContribution` | Yes/No |
| `achAccountABAFee` / `NumberFee` / `TypeFee` | Bank |
| `planDefaultElection` | Conservative / Balanced / Moderate / Growth |
| `automaticFundingCtbnAmt` / `automaticFundingElection` | Monthly $ + schedule Y/N |
| `profitSharingAllocationFormula` | SSI / ProRata / Age Weighted / New Comparability |
| `partnerAdminFeeDiscAmt` / `Pct` · `partnerSetupFeeDiscAmt` / `Pct` | Optional discounts |
| `partnerRedirectUrlDisplay` | Read-only result URL after purchase |

## Pitfalls

1. State is ui-select — click alone may not stick; set `ngModel` / `input.model` to `PA`.
2. Radio inputs are opacity 0 — click the **label** refs.
3. If Redirect URL empty after Success, do not invent a URL; log and retry or use a known good SB path later.
4. Never store the teamwhitedevelopers password in repo files.
