# Team Ravens — test hub (local)

Research and plans for **manual TFS cases** and **automation coverage**. Nothing here mutates Azure DevOps / TFS.

**Start here for manual cases:** [MANUAL-TEST-AUTHORING-PLAN.md](MANUAL-TEST-AUTHORING-PLAN.md) → cases live under [manual/team-ravens-unqork/](manual/team-ravens-unqork/README.md). **G1 first**; case files added one-by-one after plan approval.

| Area | Doc |
| --- | --- |
| **Manual cases (22 P0)** | **[CASE-INDEX](manual/team-ravens-unqork/CASE-INDEX.md)** · [MANUAL-TEST-AUTHORING-PLAN.md](MANUAL-TEST-AUTHORING-PLAN.md) |
| Cloned git repos | [inventory/CLONES.md](inventory/CLONES.md) |
| Friday sheet vs Team White | [inventory/REGRESSION-SHEET-MIRROR.md](inventory/REGRESSION-SHEET-MIRROR.md) |
| TFS test plans (read-only pull) | [inventory/TFS-TEST-PLANS.md](inventory/TFS-TEST-PLANS.md) |
| Manual vs automation matrix | [coverage/COVERAGE-MAPPER.md](coverage/COVERAGE-MAPPER.md) |
| Playwright / API / JS suites | [automation/AUTOMATION-INVENTORY.md](automation/AUTOMATION-INVENTORY.md) |
| Test counts (git vs TFS) | [automation/TEST-COUNTS.md](automation/TEST-COUNTS.md) |
| Workflow diagram | [workflows/RAVENS-E2E-TEST-FLOW.md](workflows/RAVENS-E2E-TEST-FLOW.md) |
| Framework deep dive | [automation/FRAMEWORK-DEEP-DIVE.md](automation/FRAMEWORK-DEEP-DIVE.md) |
| TFS case catalog | [inventory/TFS-CASE-CATALOG.md](inventory/TFS-CASE-CATALOG.md) |
| **Action plan** | **[ACTION-PLAN.md](ACTION-PLAN.md)** |
| Have vs gap (1 page) | [GAPS-SUMMARY.md](GAPS-SUMMARY.md) |
| Ravens manual suite (draft, not filed) | [../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md](../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md) |

**Git clones:** `C:\Development\workspace\retirement-tfs` (refresh: `.\.local\Clone-TfsRepos.ps1`).  
**Credentials:** `.\.local\tfs-git-credentials.yaml` (gitignored).

**Next (after team agrees):** create plan `Team Ravens — Unqork manual regression` in TFS, then Playwright expansion for gaps.