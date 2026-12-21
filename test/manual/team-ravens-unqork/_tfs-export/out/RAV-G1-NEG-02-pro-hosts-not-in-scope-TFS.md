# RAV-G1-NEG-02 — Regression guard — PRO hosts out of scope (sanity)

| Field | Value |
| --- | --- |
| **Priority** | P0 sanity |
| **Type** | Sanity / policy |
| **Environment** | Ravens manual regression |

## Links (do not open in this suite)

| Host pattern | Why blocked |
| --- | --- |
| `https://retsupport.unqork.io/` | PRO Unqork |
| `https://secure.ascensus.com/` (no `-qa`) | PRO sponsor/login |
| `https://internal-api.ascensus.com/` | PRO API |

## QA targets (allowed)

| Area | Example |
| --- | --- |
| G1 Unqork QA | https://retsupport-qax.unqork.io/app/eapp-1737642567136 |
| G2 secure QA | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik |
| Onboarding API Swagger QA | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |

## Steps

1. Action: Review this case when onboarding a new tester to Ravens manual regression.  
   Expected: Tester understands PRO is manual-only by Swapnil; agents and automation must not open PRO.

2. Action: Confirm test plans and cases in plan 910112 use QA URLs only in steps and descriptions.  
   Expected: No PRO portal links in Team Ravens — Unqork manual regression cases.

3. Action: If a story requires PRO checkout, use a separate story pack — not this plan.  
   Expected: Scope stays QA.

## Pass criteria

Team uses QA hosts for execution of plan 910112.
