# 08 — Code blueprints

> **Status:** illustrative sketches to make the design concrete and to set the *style* (naming, comments, size). **They have not been compiled.** Names of Unqork property IDs, routes and selectors are placeholders until spikes S-01/S-02 finish.
> Each blueprint is kept under ~40 lines on purpose: if the real class grows beyond that, it is a refactoring signal.

## 1. A test — what a tester writes

```csharp
[TestFixtureSource(nameof(Group1Partners))]
[Parallelizable(ParallelScope.Self)]                  // NUnit parallelises per fixture
[Category(TestCategories.Regression)]
[AllureNUnit, AllureEpic("Group 1")]
public sealed class AdvisorFlowTests : DoeUiTest
{
    private readonly PartnerProfile _partner;

    public AdvisorFlowTests(PartnerProfile partner) => _partner = partner;

    public static IEnumerable<TestFixtureData> Group1Partners() =>
        PartnerCatalog.Group1.Select(p => new TestFixtureData(p).SetArgDisplayNames(p.OfferingKey));

    [Test, TfsTestCase(0), Property("ManualTwin", "TC-ADV-020"), Property("Priority", "P1")]
    public async Task SubmitAdvisorFlow_NewPlan_SavesAdvisorDataAsEntered()
    {
        // ARRANGE — unique data for this run and partner
        var scenario = OnboardingScenarioBuilder.For(_partner).NewPlan().Build();

        // ACT — drive the UI exactly like a user; components record the ledger
        var result = await new AdvisorFlow(Page, Ledger, _partner).CompleteAsync(scenario);

        // ASSERT — API read of what was saved vs what the ledger recorded
        var saved = await Api.Onboarding.WaitForAdvisorBlobAsync(result.OnboardingId);
        Verify.Saved(saved).Matches(Ledger, FieldMaps.For(_partner)).AssertNoMismatches();
    }
}
```

What to notice: no locators, no sleeps, no partner `if`s, no URLs, no credentials; 15 lines.

## 2. Base class — guard, trace, ledger, evidence

```csharp
public abstract class DoeUiTest : PageTest
{
    protected SubmissionLedger Ledger { get; private set; } = null!;
    protected DoeApi Api => TestHost.Api;                         // generated clients behind facades

    [OneTimeSetUp]
    public void GuardEnvironment() => EnvironmentGuard.EnsureQaOnly(TestHost.Settings);

    [SetUp]
    public async Task StartEvidenceAsync()
    {
        Ledger = new SubmissionLedger();
        TestLogContext.Begin(TestContext.CurrentContext.Test);   // adds runId, testId to every log line
        await Context.Tracing.StartAsync(new() { Screenshots = true, Snapshots = true, Sources = true });
    }

    [TearDown]
    public async Task StopEvidenceAsync()
    {
        var failed = TestContext.CurrentContext.Result.Outcome.Status == TestStatus.Failed;
        var tracePath = EvidenceBundle.PathFor("trace.zip");
        await Context.Tracing.StopAsync(failed ? new() { Path = tracePath } : null);
        if (failed) await EvidenceBundle.AttachFailureArtifactsAsync(Page, Ledger, tracePath);
        TfsResultStaging.Record(TestContext.CurrentContext);       // picked up by publisher after the run
    }

    public override BrowserNewContextOptions ContextOptions() => new()
    {
        BaseURL = TestHost.Settings.Ui.BaseUrl,
        TimezoneId = TestHost.Settings.Ui.TimezoneId,
        Locale = "en-US",
        ViewportSize = new() { Width = 1366, Height = 900 },
    };
}
```

## 3. Unqork component wrapper — locators in one place, ledger recording for free

```csharp
/// <summary>A text input rendered by Unqork. Finds the control by its visible label and records what was typed.</summary>
public sealed class UnqorkTextInput
{
    private readonly ILocator _input;
    private readonly SubmissionLedger _ledger;
    private readonly string _screen, _uiKey;

    public UnqorkTextInput(IPage page, SubmissionLedger ledger, string screen, string uiKey, string label)
    {
        _ledger = ledger; _screen = screen; _uiKey = uiKey;
        // Strategy decided by spike S-01: role/label first, data attributes second. No XPath through shadow roots.
        _input = page.GetByLabel(label, new() { Exact = true });
    }

    public async Task FillAsync(string value)
    {
        await _input.FillAsync(value);
        await _input.BlurAsync();                           // Unqork validates on blur
        var shown = await _input.InputValueAsync();         // masked inputs display differently from what was typed
        _ledger.Record(_screen, _uiKey, entered: value, displayed: shown);
    }

    public async Task<string?> ValidationMessageAsync() =>
        await _input.Locator("xpath=following::*[@role='alert'][1]").TextContentAsync();   // example only — refine in S-01
}
```

## 4. Page object — intent-revealing methods only

```csharp
public sealed class FirmInformationPage
{
    private const string Screen = "FirmInformation";
    private readonly IPage _page;
    private readonly UnqorkTextInput _businessName, _advisorFirstName, _advisorLastName;
    private readonly UnqorkButton _continue;

    public FirmInformationPage(IPage page, SubmissionLedger ledger)
    {
        _page = page;
        _businessName     = new(page, ledger, Screen, "advisorBusinessName", "Business name");
        _advisorFirstName = new(page, ledger, Screen, "advisorFirstName",   "First name");
        _advisorLastName  = new(page, ledger, Screen, "advisorLastName",    "Last name");
        _continue         = new(page, "Continue");
    }

    public Task WaitUntilDisplayedAsync() =>
        Assertions.Expect(_page.GetByRole(AriaRole.Heading, new() { Name = "Firm information" })).ToBeVisibleAsync();

    public async Task CompleteAsync(AdvisorData advisor)
    {
        await _businessName.FillAsync(advisor.BusinessName);
        await _advisorFirstName.FillAsync(advisor.FirstName);
        await _advisorLastName.FillAsync(advisor.LastName);
        await _continue.ClickAsync();
    }
}
```

## 5. Flow — reads like the manual case

```csharp
public sealed class AdvisorFlow
{
    // … constructor stores page, ledger, partner

    public async Task<AdvisorFlowResult> CompleteAsync(OnboardingScenario scenario)
    {
        await new LandingPage(_page, _partner).OpenAsync();
        await new StartPage(_page, _ledger).StartManuallyAsync(scenario.Advisor);

        await new FirmInformationPage(_page, _ledger).CompleteAsync(scenario.Advisor);
        if (_partner.HasDealerCrd || _partner.UsesAgentNumber)
            await new DealerInformationPage(_page, _ledger, _partner).CompleteAsync(scenario.Dealer);

        await new PlanDetailsPage(_page, _ledger).CompleteAsync(scenario.Plan);
        await new FundsPage(_page, _ledger).SelectAsync(scenario.Funds);
        await new PaymentPage(_page, _ledger).ElectAsync(scenario.PaymentElection);

        var confirmation = new ConfirmationPage(_page);
        await confirmation.WaitUntilDisplayedAsync();
        return new AdvisorFlowResult(await confirmation.ReadOnboardingIdAsync());
    }
}
```

## 6. Ledger

```csharp
public sealed record LedgerEntry(string Screen, string UiKey, string Entered, string? Displayed, DateTimeOffset At);

public sealed class SubmissionLedger
{
    private readonly List<LedgerEntry> _entries = new();
    public IReadOnlyList<LedgerEntry> Entries => _entries;

    /// <summary>Last write wins per key — users can correct a field before submitting.</summary>
    public void Record(string screen, string uiKey, string entered, string? displayed = null)
    {
        _entries.RemoveAll(e => e.UiKey == uiKey);
        _entries.Add(new(screen, uiKey, entered, displayed, DateTimeOffset.UtcNow));
    }
}
```

## 7. `Eventually` — the one way to wait for the API

```csharp
public static class Eventually
{
    public static async Task<T> PollAsync<T>(
        Func<Task<T>> read, Func<T, ReadyState> evaluate, TimeSpan timeout, string what)
    {
        var started = Stopwatch.StartNew();
        var delay = TimeSpan.FromMilliseconds(500);
        T last = default!; int attempts = 0;

        while (started.Elapsed < timeout)
        {
            attempts++;
            last = await read();
            var state = evaluate(last);
            if (state == ReadyState.Ready) return last;
            if (state == ReadyState.TerminalFailure)
                throw new PollFailedException(what, attempts, started.Elapsed, last, "terminal failure state reached");
            await Task.Delay(Jitter(delay));
            delay = TimeSpan.FromMilliseconds(Math.Min(delay.TotalMilliseconds * 1.5, 3000));
        }
        throw new PollTimeoutException(what, attempts, started.Elapsed, last);   // message includes last observed value
    }
}
```

## 8. Comparison engine (pure logic)

```csharp
public sealed class ComparisonEngine
{
    public ComparisonReport Compare(SubmissionLedger ledger, JsonElement saved, FieldMap map)
    {
        var report = new ComparisonReport();

        foreach (var entry in ledger.Entries)
        {
            var field = map.Find(entry.UiKey);
            if (field is null) { report.Unmapped(entry); continue; }          // forces maps to stay complete

            if (!JsonPathReader.TryRead(saved, field.ApiPath, out var savedValue))
            { report.MissingInSaved(entry, field); continue; }

            var expected = Transforms.Apply(field.Transform, entry.Entered);
            var actual   = Transforms.Apply(field.Transform, savedValue);
            report.Add(expected == actual ? Outcome.Matched : Outcome.Mismatched, entry, field, expected, actual);
        }

        foreach (var required in map.RequiredInSaved)
            if (!JsonPathReader.Exists(saved, required) || JsonPathReader.IsEmpty(saved, required))
                report.RequiredMissing(required);

        report.UnexpectedFrom(saved, map);                                       // saved props neither mapped nor ignored
        return report;
    }
}
```

## 9. OTP provider — port with swappable adapters

```csharp
public interface IOtpCodeProvider
{
    /// <summary>Returns the one-time code for the identity that just requested one.</summary>
    Task<string> GetCodeAsync(OtpRequest request, CancellationToken ct);
}

// FixedCodeOtpProvider  — QA flag/bypass returns a configured code (preferred, simplest)
// MailboxOtpProvider    — reads the delivery email via Graph/IMAP, extracts 6 digits
// DbOtpProvider         — read-only, parameterised query; OFF by default, requires explicit config switch
```

Chosen by `Features:Otp` in config; tests never know which one is active. Lock-out tests (5 failures ⇒ 30-minute block) use a **dedicated throw-away identity** and never run in parallel with other OTP tests for the same email.

## 10. Environment guard

```csharp
public static class EnvironmentGuard
{
    public static void EnsureQaOnly(TestSettings settings)
    {
        foreach (var uri in settings.AllConfiguredHosts())               // UI, APIs, Kong, mailbox
            if (!settings.Allowlist.Contains(uri.Host, StringComparer.OrdinalIgnoreCase))
                throw new EnvironmentGuardException(
                    $"Host '{uri.Host}' is not in the QA allow-list. Source: {settings.SourceOf(uri)}. " +
                    "This framework never runs against non-QA environments.");
    }
}
```

## 11. TFS linkage attribute

```csharp
[AttributeUsage(AttributeTargets.Method)]
public sealed class TfsTestCaseAttribute : PropertyAttribute
{
    public TfsTestCaseAttribute(int id) : base("TfsTestCaseId", id) { }
}
// The publisher reads the property from the TRX/NUnit result and posts the outcome to that test case.
```

## 12. Content check using an ARIA snapshot

```csharp
await Expect(Page.Locator("main")).ToMatchAriaSnapshotAsync(
    File.ReadAllText(AriaSnapshots.PathFor("landing", _partner.OfferingKey)));
// Snapshot YAML contains role + accessible name (the visible text), so copy changes show up as text diffs.
```

Update tool (`tools/Update-AriaSnapshots.ps1`) regenerates files; PR review of the diff is the approval of the copy change.

## 13. Allure step helper

```csharp
await AllureApi.Step("Advisor: Firm information", async () =>
    await new FirmInformationPage(Page, Ledger).CompleteAsync(scenario.Advisor));
```

## 14. What the tester does **not** see

HTTP clients, polling loops, JSON path logic, tracing set-up, Allure plumbing, TFS publishing, environment checks — all hidden behind the five concepts in [02-framework-architecture](02-framework-architecture.md).
