# RAV-IST-C23-01 — IST CC23 Startup Custom — fund lineup and models

| Field | Value |
| --- | --- |
| **Suite (local)** | `04-ist-advisor-app` |
| **TFS case id** | _pending_ |
| **Command center** | **23** — Ascensus · Advisor Sold · Fee Based · all **Custom** experiences |
| **Screens** | [REGRESSION-SCREENS.md](../../../../products/ist/Docs/REGRESSION-SCREENS.md) rows 1–9 |
| **Stop** | Before **Submit** on Review |
| **Last run** | _not run_ |

## Reference screenshots

![IST landing — QA reference](../_shared/reference-screens/ist/ist-cc23-landing-reference.png)

![Fund lineup — QA reference](../_shared/reference-screens/ist/ist-fund-lineup-reference.png)

## Create investment (QA)

Use Swagger `POST /investments` or partner dashboard with payload shaped like:

```json
{
  "commandCenterCode": 23,
  "fundListExperience": "Custom",
  "modelExperience": "Custom",
  "planDefaultExperience": "Custom",
  "planElectionExperienceFFR": "Custom",
  "planElectionExperienceAFCA": "Custom"
}
```

Business name example: `QA SWP {MMDD} IST C23 Startup` — full table in [_shared/TEST-DATA-EXAMPLES.md](../_shared/TEST-DATA-EXAMPLES.md).

Open Unqork (replace `{guid}`):

`https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId={guid}&userRole=Advisor`

**Never** commit portal links with `token=`.

## Test data — funds

| Ticker | Use |
| --- | --- |
| VFIAX | Fund 1 / default candidate |
| VTSAX | Fund 2 |
| VBTLX | Fund 3 |

## Steps

1. **Action:** Open advisor IST link; wait for **landing** (`landingpage`).  
   **Expected:** Landing loads; layout similar to reference image.

2. **Action:** **Investment lineup setup** → start with **blank** fund list (`investmentlineupsetup`).  
   **Expected:** Prompt to build custom list.

3. **Action:** Add **≥3** funds on open-architecture lineup (`istfundlineupopenarc`).  
   **Expected:** Tickers/names visible; table headers OK.

4. **Action:** Models question → **Yes**; build models totaling **100%** on grid.  
   **Expected:** Save and continue enabled when totals valid.

5. **Action:** Complete plan default (initial pass) and **forfeiture / AFCA** custom screens through **Save favorite** (No or Save per test).  
   **Expected:** Reach **Review** route or stop before if timeboxed — **do not Submit**.

## Pass criteria

CC23 Custom path from landing through models/forfeiture without blockers.