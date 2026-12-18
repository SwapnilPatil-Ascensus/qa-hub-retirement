# Ravens end-to-end test flow (who tests what)

```mermaid
flowchart TB
  subgraph ravens [Team Ravens QA]
    G1[DOE Group 1 Unqork]
    G2[DOE Group 2 BAML and SB Unqork]
    G22[DOE Group 2.2 Sales Portal]
    ISTu[IST advisor Unqork app]
  end

  subgraph auto_ui [UI automation today]
    PW1[C# Playwright G1 and G2]
    PWjs[JS Playwright optional corpus]
  end

  subgraph white_api [Team White API and MFE]
    API[Onboarding API plan 647787]
    ISTapi[IST API plan 909465]
    MFE[DCA Partner Dashboard E2E]
    ARK[Setup.Plan plan 656891]
  end

  G1 --> PW1
  G2 --> PW1
  G22 --> Manual22[Manual email checks]
  ISTu --> ManualIST[Story manual plus new TFS plan]

  PW1 -.-> ManualMirror[Manual smoke twins in TFS]
  Manual22 --> ManualMirror
  ManualIST --> ManualMirror

  API --> Consumers[Ravens consumes APIs]
  ISTapi --> Consumers
  MFE -.-> NotAdvisorIST[Not advisor IST app]
```

## Environments

| Layer | QA |
| --- | --- |
| Unqork | `retsupport-qax` |
| Portal SSO | `secure-qa.ascensus.com` |
| Onboarding API | `internal-api-qa.ascensus.com` |

PRO: Swapnil manual only on release day — out of automation and out of new manual plan defaults.

## Execution order (when QA is up)

1. Smoke manual or green Playwright on G1 one partner + G2 BAML IK portal link.  
2. Story-driven IST (create investment → portal link → stop before Submit).  
3. API suites: White/CI; Ravens reference for data setup only.  
4. G2.2: generate portal path → verify mailbox.

## Documentation pipeline

1. **Research** (this `test/` folder) — done for inventory.  
2. **Manual** — file TFS plan after Anitha/Emanuel agree ([draft](../../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md)).  
3. **Automation** — map Playwright twins; add G2.2 / IST when manual cases stable.