# Automation test counts (cloned repos)

Rough counts from static scan of `[Test` / `[TestCase` / `.spec.js` files (2026-12-18).

| Repo / project | Count | Notes |
| --- | ---: | --- |
| `Onboarding.Api.AutomationTest` | **754** | NUnit — REST API, not Unqork |
| `Onboarding.UI.AutomationTest` — `Tests/DOE` | **~58** | G1 Unqork Playwright |
| `Onboarding.UI.DOE.Group2.EndToEnd` | **5** | G2 Unqork + portal |
| `Onboarding.AutomationTest` — `*.spec.js` | **72 files** | JS Playwright — BAML/SB, hard stops, DocuSign, **CoPilot (G2.2)** |
| `DCA.Partner.Dashboard.UI.EndToEndTests` | **108** | Partner / IST grid / Salesbridge MFE |
| `Onboarding.Workflow.Api.AutomationTest` | **6+** | Workflow sagas (`WorkflowsTests.cs`) |

TFS manual cases (API plans, not UI):

| Plan | Manual cases in TFS |
| --- | ---: |
| 647787 Onboarding API | **100** |
| 909465 IST (API) | **75** |

**Ravens Unqork manual cases in TFS today:** **0** (draft only in QA Hub).