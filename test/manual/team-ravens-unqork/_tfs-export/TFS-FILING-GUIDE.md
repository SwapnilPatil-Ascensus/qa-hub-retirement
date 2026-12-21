# File manual cases in TFS

**Default automation:** After Swapnil approves, run:

```powershell
.\test\scripts\Export-AllTfsManualCases.ps1
.\test\scripts\Push-TfsManualRegression.ps1
```

That creates or reuses plan **Team Ravens — Unqork manual regression**, static suites, and all **36** test cases from `*-TFS.md` exports. Record: `_tfs-export/tfs-plan-record.json` (plan URL + work item ids).

Refresh steps/description after markdown edits (HTML tables, full URLs, IST reference images):

```powershell
.\test\scripts\Export-AllTfsManualCases.ps1
.\test\scripts\Push-TfsManualRegression.ps1 -Update -AttachScreens
.\test\scripts\Push-TfsManualRegression.ps1 -RenameSuites   # once, if suite titles still have 01/02 prefixes
```

**Manual paste** (if API blocked): use exports below in the ADO UI.

## 1. Open Test Plans

| Link | Use |
| --- | --- |
| [Test plans hub](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testManagement) | Browse plans |
| [Create / manage plans](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testManagement?_a=plans) | **New test plan** |

**Plan name:** `Team Ravens — Unqork manual regression`  
**Area:** Portfolio\Team Ravens (or as Emanuel directs)

## 2. Create static suites (match this tree)

```
Team Ravens — Unqork manual regression
├── DOE Group 1 — Landing and fees
├── DOE Group 1 — Advisor flow
├── DOE Group 1 — Sponsor flow
├── DOE Group 1 — Dashboard
├── DOE Group 1 — Negative and sanity
├── DOE Group 2
├── DOE Group 2.2 — Welcome email smokes
├── DOE Group 2.2 — Sales Portal combinations
├── IST — Create investment link
└── IST advisor app
```

## 3. Create Shared Steps (optional, recommended)

| Title | Copy from (QA Hub → Manual → TFS export) |
| --- | --- |
| Sales Portal QA sign-in | Module `TFS-SHARED-sales-portal-sign-in` |
| Synthetic test data — QA advisor/sponsor | Module `TFS-DATA-synthetic-persona` |

In each case that needs them, reference: *Execute shared step: Sales Portal QA sign-in*.

## 4. Add test cases (30)

Use QA Hub **`#/manual/tfs-pack`** — each row has **Copy for TFS** or open `*-TFS.md`.

Per case in TFS:

1. **New Test Case** work item in the correct suite.
2. **Title:** use the case id + short name (e.g. `RAV-G1-LAND-01 Victory landing and fees`).
3. **Steps:** paste from export; split into **Action** and **Expected result** per step.
4. **No repo links** — exports already strip git paths.
5. Attach screenshots manually when you have QA captures.

## 5. After filing

**Filed in TFS (2026-12-18):**

| Item | Value |
| --- | --- |
| **Plan id** | 910112 |
| **Define (edit plan)** | https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&suiteId=910113 |
| **Execute** | https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/execute?planId=910112&suiteId=910113 |
| **Work item map** | `_tfs-export/tfs-plan-record.json` |

Re-push after case edits: `Export-AllTfsManualCases.ps1` then `Push-TfsManualRegression.ps1` (skips existing titles).

## Quick links (QA Hub — local)

| Page | Hash |
| --- | --- |
| Filing pack (all exports) | http://localhost:5090/#/manual/tfs-pack |
| Manual home | http://localhost:5090/#/manual/overview |
| All cases | http://localhost:5090/#/manual/index |