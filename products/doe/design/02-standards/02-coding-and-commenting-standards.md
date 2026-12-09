# 02 — Coding and commenting standards

> **Purpose:** the rules that keep the framework small, readable and boring in the good sense. If a rule here fights simplicity, simplicity wins and the rule gets fixed.

## 1. Language and project settings

| Rule | Detail |
|------|--------|
| Nullable reference types | **Enabled** everywhere; warnings are errors |
| Implicit usings | Enabled |
| Analyzers | Roslyn analyzers + `.editorconfig`; `dotnet format --verify-no-changes` in CI |
| Records | Use `record` for immutable data (ledger entries, profiles, scenario parts) |
| Primary constructors | Allowed for simple classes; avoid when logic is in the constructor |
| `var` | When the type is obvious from the right side; otherwise explicit |
| Expression-bodied members | For one-liners only |
| File-scoped namespaces | Yes |
| Dependency injection | **No container.** A static `TestHost` builds settings, logging, API facades once per run. Constructors receive their collaborators explicitly |

## 2. Size and complexity limits (guidelines enforced in review)

| Item | Limit | If exceeded |
|------|-------|-------------|
| Method | ≤ 30 lines | Extract methods with intent-revealing names |
| Class | ≤ 300 lines | Split by responsibility |
| Parameters | ≤ 4 | Introduce a parameter object / record |
| Cyclomatic complexity | ≤ 10 | Simplify or table-drive |
| Nesting | ≤ 3 levels | Early return / extract |
| Test method | ≤ 25 lines of body | Move steps into flows/builders |
| File | One public type per file | |

## 3. Locator and UI rules

| # | Rule | Why |
|---|------|-----|
| U1 | Locators exist **only** in `Pages` and `Components` — never in tests/flows | One place to fix after an Unqork release |
| U2 | Prefer user-visible locators: `GetByRole`, `GetByLabel`, `GetByText`, then `GetByTestId`; CSS last; **XPath never through shadow roots** | Resilient, and Playwright pierces open shadow DOM for CSS/role `[Research]` |
| U3 | **No `Thread.Sleep`, no fixed `Task.Delay`** for synchronisation | Use Playwright auto-wait, web-first `Expect(...)`, or `Eventually` for API |
| U4 | **Web-first assertions** (`await Expect(locator).ToBeVisibleAsync()`), not `Assert.That(await locator.IsVisibleAsync())` | They retry; the latter races |
| U5 | Pages expose *intent* methods; they never return raw `ILocator` | Keeps tests free of DOM details |
| U6 | Pages do not assert business data; they may wait for "screen displayed" | Separation of concerns |
| U7 | Handle Unqork specifics inside components (blur to validate, masked input, custom state select) | One fix point |
| U8 | Every navigation step ends with a "screen displayed" wait | Prevents cascading, misleading failures |

## 4. API and polling rules

| # | Rule |
|---|------|
| A1 | Use generated clients through facades; do not hand-build URLs in tests |
| A2 | All eventual-consistency waits use `Eventually.PollAsync` |
| A3 | `GET` only for verification; never write via API from an assertion path |
| A4 | Redact sensitive fields before logging/attaching (`ApiCallLogHandler` does it centrally) |
| A5 | Timeouts and retry counts come from config |

## 5. Test design rules

| # | Rule |
|---|------|
| T1 | **One reason to fail** per test (one journey outcome or one validation); use `Assert.Multiple` for related assertions |
| T2 | **Arrange–Act–Assert**, with the three comment markers in E2E tests |
| T3 | Tests are **independent** and **order-agnostic**; no shared mutable static state |
| T4 | **No logic in tests** (no loops/ifs deciding expected values); put variation into data (profiles, field maps) |
| T5 | Data is **built, never hard-coded** (builders + seeds) except for reference data files |
| T6 | Every assertion has a **failure message** that says what was expected and why it matters |
| T7 | A test is **deterministic** or it is quarantined — never retried into green |
| T8 | Skipped tests use `Assert.Ignore("<reason>")` with a reason string; no silent `[Ignore]` |
| T9 | Each test links to its manual twin (`Property("ManualTwin", …)`) |

## 6. Error handling

- Throw specific exceptions with context (`PollTimeoutException(what, attempts, elapsed, lastValue)`); never swallow exceptions.
- No `catch (Exception)` except at the outermost report/publisher boundary, where errors are logged and **must not** fail the test run.
- Cleanup code (`TearDown`) never throws; it logs.

## 7. Async rules

- `async Task` all the way; **no `.Result` / `.Wait()`** (deadlocks, wrapped exceptions).
- `ConfigureAwait(false)` not needed in tests; do not sprinkle it.
- Cancellation tokens are accepted by long-running framework methods (`Eventually`, mail polling).

## 8. Dates, time and culture

- Use `DateOnly`/`DateTimeOffset`; never `DateTime.Now`. Use a `Clock` abstraction in builders so tests can fix "today".
- Always pass `CultureInfo.InvariantCulture` when parsing/formatting.
- Comparisons of dates are **day-level and time-zone-explicit** (see `DateAs` transform).

## 9. Commenting standards

### 9.1 Philosophy

> Comment **why**, not **what**. Names and small methods explain *what*. A comment earns its place by explaining a reason, a trap or a decision.

### 9.2 What to comment

| Where | Required content |
|-------|------------------|
| Every **public** type and member of the framework | XML doc `<summary>` (one sentence, intent) + `<param>`/`<returns>` when non-obvious |
| Workarounds for Unqork/API quirks | `// WHY:` + reference (defect ID, doc link) + removal condition |
| Magic numbers/regex | One-line meaning + example |
| Transform/rule logic | Example input → output |
| `Assert.Ignore`, quarantine | Reason + owner + expiry |
| Non-obvious ordering (`blur` before reading the value) | `// WHY:` explanation |

### 9.3 What not to comment

- Restating the code (`// increment i`).
- Commented-out code (delete it; git remembers).
- Change logs in comments (use commits).
- Apologies (`// hacky`) — fix it or file a TODO with an owner.

### 9.4 Standard markers

| Marker | Format | Rule |
|--------|--------|------|
| `// WHY:` | `// WHY: Unqork validates on blur, so we blur before reading the message.` | Preferred for explaining reasons |
| `// TODO(owner, #tfs-id, yyyy-mm-dd):` | `// TODO(spatil, #812999, 2026-12-15): replace after S-01 locator decision` | **Must** have owner, work item, date; CI lists expired TODOs |
| `// HACK(owner, #tfs-id, expires):` | | Only with an expiry; reviewed weekly |
| `// ARRANGE` / `// ACT` / `// ASSERT` | | In E2E tests |
| `// SEE:` | `// SEE: docs/known-issues.md#back-button` | Pointer to detail |

### 9.5 Examples

**Good**

```csharp
/// <summary>Waits until the saved advisor blob contains all required properties for the offering.</summary>
/// <returns>The blob as read-only JSON.</returns>
/// <exception cref="PollTimeoutException">Blob not complete within the configured window.</exception>
public Task<JsonElement> WaitForAdvisorBlobAsync(Guid onboardingId) { … }

// WHY: the Onboarding read model is updated by a saga after the confirmation page renders (eventual consistency).
```

**Bad**

```csharp
// get the blob
var b = await _api.Get(id);   // noqa
Thread.Sleep(5000);           // wait for it
```

### 9.6 Documentation alongside code

- A change to a screen, flow or field map updates: page object + flow + field map + manual case **in the same PR**.
- Architectural decisions go to `docs/adr/NNN-title.md` (context, decision, consequences, revisit trigger).
- Known product issues go to `docs/known-issues.md` with defect ID and expiry, and a matching `[KnownIssue]` on affected tests.

## 10. Logging rules (summary; details in [04](04-logging-and-troubleshooting.md))

- Log **decisions and boundaries** (starting a flow, API call summary, poll result), not every keystroke.
- Never log secrets or raw sensitive values; use the masking helpers.
- Include correlation fields via context, not by string concatenation.

## 11. Dependency rules

- Add a NuGet package only with an ADR line: purpose, licence, alternatives, owner.
- No package with a commercial or unclear licence (see FluentAssertions note).
- Versions managed centrally; upgrade monthly in one PR.
