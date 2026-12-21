# Manual test authoring plan — Team Ravens Unqork

**Status:** Approved to scaffold locally; **TFS plan still not created** until Anitha / Emanuel sign off.  
**Horizon:** P0 cases before **8 Jan 2026**.  
**Rollout order:** **Group 1 first**, then G2 → G2.2 → IST.

This document is the single source for **where cases live in QA Hub**, **how we name and write them**, and **how they map to TFS** later. Execution checklist: [ACTION-PLAN.md](ACTION-PLAN.md). Gap context: [GAPS-SUMMARY.md](GAPS-SUMMARY.md). Meeting draft: [RAVENS-UNQORK-MANUAL-TEST-PLAN.md](../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md).

---

## 1. Goals

| Goal | Outcome |
| --- | --- |
| Findability | Any tester opens `test/manual/team-ravens-unqork/` and knows which folder holds which case. |
| Traceability | Each case lists **Automated twin** (git path or `none`) and **TFS case id** (blank until filed). |
| Safe QA | QA hosts only; no PRO URLs; no passwords, OTPs, or portal tokens in files. |
| TFS-ready | Markdown cases can be pasted into ADO as manual test steps without rewriting structure. |
| G1 first | Landings (8) → shared advisor → shared sponsor → dashboard; **no G2/IST files until G1 P0 is drafted.** |

---

## 2. Folder structure (QA Hub)

All manual cases for the future plan **Team Ravens — Unqork manual regression** live under:

```text
test/
├── MANUAL-TEST-AUTHORING-PLAN.md    ← this file
├── README.md                        ← hub index
├── manual/
│   ├── README.md                    ← how to use manual/
│   └── team-ravens-unqork/          ← mirrors TFS suite tree (local ids)
│       ├── README.md                ← plan name, TFS URL placeholder, owners
│       ├── 01-doe-group-1/
│       │   ├── README.md
│       │   ├── 01-landing-and-fees/     ← 8 partner cases (G1-LAND-01 … 08)
│       │   ├── 02-advisor-flow-shared/  ← G1-ADV-01
│       │   ├── 03-sponsor-flow-shared/  ← G1-SPO-01
│       │   └── 04-dashboard-shared/     ← G1-DASH-01
│       ├── 02-doe-group-2/              ← scaffold only until G1 done
│       ├── 03-doe-group-2-2-sales-portal/
│       └── 04-ist-advisor-app/
```

**Rules**

- Folder names use **kebab-case** and **numeric prefixes** so sort order matches TFS suite order.
- **One case = one file** in the leaf folder (not one giant markdown).
- Optional subfolder `evidence/` per case only after a case has been run (screenshots named `step-NN-short-label.png`).
- Do **not** duplicate cases under `knowledge/` or `products/doe/` — story folders stay for **story QA**; `test/manual/` is for **regression suites**.

---

## 3. Case file naming

| Pattern | Example |
| --- | --- |
| `RAV-{area}-{seq}-{slug}.md` | `RAV-G1-LAND-01-victory-amundi.md` |
| Shared flow | `RAV-G1-ADV-01-advisor-smoke.md` |

| Token | Meaning |
| --- | --- |
| `RAV` | Team Ravens manual regression |
| `G1` / `G2` / `G22` / `IST` | Product area |
| `LAND` / `ADV` / `SPO` / `DASH` | Suite within G1 |

**Stable local id** (`RAV-G1-LAND-01`) stays in the file header even after TFS assigns a numeric work item id.

---

## 4. Case template (every file)

Copy this block at the top of each new case:

```markdown
# RAV-G1-LAND-01 — Victory (Amundi Daily IK) landing and fees

| Field | Value |
| --- | --- |
| **Suite (local)** | `01-doe-group-1/01-landing-and-fees` |
| **Suite (TFS)** | _pending — Team Ravens — Unqork manual regression_ |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Environment** | QA — `retsupport-qax.unqork.io` |
| **Automated twin** | `Onboarding.UI.AutomationTest/Tests/DOE/AmundiSponsorFlowTests.cs` |
| **Last run** | _not run_ |

## Preconditions

- VPN / corp network as required for QA Unqork.
- Use partner matrix: `knowledge/team-ravens/...` or SharePoint QA Home links tab.

## Steps

1. **Action:** …  
   **Expected:** …

2. …

## Notes

- …
```

**Required fields:** Environment, Automated twin, numbered steps with expected results, stop rules where applicable.

**Forbidden in files:** passwords, OTP values, `token=` portal URLs, real SSNs.

---

## 5. TFS workflow (later — human or paste)

**TFS copies must be self-contained** — no paths into this private repo. See [team-ravens-unqork/_tfs-export/TFS-EXPORT-STANDARD.md](manual/team-ravens-unqork/_tfs-export/TFS-EXPORT-STANDARD.md). Use QA Hub **Copy for TFS** on a case or `test\scripts\Export-TfsManualCase.ps1`. Shared steps live in `_tfs-export/modules/`.

## 5b. TFS workflow detail (paste)

| Step | Who | Action |
| --- | --- | --- |
| 1 | Emanuel / Anitha | Approve new plan name and ownership. |
| 2 | Swapnil | Create plan + static suites matching folder tree (manual in ADO). |
| 3 | Author | Write case in `test/manual/.../*.md` first (review in git). |
| 4 | Swapnil | Create test case WI; paste steps from markdown; link to suite. |
| 5 | Author | Fill **TFS case id** in markdown header; optional `*-tfs-export.html` in same folder if we snapshot for audit. |

**We do not** use the agent to POST/PATCH TFS. Read-only inventory stays in [inventory/TFS-CASE-CATALOG.md](inventory/TFS-CASE-CATALOG.md).

**Do not file under** plan 647787 or 656891.

---

## 6. Group 1 — build order (what we do next)

After you approve this structure, authoring proceeds **one file at a time** in this order:

| Order | Local id | File (planned) | Source for steps |
| --- | --- | --- | --- |
| 1 | G1-LAND-01 | `RAV-G1-LAND-01-victory-amundi.md` | Partner matrix, QA landings |
| 2 | G1-LAND-02 | `RAV-G1-LAND-02-ameriprise.md` | same |
| 3 | G1-LAND-03 | `RAV-G1-LAND-03-pershing.md` | same |
| 4 | G1-LAND-04 | `RAV-G1-LAND-04-jpmorgan.md` | same |
| 5 | G1-LAND-05 | `RAV-G1-LAND-05-ascensus-bal-fwd.md` | same |
| 6 | G1-LAND-06 | `RAV-G1-LAND-06-ascensus-daily-lc.md` | same |
| 7 | G1-LAND-07 | `RAV-G1-LAND-07-ascensus-daily-fb.md` | same |
| 8 | G1-LAND-08 | `RAV-G1-LAND-08-state-farm.md` | same |
| 9 | G1-ADV-01 | `RAV-G1-ADV-01-advisor-smoke.md` | Playwright `Group1AdvisorFlowTests` (smoke depth) |
| 10 | G1-SPO-01 | `RAV-G1-SPO-01-sponsor-otp-stop.md` | Sponsor flow; **stop on OTP** |
| 11 | G1-DASH-01 | `RAV-G1-DASH-01-dashboard-readonly.md` | Dashboard tabs read-only |

Landings are **read-only** (no plan submit). Fee expectations are listed in [RAVENS-UNQORK-MANUAL-TEST-PLAN.md §4](../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md).

---

## 7. Mapping local folders ↔ future TFS suites

| Local path | Future TFS suite name |
| --- | --- |
| `01-doe-group-1/01-landing-and-fees` | `01 Landing and fees` |
| `01-doe-group-1/02-advisor-flow-shared` | `02 Advisor flow (shared)` |
| `01-doe-group-1/03-sponsor-flow-shared` | `03 Sponsor flow (shared)` |
| `01-doe-group-1/04-dashboard-shared` | `04 Dashboard (shared)` |
| `02-doe-group-2/*` | BAML IK/Group, ShareBuilder (see meeting doc §3) |
| `03-doe-group-2-2-sales-portal/*` | Welcome email cases |
| `04-ist-advisor-app/*` | CC23, favorites, target date, Review |

---

## 8. Definition of done (G1 P0)

- [ ] All **11** case files exist under `01-doe-group-1/` and follow the template.
- [ ] Each landing case references the correct **Playwright twin** file name.
- [ ] At least **G1-LAND-01** executed once in QA; **Last run** updated (date + Pass/Fail in markdown).
- [ ] Team agrees to create TFS plan; ids backfilled in case headers.
- [ ] [COVERAGE-MAPPER.md](coverage/COVERAGE-MAPPER.md) updated: Manual column → “draft in git” for G1.

---

## 9. What we are not doing in this phase

- Creating **sprint** work items (stories/tasks) in TFS via automation — comments stay paste-ready for Swapnil.
- Test plans / test cases: use `test/scripts/Push-TfsManualRegression.ps1` after explicit approval (see `AGENTS.md`).
- Writing G2 / G2.2 / IST case bodies until G1 P0 is complete (folders may exist empty).
- Copying `testsettings.json` credentials from the Onboarding clone into any QA Hub file.
- Replacing Playwright suites — manual cases **complement** automation.

---

## 10. Approval

| Reviewer | Role | Approve structure? | Date |
| --- | --- | --- | --- |
| Swapnil Patil | Ravens QA | ☐ | |
| Emanuel / Anitha | Leads | ☐ | |

When Swapnil replies **go on G1-LAND-01**, the next action is to add the first case file only — not the whole suite at once.