# File manual cases in TFS (Swapnil — human steps)

The agent **cannot** create plans or test cases in Azure DevOps (read-only TFS rule). This pack is **paste-ready** — you create the plan once, then add cases from exports below.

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
├── 01 DOE G1 — Landing and fees
├── 01 DOE G1 — Advisor flow (shared)
├── 01 DOE G1 — Sponsor flow (shared)
├── 01 DOE G1 — Dashboard (shared)
├── 02 DOE Group 2
├── 03 DOE G2.2 — Welcome email smokes
├── 03 DOE G2.2 — Sales Portal combinations
└── 04 IST advisor app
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

Paste the **plan URL** here (local note only): _pending_

Update local case headers with **TFS case id** when you have them.

## Quick links (QA Hub — local)

| Page | Hash |
| --- | --- |
| Filing pack (all exports) | http://localhost:5090/#/manual/tfs-pack |
| Manual home | http://localhost:5090/#/manual/overview |
| All cases | http://localhost:5090/#/manual/index |