---
name: onboarding-kb
description: >-
  Builds and maintains the picture-first Onboarding Knowledge Base under
  knowledge/onboarding-kb for IST and DOE (G1/G2/G2.2) inside QA Hub. Use when
  documenting screens, reusable IST links, weekend reading pages, or harvesting
  Team White / Team Ravens notes. QA only.
---

# Onboarding KB

## Where
`knowledge/onboarding-kb/` — weekend home is `INDEX.md`. Progress in `SESSION-LOG.md`.

## IST
1. Seed/reuse links via QA Hub Create & Links (tokens stay in gitignored runs.json).
2. Walk screens; stop before Submit on Review.
3. Update `ist/screens/`, `ist/flows/`, `ist/REUSABLE-LINK-BANK.md`.

## DOE
1. `Open-QaApp.ps1`; ledger every plan in `products/doe/Docs/PLAN-LEDGER.md`.
2. OTP via `Get-QaOtp.ps1` — chat only.
3. Screenshots under `doe/group1|group2|group2.2/screenshots/`.
4. Unique EIN; mark used in qa-tester-profile.md.

## Site
Hub nav **Onboarding KB (weekend)** → `#/view/kb/onboarding-kb/INDEX.md` (mermaid + images). Prefer Edge Read Aloud for voice.
