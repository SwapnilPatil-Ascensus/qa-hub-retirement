# 03 — Refactoring and review checklist

> **Purpose:** keep the framework healthy over time. Test code rots faster than product code (UI changes, copy changes, new partners). This page defines *when* to refactor, *what* smells to hunt, and the exact PR checklist.

## 1. When to refactor

| Trigger | Action |
|---------|--------|
| **Rule of three** — same code copied a third time | Extract (method, component, flow step, builder method) |
| A Unqork release breaks > 3 tests for one cause | Move the offending locator/behaviour into a component/page; add a note to the runbook |
| A new partner needs an `if` in a flow | Convert to a `PartnerProfile` capability |
| Test > 25 lines of body | Push steps into flows/builders |
| Flaky test with a "fix" that adds a wait | Stop — find the missing condition; replace the wait |
| Quarterly | "Framework health" review (§5) |
| Boy-scout rule | Leave every touched file slightly cleaner (names, dead code) — but in a separate commit from the behaviour change |

**Never** refactor and change behaviour in the same commit; the tests prove behaviour stays the same only when nothing else moves.

## 2. Test-automation smells and their refactorings

| Smell | Symptom | Refactoring |
|-------|---------|-------------|
| **Copy-paste partners** | `VictoryAdvisorTests`, `StateFarmAdvisorTests`… nearly identical | One fixture + `PartnerProfile` + `TestFixtureSource` |
| **Locator leakage** | `Page.Locator(...)` in a test | Move to page/component method |
| **Sleep sprinkling** | `Task.Delay` / `Thread.Sleep` | Web-first assertion or `Eventually` |
| **God page** | Page class > 300 lines or many screens | Split per screen; shared parts become components |
| **Assertion roulette** | Many asserts, no messages | `Assert.Multiple` + messages |
| **Mystery guest** | Test depends on data created elsewhere | Build in arrange; make dependency explicit |
| **Hard-coded data** | EIN/email/dates literal | Builders + seeds |
| **Conditional test logic** | `if` deciding expected values | Move variation into data/profile |
| **Giant flow method** | Flow > 40 lines | Extract step methods per screen |
| **Silent skip** | `[Ignore]` without reason | `Assert.Ignore(reason)` + tracking item |
| **Over-retry** | Retry loops/attribute everywhere | Remove; fix root cause; quarantine |
| **Stringly-typed** | Repeated `"Smoke"`, `"AdvisorFirstName"` literals | Constants / Unqork key constants |
| **Utility dumping ground** | `Utils`, `Helpers` | Rename/move by responsibility |
| **Over-abstraction** | Interface with one implementation, no second in sight, in a hot path | Inline (YAGNI) — *except* ports listed in the architecture (OTP, mail, probes) |

## 3. Pull-request checklist

**Author (before requesting review)**

- [ ] Builds with zero warnings; `dotnet format` clean; framework unit tests pass.
- [ ] New/changed tests pass 5× in a row locally (or on CI) and in parallel.
- [ ] Names follow [01-naming-conventions](01-naming-conventions.md); test names read as sentences.
- [ ] No locators outside pages/components; no sleeps; no hard-coded hosts, secrets or data.
- [ ] Public members have XML docs; workarounds have `// WHY:` + reference + removal condition.
- [ ] TODOs follow `TODO(owner, #id, date)`.
- [ ] Manual case(s) exist/updated; `ManualTwin` and `[TfsTestCase]` set; field map/expected content updated if data/copy changed.
- [ ] Evidence is useful: a deliberately broken run produces trace + comparison report + logs.
- [ ] No PII/real data/secrets in code, fixtures or test artifacts.
- [ ] PR description: *what changed, why, how verified, risks.*

**Reviewer**

- [ ] Can I understand each test in two minutes?
- [ ] Is anything duplicated that already exists (flow/component/builder)?
- [ ] Is the assertion meaningful (would it catch the bug it is named for)?
- [ ] Could this fail for a reason unrelated to the product (timing, shared data, order)?
- [ ] Does it respect the dependency rules (Pages → no business asserts; Validation → no Playwright)?
- [ ] Are failure messages actionable by someone who did not write the test?
- [ ] Is a new dependency justified (ADR line, licence)?

## 4. Review process

| Aspect | Rule |
|--------|------|
| Reviewers | At least 1, not the author; framework-core folders (`Validation`, `Api`, `Testing`) require the framework owner |
| Turnaround | Same business day for ≤ 200 lines |
| Size | Prefer ≤ 400 lines changed |
| Disagreements | Decide by the principles in [01-vision](../00-strategy/01-vision-scope-and-principles.md); record as ADR if lasting |
| Automation help | CI posts: warnings, formatting diffs, expired TODOs, new quarantined tests, tests without `ManualTwin` |

## 5. Quarterly framework-health review

| Metric | Target | Action if off-target |
|--------|--------|----------------------|
| Flaky rate (last 20 runs) | < 2 % | Triage top 5 flaky tests; fix/quarantine/delete |
| Quarantined tests | ≤ 5, none > 30 days | Fix or delete |
| Median E2E duration | Stable (±10 %) | Profile slowest 10 tests |
| Duplicate-code index | Trending down | Schedule extractions |
| Coverage: manual P1/P2 with automated twin | ≥ 60 % (Phase 3), ≥ 80 % (steady state) | Plan next batch |
| Time to add a partner | ≤ 1 day | Improve docs/templates |
| Expired TODO/HACK count | 0 | Resolve or re-justify |
| Known-issue entries past expiry | 0 | Re-test or remove |

## 6. Deprecation and removal

1. Mark `[Obsolete("Use X. Removal planned <date>.")]`.
2. Add a line to `docs/CHANGELOG.md` ("Changed/Removed").
3. Migrate usages in the same PR or open a tracked item.
4. Remove after the date; never leave dead code "just in case".

## 7. Architecture decision records (ADR) — mini template

```markdown
# ADR-0NN — Title
Status: Proposed | Accepted | Superseded by ADR-0MM
Context: what problem/forces?
Decision: what we chose
Consequences: good and bad
Revisit when: concrete trigger
```
