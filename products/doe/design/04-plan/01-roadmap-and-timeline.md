# 01 — Roadmap and timeline

> **Purpose:** a phased plan with deliverables, exit criteria, effort estimates and calendar dates for three staffing scenarios. Planning start: **Monday 2026-11-09**. Estimates are `[Guess]` from the scope in this module; only Phase 0–1 dates are worth committing to — re-plan after the Phase 1 demo when real velocity is known.

## 1. Phases at a glance

```mermaid
gantt
  title DOE QA automation — Scenario A (one SDET at 60 percent)
  dateFormat  YYYY-MM-DD
  axisFormat  %b %d
  section Foundation
  Phase 0 Spikes and set-up           :p0, 2026-11-09, 2026-11-20
  section MVP
  Phase 1 Walking skeleton Victory    :p1, 2026-11-23, 2026-12-18
  section Breadth
  Phase 2 Group 1 complete            :p2, 2026-12-21, 2027-02-05
  Phase 3 Group 2, 2.2, integrations  :p3, 2027-02-08, 2027-03-26
  section Finish
  Phase 4 Dashboard, TFS results, handover :p4, 2027-03-29, 2027-04-30
```

| Phase | Name | Effort (person-days) | Outcome you can show |
|-------|------|:-------------------:|----------------------|
| **0** | Foundation and spikes | 5 | Decisions confirmed; answers to the blocking questions; repo + CI skeleton |
| **1** | Walking skeleton (Victory slice) = **MVP** | 10 | One partner end-to-end: UI → submit → API compare → report; smoke for all 8 Group 1 landings |
| **2** | Group 1 complete | 15 | All 8 offerings; content suite; functional validations; completeness tests; sponsor flow to documents (selected offerings); manual library in TFS |
| **3** | Group 2, Group 2.2, integrations | 20 | BAML, ShareBuilder, Sales Portal, 2.2 partners; internal dashboard suite; workflow/documents/email checks |
| **4** | Dashboard, TFS results, hardening, hand-over | 15 | Coverage dashboard, TFS result publishing, release-impact runs, runbook, two other QEs productive |
| | **Total** | **65** (~13 weeks full-time) | plus **15–20 % maintenance** reserve after each phase |

## 2. Calendar by staffing scenario

| Scenario | Staffing | Phase 1 (MVP) done | Group 1 done | Everything done |
|----------|----------|--------------------|--------------|-----------------|
| **A** | You, ~3 days/week (60 %) — alongside release testing and meetings | **≈ 18 Dec 2026** | ≈ 5 Feb 2027 | ≈ 30 Apr 2027 |
| **B** | A + one QE ~3 days/week from Phase 2 | ≈ 18 Dec 2026 | ≈ 22 Jan 2027 | ≈ 12 Mar 2027 |
| **C** | You, dedicated full-time | ≈ 2 Dec 2026 | ≈ 23 Dec 2026 | ≈ 19 Feb 2027 |

Holiday slack included: Thanksgiving (26–27 Nov) and the 24 Dec–1 Jan period. Add Ravens/White release-testing peaks as needed.

**Commit to:** Phase 0 by 20 Nov and Phase 1 by mid-December. Everything after is a forecast.

## 3. Phase 0 — Foundation and spikes (week of 9 Nov)

Goal: remove the unknowns that could invalidate the design. Details in [03-spikes-and-first-tasks](03-spikes-and-first-tasks.md).

| Day | Work | Output |
|-----|------|--------|
| 1 | S-04 inventory existing automation + S-12 harvest manual workbooks list; confirm repo location (Q2) | Reuse/retire list; repo decision |
| 2 | S-02 Swagger export + find read endpoints for advisor/sponsor blob + auth | Endpoint table; `contracts/` seed |
| 3 | S-01 selector spike on Victory landing + Firm Information (shadow DOM, custom select, onboardingId debug field) | Locator strategy ADR |
| 4 | S-03 OTP strategy; S-06 CI agent/network checks; S-05 TFS version probe | Decisions + risk list updated |
| 5 | Repo skeleton, `global.json`, `Directory.*.props`, `.editorconfig`, CI pipeline stub, review of this plan with stakeholders | Skeleton builds; plan signed off |

**Exit criteria:** Q1–Q7 answered or have a documented fallback; one throw-away script has fetched a real saved blob; stakeholders agree the scope; go/no-go on C#.

## 4. Phase 1 — Walking skeleton (MVP)

| Week | Deliverables |
|------|--------------|
| 1 | `Config`, `EnvironmentGuard`, logging, `DoeUiTest` base, `UnqorkTextInput/Select/Button`, `SubmissionLedger`; `LandingPage` + `FirmInformationPage`; first green UI test locally |
| 2 | `Eventually`, `OnboardingApi` facade (generated client), `ComparisonEngine` + transforms + unit tests; Victory field map; Victory advisor flow to confirmation; submitted-vs-saved check |
| 3 | Preflight suite; 8 landing smoke + fee/branding content checks; Allure + trace + evidence bundle; TeamCity nightly smoke; quick-start README; MVP demo |

**Exit criteria (MVP):**

- [ ] `dotnet test --filter Category=Smoke` runs green locally and on TeamCity in ≤ 10 minutes.
- [ ] Victory advisor E2E passes and **fails usefully** when a field is deliberately broken (demo with a modified expected value).
- [ ] Report shows trace, ledger, comparison report, owner hint.
- [ ] A second person can run the quick start in under 30 minutes.

## 5. Phase 2 — Group 1 complete

| Stream | Deliverables |
|--------|--------------|
| Partners | All 8 offerings in `PartnerCatalog`; identifier variants (CRD/Rep/Agent); data-driven fixtures |
| Data engine | Field maps from the Data Dictionary (importer tool); overrides per partner; completeness test per offering |
| Content | Expected-content JSON for 8 landings + forbidden-text scan + ARIA snapshots |
| Functional | Validation cases for start form, Firm Information, Dealer, Plan details (P1/P2 subset) |
| Sponsor | OTP provider (chosen in S-03); sponsor flow to document review for Victory + 2 more offerings |
| TFS | Manual library imported (CSV); ID map stored; `[TfsTestCase]` on all automated tests |
| Process | Flaky/quarantine policy live; PR checklist enforced; weekly triage routine |

**Exit:** Group 1 regression ≤ 45 min (4-way parallel), flaky < 3 %, 60 % of P1 manual cases have automated twins for Group 1.

## 6. Phase 3 — Group 2, Group 2.2, integrations

| Stream | Deliverables |
|--------|--------------|
| BAML | IK + Group entry, landing/fees, OTP, plan design (Group), transfer variant |
| ShareBuilder | Simulator-driven purchases (IK/Group, transfer/startup), welcome email, model IDs |
| Group 2.2 | Sales Portal, Ascensus Essentials rebrand scan, One Digital, Vanguard, American Funds, Raymond James smoke |
| Dashboard | Internal dashboard suite (list, filters, search, actions, export); partner views when accounts exist |
| Integration | Workflow status checks; documents vs expected package rules + PDF key-field extraction; mailbox adapter; Chorus/Salesforce probes where an API exists |
| Quality | Weekly axe scan; failure-path profile (`MockEndpointBehaviour=2`) |

**Exit:** all 12 offerings have ≥ happy-path E2E with submitted-vs-saved; integration suite runs nightly (soft gate).

## 7. Phase 4 — Dashboard, TFS results, hardening, hand-over

| Stream | Deliverables |
|--------|--------------|
| Dashboard | Coverage-matrix + trend site (static), Teams notification, flaky/quarantine page |
| TFS | Result publisher (or CSV fallback), automation-status sync, traceability view |
| Efficiency | Release-impact selection using `module-map.json`; parallelism tuning |
| Hardening | Dependency/vulnerability scan, secret scan, retention jobs, backup of history |
| Hand-over | Runbook, "add a partner" kata, two QEs add a scenario unaided, retrospective, backlog for next quarter |

**Exit:** definition-of-done in [01-vision §8](../00-strategy/01-vision-scope-and-principles.md) is ticked.

## 8. Dependencies and critical path

```mermaid
flowchart LR
  S02["S-02 Read endpoints<br/>and auth"] --> P1["Phase 1 compare engine"]
  S01["S-01 Selectors"] --> P1
  S03["S-03 OTP"] --> P2S["Phase 2 sponsor flow"]
  S06["S-06 CI + network"] --> NIGHT["Nightly runs"]
  S05["S-05 TFS version"] --> P4T["Phase 4 results publisher"]
  P1 --> P2["Phase 2"] --> P3["Phase 3"] --> P4["Phase 4"]
```

Critical path: **S-02 → Phase 1 comparison → everything**. If S-02 fails (no read endpoint), the fallback ladder in [04-submitted-vs-saved §9](../01-architecture/04-submitted-vs-saved-validation.md) adds roughly 3–5 days to Phase 1.

## 9. Scope levers if time is short

| Cut (in this order) | Saves | Cost |
|---------------------|-------|------|
| Custom coverage dashboard (use Allure only) | 5–6 pd | Less management visibility |
| TFS result publisher (manual update) | 3–4 pd | Manual effort per run |
| Downstream probes (Chorus/Salesforce) | 4–6 pd | Integration checked manually |
| PDF content extraction | 2–3 pd | Documents checked for presence only |
| Group 2.2 breadth (smoke only) | 5–6 pd | Less regression on 2.2 |

**Never cut:** EnvironmentGuard, submitted-vs-saved engine, evidence bundle, flaky policy — they are what makes the suite trustworthy.

## 10. Governance and cadence

| Ritual | When | Who |
|--------|------|-----|
| Nightly results triage | Daily, 15 min | QA on duty |
| Framework health review | Quarterly (see [03-refactoring](../02-standards/03-refactoring-and-review-checklist.md)) | QA lead |
| Plan checkpoint | End of each phase | QA lead + stakeholders |
| Release-readiness report | Each Ravens/White release | QA lead |

## 11. Running costs after delivery

| Item | Estimate |
|------|----------|
| Maintenance (UI/copy/API changes) | 15–20 % of one SDET |
| Infrastructure | One CI agent slot; ~2 GB artifacts/month at 30-day retention |
| Licences | None (all open source) `[NEED_INPUT: OSS approvals]` |
