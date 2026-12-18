# Action plan — Team Ravens test coverage

Target horizon: **contract / 8 Jan 2026** (manual TFS first, automation alignment second). **No TFS writes until Emanuel / Anitha agree.**

## Phase 0 — Done (2026-12-18)

- [x] Cloned Onboarding, Onboarding.AutomationTest, Onboarding.Experience, DCA.
- [x] Mapped Friday regression sheet vs White rows.
- [x] Inventoried TFS plans 647787, 909465, 658093, 656891.
- [x] Documented automation frameworks ([FRAMEWORK-DEEP-DIVE.md](automation/FRAMEWORK-DEEP-DIVE.md)).
- [x] Draft manual suite tree ([manual plan](../knowledge/team-ravens/08-manual-test-plan/RAVENS-UNQORK-MANUAL-TEST-PLAN.md)).

## Phase 1 — Team alignment (1 meeting)

1. Confirm new plan name: **Team Ravens — Unqork manual regression** (not under 647787 or 656891).
2. Confirm Ravens **does not** own maintaining 909465 API cases — only **references** for data/debug.
3. Fix spreadsheet **wording** optional: row “Complete test suite for DOE Apps” → clarify **OTP API suite 836144**, or drop row to avoid confusion.
4. Decide fate of **JS** `Onboarding.AutomationTest` — archive reference vs migrate scenarios into C#.

## Phase 2 — Manual TFS (P0 cases first)

**Order of authoring** (same as draft plan):

| Week | Deliverable | Count |
| --- | --- | ---: |
| 1 | G1 landings — 8 partners (fees, titles, get started) | 8 |
| 1 | G1 advisor smoke (one path, parameterized note) | 1–2 |
| 2 | G2 BAML IK + Group portal link smoke | 2 |
| 2 | G2 ShareBuilder simulator + portal | 2 |
| 2 | G2.2 — 3 welcome-email variants | 3 |
| 3 | IST CC23 — favorites, target date, Review (stop Submit) | 4+ |

**Case quality bar**

- Environment = QA; hosts named explicitly.
- Steps numbered; expected result per step.
- `Automated twin: <path>` or `none`.
- Stop-before-submit called out on IST.

**Tooling:** Author in **`test/manual/team-ravens-unqork/`** per [MANUAL-TEST-AUTHORING-PLAN.md](MANUAL-TEST-AUTHORING-PLAN.md); paste to TFS after review. Story folders under `products/` stay for per-story QA, not regression suites.

## Phase 3 — Coverage hardening (parallel, QA up only)

| Area | Action |
| --- | --- |
| G1 | When Playwright green, run `dotnet test` on `Onboarding.UI.AutomationTest` filtered `Tests.DOE` — log duration for regression sheet “how long”. |
| G2 | Extend C# Group2 tests only where manual finds gaps; do not duplicate JS blindly. |
| G2.2 | Manual only until product agrees automation owner; JS CoPilot specs are **reference** only. |
| IST | Per-story packs stay; add **standing** manual suite so new hires are not blocked. |
| API 909465 | Link from manual IST cases: “create investment via API/swagger” where useful — no obligation to run full 75 cases. |

## Phase 4 — Playwright strategy (post-manual P0)

| Layer | Smoke | Regression |
| --- | --- | --- |
| G1 | 1 landing + 1 sponsor deep link | Full `dotnet test` DOE folder |
| G2 | BAML portal + SB portal tests | Group2 EndToEnd project |
| G2.2 | Manual email | Evaluate 1–2 JS CoPilot specs → port or scheduled job |
| IST advisor | None in git today | **Out of scope** for Onboarding repo — separate decision (Unqork + portal token hygiene) |

**Screen-based testing:** Name manual cases after page objects in `Group2 EndToEnd` / G1 `Pages/DOE` for traceability.

## Phase 5 — SharePoint + Hub

- Keep **QA Home** as entry; add link to `test/README.md` in hub (local) when team wants.
- Do not store git passwords or portal tokens on SharePoint.

## Risks

| Risk | Mitigation |
| --- | --- |
| AuthServer / Bamboo SQL down | Manual P0 still runnable for landings; portal flows blocked — document in release notes |
| Mislabeled TFS suites on sheet | Use [REGRESSION-SHEET-MIRROR.md](inventory/REGRESSION-SHEET-MIRROR.md) when audit questions arise |
| Two Playwright stacks (C# vs JS) | Ravens standard = **C# in Onboarding** for official regression |

## Success criteria (8 Jan)

- TFS plan exists with **≥20** executable manual cases for Ravens Unqork scope.
- Coverage mapper updated with pass/fail from first manual run.
- Team agrees who maintains **909465** vs Ravens UI plan.