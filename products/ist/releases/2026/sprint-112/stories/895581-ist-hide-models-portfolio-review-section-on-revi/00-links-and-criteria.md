# 895581 — Links and criteria

Story: [895581](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895581)  
QA task: [904493](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/904493)  
Sprint 112 · QA only · Submit not clicked · PDF out of scope unless asked

## What this is

On ML plans where models are skipped (`skipModelsCustomML`), the **entire Model Portfolios section** on Review must be **hidden** — not only the Edit button (that was story 893804). When models are allowed (CC 160 Transfer with estimated assets ≥ $1M), the section must still show.

## Acceptance criteria

| # | Criterion | Source |
| --- | --- | --- |
| AC1 | CC 160 Startup: Model Portfolios section is absent on Review (not present with Edit removed only). | Task 904493 |
| AC2 | CC 160 Transfer with assets under $1M: Model Portfolios section is absent on Review. | Task 904493 |
| AC3 | CC 160 Transfer with assets ≥ $1M: Model Portfolios section is present on Review. | Task 904493 |
| AC4 | When the section is skipped, Models steps are not offered earlier in the flow (consistent with skip). | Story + prior 893804 |

Out of scope for this pass: Download a copy PDF, Submit, Production, favorites exception (899984) unless it blocks Review.

## How to create scenarios

1. QA Hub / IST Studio running.
2. Payloads: `Docs/scenarios/payloads/H1.json`, `H3.json`, `H4.json` (CC 160 ML 3(21) Merrill Lynch).
3. Create: `.\scripts\New-ScenarioLinks.ps1` keys H1,H3,H4 (or POST via QA API with unique `salesProposalId`). Transfer needs `planType` = `401(k)`.
4. One IST tab. Stop before Submit.

## Investments for this pass

| Walk | Key | CC | Install | Assets | Expect section | Proposal | Investment | Business |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A hide | H1 | 160 | Startup | 500,000 | Hidden | 261214133039 | c1401838-1fa5-456f-a79f-75ddf7a973cf | QA 895581 H1 261214133039 |
| B hide | H3 | 160 | Transfer | 500,000 | Hidden | 261214133043 | bc55f86a-6541-4f4f-ab51-4d7a40fe8821 | QA 895581 H3 261214133043 |
| C show | H4 | 160 | Transfer | 2,000,000 | Shown | 261214133047 | 02a4f542-2fe6-4ed1-8e27-14f36a8d439b | QA 895581 H4 261214133047 |

## Test cases

| Case | Walk | What to check | AC | Result |
| --- | --- | --- | --- | --- |
| TC-895581-001 | A | Startup 500k Review: no Model Portfolios section | AC1, AC4 | Pass |
| TC-895581-002 | B | Transfer 500k Review: no Model Portfolios section | AC2, AC4 | Pass |
| TC-895581-003 | C | Transfer 2M Review: Model Portfolios section present | AC3 | Pass |

## Related tasks

| Id | State | Role |
| --- | --- | --- |
| 895615 | Done | Development |
| 895616 | Done | Promote to Dev 2 and QA |
| 895617 | Done | Prior QA Review |
| 895618 | To Do | Add to Promotion List |
| 899984 | Done | Favorites exception when ML models |
| 901362 | In Progress | Promote to QA |
| 904493 | To Do | This QA Review |
| 893804 | — | Prior: hide Edit only |
