---
name: doe-qa
description: >-
  Runs and reads the Digital Onboarding Experience (DOE) in QA for Swapnil Patil
  inside QA Hub (products/doe/): Group 1 partner onboarding, Group 2 BAML and
  ShareBuilder, Group 2.2 Sales Portal, sponsor sign-in, DocuSign demo, Welcome
  mail, and Msvc_Onboarding SQL database. QA only. Never update TFS or open PRO.
---

# DOE QA (QA Hub)

Read these first in `C:\Development\workspace\qa-hub`:
1. `products/doe/Docs/STATE-OF-WORK.md`
2. `products/doe/Docs/PLAN-LEDGER.md` (`.\products\doe\Get-QaPlanStates.ps1 -SinceHours 24`)
3. `docs/ACCESS-AND-LOGINS.md`
4. `knowledge/team-ravens/02-doe-product/10-group1-onboarding-flow.md`
5. `knowledge/team-ravens/02-doe-product/qa-tester-profile.md` (pick unused synthetic data; unique EIN in QA!)

## Where each product starts
`.\products\doe\Open-QaApp.ps1 -List` prints the full URL table (`products/doe/qa-links.md`).
- **Group 1:** `retsupport-qax.unqork.io/app/eapp-1737642567136?partner=...&product=...` (`AmeripriseBalFwdIk`, `JPMorganBalFwdIk`, `PershingBalFwdIk`, `AscensusBalFwdIk`, `StateFarmDailyIk`, etc.)
- **Group 2:** `secure-qa.ascensus.com/onboarding/portal/baml/initialize` (BAML), `retsupport-qax.unqork.io/app/partner-site` (ShareBuilder — pick SoloK Plus).
- **Group 2.2:** Sales Portal QA -> `Dynamic:Ascensus`.

## Angular Form & DocuSign Rules
- Use `browser_type` one field at a time (setting `.value` via JS does not bind Angular).
- Phone masks format on blur; EIN uses `XX-XXXXXXX`; synthetic SSN uses `900` area (never real SSNs, never saved to files).
- DocuSign (`apps-d.docusign.com`): click every "Required - Sign Here" button, then Finish -> "Ready to Finish?" -> Finish -> return to Unqork `event=signing_complete`.

## Mail Templates
- **Group 1:** Template B (`Welcome to your Individual(k) plan`, `Dear {name}`, fax `218-855-6010`, names partner, no Next Steps).
- **Group 2.2:** Template A (`Welcome to your Ascensus Individual(k) Plan`, Next Steps with Fort Washington addresses, no fax).

## Read-Only SQL (`RDRE1-QDBBEC02,5100` `Msvc_Onboarding`)
- `.\products\doe\Get-QaSql.ps1 -Action Ping`
- `.\products\doe\Get-QaSql.ps1 -Action Onboarding -OnboardingId <guid>`
- `.\products\doe\Get-QaPlanStates.ps1` (run at start & end of every session)
- `.\products\doe\Get-QaOtp.ps1` (display in chat only; never save to file)

## When Finishing
1. Refresh `products/doe/Docs/PLAN-LEDGER.md` with `Get-QaPlanStates.ps1`.
2. Update `products/doe/Docs/STATE-OF-WORK.md`.
3. Add synthetic test data used to `knowledge/team-ravens/02-doe-product/qa-tester-profile.md`.
4. Draft ADO comment in the story folder; never touch TFS.
