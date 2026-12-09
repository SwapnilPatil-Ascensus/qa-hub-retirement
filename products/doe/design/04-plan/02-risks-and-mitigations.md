# 02 — Risks and mitigations

> **Purpose:** the risk register for the automation initiative. Probability (P) and Impact (I) are 1 (low) to 3 (high); Score = P × I. Review at the end of each phase.

| ID | Risk | P | I | Score | Mitigation / contingency | Owner | Trigger to watch |
|----|------|:-:|:-:|:----:|--------------------------|-------|------------------|
| R1 | **No read endpoint** for advisor/sponsor saved data, or it needs credentials we cannot get | 2 | 3 | **6** | Spike S-02 first; ask White for a QA read endpoint; fall back to dashboard modal data, then request-payload comparison, then optional DB adapter | QA lead / White | S-02 result |
| R2 | **OTP cannot be bypassed** in QA | 2 | 3 | **6** | Fixed-code flag request; mailbox provider; keep sponsor flow manual until solved; automate Advisor + dashboards meanwhile | QA lead / White | S-03 result |
| R3 | **CI cannot reach QA** (network/VPN) or agents lack browsers | 2 | 3 | **6** | Dedicated on-network agent; browser cache/mirror; local-run + manual publish as interim | DevOps | S-06 result |
| R4 | **Unqork DOM changes** each release break locators | 3 | 2 | **6** | Component wrappers; role/label locators; ARIA snapshots; module-impact runs; trace-based fast triage | QA | Failures cluster after a Ravens release |
| R5 | **Test data collisions** (duplicate EIN, shared mailbox/OTP identity) | 3 | 2 | **6** | Unique-by-construction data, EIN pre-check, dedicated lock-out identity, fixture isolation | QA | "Duplicate EIN" failures |
| R6 | **Flaky tests** erode trust | 3 | 3 | **9** | No sleeps, web-first assertions, `Eventually`, quarantine with expiry, flaky dashboard, retry only when tagged | QA lead | Flaky rate > 2 % |
| R7 | **Eventual-consistency lag** longer than expected | 2 | 2 | 4 | Config-driven windows; terminal-state detection; record observed lag as a metric | QA | Poll timeouts rising |
| R8 | **Swagger inaccurate or incomplete** | 2 | 2 | 4 | Use `JsonElement` reads for blobs; contract drift test; ask White to fix specs | QA / White | Generated client mismatches |
| R9 | **Tool approval delays** (Allure/Node, NuGet, Playwright browsers) | 2 | 2 | 4 | Fallback reporting (trace + TRX + custom HTML); internal mirrors; start approvals in Phase 0 | DevOps / Security | Q14 answer |
| R10 | **Part-time capacity** (release testing, meetings) | 3 | 2 | **6** | Reserve calendar blocks; scenario B staffing; scope levers; commit only to Phase 0–1 dates | QA lead | Velocity < plan after Phase 1 |
| R11 | **Scope creep** (every question becomes a test) | 2 | 2 | 4 | Risk-based priority; manual-vs-automation rule; quarterly review | QA lead | Backlog growth |
| R12 | **Existing suites conflict/overlap** (Team White Playwright, DCA tests) | 2 | 2 | 4 | S-04 inventory; adopt, wrap or retire explicitly; one ownership list | QA lead / White | Duplicate failures |
| R13 | **PII or secrets leak** via artifacts/logs/repo | 1 | 3 | 3 | Synthetic data only, masking, retention, secret scan, restricted share | QA lead | Scanner alert |
| R14 | **Run against non-QA** by mistake | 1 | 3 | 3 | `EnvironmentGuard` allow-list; PR approval for allow-list changes; no PRO config in repo | QA lead | Guard exception |
| R15 | **TFS integration blocked** (old version, permissions) | 2 | 2 | 4 | CSV import works anywhere; results published via CSV/Excel update; dashboard shows coverage anyway | QA lead / TFS admin | S-05 result |
| R16 | **Knowledge concentration** in one person | 3 | 2 | **6** | Docs-as-you-go, pairing in Phase 2, "add a partner" kata, two QEs productive by Phase 4 | QA lead | Bus-factor review |
| R17 | **Third-party sandbox limits** (DocuSign/Sertifi rate limits, cost) | 2 | 2 | 4 | Stop at "sent for signature"; limited signing runs; manual signing case | QA | Envelope quota warnings |
| R18 | **Business copy changes** without notice break content tests | 3 | 1 | 3 | Content JSON in one place; failure categorised as "Content"; Ravens release notes monitored | QA | Content failures after releases |
| R19 | **Environment instability** (QA shared by many teams) | 3 | 2 | **6** | Preflight gate, environment category in reports, time-boxed reruns, off-peak schedule | DevOps | Preflight failure rate |
| R20 | **Over-engineering** (framework becomes complex) | 2 | 3 | **6** | Principles in 01-vision; 5-concept rule; PR checklist; review "can a junior read this in 2 min?" | QA lead | New abstractions without a second user |

## Top risks to discuss first

1. **R6 Flaky tests** (score 9) — design is built around preventing this; the policy must be adopted by the whole team, not just the author.
2. **R1, R2, R3, R4, R5, R10, R16, R19, R20** (score 6) — R1–R3 are answered by Phase 0 spikes, so they are cheap to retire early.

## Review log

| Date | Change | By |
|------|--------|----|
| 2026-11-06 | Initial register | Design draft |
