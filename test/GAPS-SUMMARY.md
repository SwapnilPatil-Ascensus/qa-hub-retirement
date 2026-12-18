# What we have vs what we do not (Ravens scope)

One-page truth for audits, onboarding, and the **8 Jan** manual-plan goal.

## What Ravens owns (Unqork QA)

| Product | Automation in git | TFS manual today | Gap |
| --- | --- | --- | --- |
| **G1** — 8 partner DOE | **~58** C# Playwright tests (`Tests/DOE`) | **0** Unqork steps | Need P0 landings + link to Playwright |
| **G2** BAML / ShareBuilder | **5** C# E2E tests + **~50+** JS specs (hard stops, DocuSign) | **0** | Manual IK/Group/portal smokes |
| **G2.2** Sales Portal | **13** JS **CoPilot** specs only (not in C# regression path) | Email note on sheet only | Manual 3 welcome-email cases |
| **IST advisor** Unqork | **None** in Onboarding or DCA advisor app | Story-by-story only | Standing CC23 manual suite |
| **IST data / ops API** | Plan **909465** (75 cases) + **754** API auto tests | White/Anitha domain | Ravens **reference**, do not own |

## What exists but is not Ravens Unqork

| Asset | Owner / use |
| --- | --- |
| TFS **647787** (100 API cases) | Onboarding API — OTP, CRD, EIN, records, brand, funds |
| `Onboarding.Api.AutomationTest` | Same layer as 647787 |
| `Onboarding.Workflow.Api` + plan **658093** | Workflow middleware |
| Plan **656891** Setup.Plan | ARK/PAS — 126+ suites |
| `DCA` Partner Dashboard E2E (**108** tests) | MFE dashboards; **IST grid** ≠ advisor Unqork |
| `Onboarding.Experience` | Group 3 / Sales Bridge APIs — Team White |
| Plan **691007** Onboarding.UX | Empty |

## Spreadsheet traps (fix in conversation, not in TFS)

1. **“Complete test suite for DOE Apps” → 647787 / 836144** — that suite is **17 OTP API cases**, not full DOE UI.
2. **White “Onboarding Portal and DOE UI”** — same OTP suite; real G1 UI is **Playwright in Onboarding git**.
3. **“IST endpoints” → 909465** — correct for **API**; advisor investment UI is still **manual** (+ QA Hub IST packs).

## Official automation “drivers” for Ravens

1. **C# Playwright + NUnit** in `Onboarding` — **Friday sheet official** for G1/G2.
2. **JS Playwright** in `Onboarding.AutomationTest` — **supplement** (hard stops, CoPilot/G2.2 ideas).
3. **TeamCity** runs `dotnet test`; local needs Playwright browser install + QA/VPN.

## Next moves

See **[ACTION-PLAN.md](ACTION-PLAN.md)** — Phase 1 team meeting → file manual TFS plan → P0 cases → optional Playwright expansion.

Index: **[test/README.md](README.md)**.