using System.Collections.Concurrent;
using System.Net.Http.Headers;
using System.Text;
using System.Text.Json;
using System.Text.Json.Nodes;

const string QaBase = "https://internal-api-qa.ascensus.com/onboarding/api/";
var qaHost = new Uri(QaBase).Host;
if (!qaHost.Equals("internal-api-qa.ascensus.com", StringComparison.OrdinalIgnoreCase))
    throw new InvalidOperationException("IST Studio refuses to start unless the API host is internal-api-qa.");

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddHttpClient("qa", client =>
{
    client.BaseAddress = new Uri(QaBase);
    client.Timeout = TimeSpan.FromSeconds(90);
    client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
});

var app = builder.Build();
var dataDir = Path.Combine(app.Environment.ContentRootPath, "App_Data");
Directory.CreateDirectory(dataDir);
var runsPath = Path.Combine(dataDir, "runs.json");
var centerPath = Path.Combine(dataDir, "command-center.json");
var dashboardInfoPath = Path.Combine(dataDir, "partner-dashboard.json");
var dashboardProfilePath = Path.Combine(dataDir, "dashboard-profile.json");
var dashboardSnapshotPath = Path.Combine(dataDir, "dashboard-snapshot.json");
var runsLock = new SemaphoreSlim(1, 1);
var proposalClock = new ConcurrentDictionary<string, byte>();

app.UseDefaultFiles();
app.UseStaticFiles();

app.MapGet("/api/health", async (IHttpClientFactory factory) =>
{
    try
    {
        var client = factory.CreateClient("qa");
        using var response = await client.GetAsync("investments/commandcenter/options");
        return Results.Json(new
        {
            ok = response.IsSuccessStatusCode,
            environment = "QA",
            host = qaHost,
            status = (int)response.StatusCode
        });
    }
    catch (Exception ex)
    {
        return Results.Json(new { ok = false, environment = "QA", host = qaHost, error = ex.Message });
    }
});

app.MapGet("/api/combinations", () =>
{
    if (!File.Exists(centerPath))
        return Results.Json(new { count = 0, rows = Array.Empty<object>(), missing = true });
    return Results.File(centerPath, "application/json");
});

app.MapGet("/api/links", async () => Results.Json(await ReadRuns()));

app.MapGet("/api/partner-dashboard", () =>
    File.Exists(dashboardInfoPath)
        ? Results.File(dashboardInfoPath, "application/json")
        : Results.Json(new { missing = true }));

app.MapGet("/api/dashboard-profile", () =>
    File.Exists(dashboardProfilePath)
        ? Results.File(dashboardProfilePath, "application/json")
        : Results.Json(new { missing = true }));

// ---- Knowledge: reference documents live in the repo; the Studio only reads a fixed list of them.
var repoRoot = Path.GetFullPath(Path.Combine(app.Environment.ContentRootPath, "..", "..", ".."));
var istRoot = Path.GetFullPath(Path.Combine(app.Environment.ContentRootPath, ".."));
var referencePath = Path.Combine(dataDir, "command-center-reference.json");
var knowledgeDocs = new (string Key, string Title, string About, string RelPath)[]
{
    ("glossary", "Glossary", "One name for each thing: Fixed, Pick One, Custom, ML, 3(21), 3(38), QDIA, AFCA and more. Ends with the questions still to ask Julie.", "products/ist/Docs/IST-GLOSSARY.md"),
    ("command-center-guide", "Command center guide", "What a row is, which payload field matches which column, and the four ways to make a link (Studio, Swagger, saved scenarios, PowerShell).", "products/ist/Docs/COMMAND-CENTER-GUIDE.md"),
    ("partner-dashboard", "Partner dashboard notes", "How the business creates IST plans on the company dashboard, the form, statuses, and what the QA export looks like.", "products/ist/Docs/PARTNER-DASHBOARD.md"),
    ("scenarios", "Scenario library", "Saved payloads that already worked (M1 to M8, S1 to S5, B1, C23).", "products/ist/Docs/SCENARIO-LIBRARY.md"),
    ("kt-russ", "Russ Holm KT notes", "The 2026-11-09 walkthrough: Swagger, Spider, the dashboard, models, favorites.", "knowledge/recordings/2026-11-09-russ-holm-ist-kt.md"),
    ("how-to", "How to use this repo", "Where things live and how to start a story.", "products/ist/Docs/HOW-TO-USE-THIS-REPO.md"),
    ("regression", "Regression strategy", "Shapes, pairwise set, and the navigation moves.", "products/ist/Docs/IST-REGRESSION-STRATEGY.md"),
    ("troubleshooting", "Troubleshooting", "Known failures and fixes.", "products/ist/Docs/TROUBLESHOOTING.md"),
    ("state-of-work", "State of work", "Where the IST work stands.", "products/ist/Docs/STATE-OF-WORK.md")
};

app.MapGet("/api/knowledge", () => Results.Json(knowledgeDocs.Select(d => new
{
    key = d.Key, title = d.Title, about = d.About, path = d.RelPath,
    exists = File.Exists(Path.Combine(repoRoot, d.RelPath.Replace('/', Path.DirectorySeparatorChar)))
})));

app.MapGet("/api/knowledge/{key}", (string key) =>
{
    var doc = knowledgeDocs.FirstOrDefault(d => d.Key == key);
    if (doc.Key is null) return Results.NotFound(new { error = "unknown document" });
    var full = Path.Combine(repoRoot, doc.RelPath.Replace('/', Path.DirectorySeparatorChar));
    return File.Exists(full)
        ? Results.Text(File.ReadAllText(full), "text/markdown; charset=utf-8")
        : Results.NotFound(new { error = "file not written yet", path = doc.RelPath });
});

app.MapGet("/api/reference", () =>
    File.Exists(referencePath)
        ? Results.File(referencePath, "application/json")
        : Results.Json(new { missing = true }));

app.MapGet("/api/openapi-summary", () =>
{
    var spec = Path.Combine(istRoot, "Docs", "onboarding-api-qa.openapi.json");
    if (!File.Exists(spec)) return Results.Json(new { missing = true });
    using var doc = System.Text.Json.JsonDocument.Parse(File.ReadAllText(spec));
    var items = new List<object>();
    foreach (var path in doc.RootElement.GetProperty("paths").EnumerateObject())
        foreach (var method in path.Value.EnumerateObject())
        {
            if (method.Value.ValueKind != System.Text.Json.JsonValueKind.Object) continue;
            string tag = method.Value.TryGetProperty("tags", out var t) && t.GetArrayLength() > 0 ? t[0].GetString() ?? "" : "";
            string summary = method.Value.TryGetProperty("summary", out var s) ? s.GetString() ?? "" : "";
            items.Add(new { method = method.Name.ToUpperInvariant(), path = path.Name, tag, summary });
        }
    return Results.Json(new { count = items.Count, items });
});

app.MapGet("/api/dashboard-snapshot", () =>
    File.Exists(dashboardSnapshotPath)
        ? Results.File(dashboardSnapshotPath, "application/json")
        : Results.Json(new { count = 0, plans = Array.Empty<object>(), missing = true }));

// Plan tracker. A link is Created when the Studio makes it. The tester marks it Opened, Walking or Submitted (spent).
app.MapPost("/api/links/{investmentId}/status", async (string investmentId, StatusRequest body) =>
{
    var allowed = new[] { "Created", "Opened", "Walking", "Submitted", "Abandoned" };
    var status = allowed.FirstOrDefault(s => s.Equals((body.Status ?? "").Trim(), StringComparison.OrdinalIgnoreCase));
    if (status == null)
        return Results.Json(new { ok = false, error = "Status is one of: " + string.Join(", ", allowed) }, statusCode: 400);

    await runsLock.WaitAsync();
    try
    {
        var nodes = File.Exists(runsPath) ? JsonNode.Parse(await File.ReadAllTextAsync(runsPath)) as JsonArray : null;
        nodes ??= new JsonArray();
        var hit = nodes.OfType<JsonObject>().FirstOrDefault(o => (string?)o["investmentId"] == investmentId);
        if (hit == null)
            return Results.Json(new { ok = false, error = "No run with that investment id on this machine." }, statusCode: 404);
        hit["status"] = status;
        hit["statusUpdatedAt"] = DateTimeOffset.Now.ToString("o");
        if (body.Note != null)
            hit["note"] = body.Note.Length > 400 ? body.Note[..400] : body.Note;
        await File.WriteAllTextAsync(runsPath, nodes.ToJsonString(new JsonSerializerOptions { WriteIndented = true }));
        return Results.Json(new { ok = true, investmentId, status });
    }
    finally
    {
        runsLock.Release();
    }
});
app.MapPost("/api/links", async (CreateLinkRequest body, IHttpClientFactory factory) =>
{
    var row = FindRow(body.CombinationId);
    if (row == null)
        return Results.Json(new { ok = false, step = "combination", error = "Pick a command center row. The studio will not invent one." }, statusCode: 400);
    var picked = row.Value;

    var proposalId = NewProposalId();
    var business = UniqueBusinessName(DefaultName(body, StringOf(picked, "id")), proposalId);
    var planType = body.PlanType == null ? StringOf(picked, "planType") : BlankToNull(body.PlanType);
    var managed = body.ManagedAccountProvider == null
        ? StringOf(picked, "managedAccountProvider")
        : BlankToNull(body.ManagedAccountProvider);
    if (body.PlanType == null && string.IsNullOrWhiteSpace(planType) && StringOf(picked, "id") == "23")
        planType = "401(k)";
    if (body.ManagedAccountProvider == null && string.IsNullOrWhiteSpace(managed) && StringOf(picked, "id") == "23")
        managed = "None";

    var installation = string.IsNullOrWhiteSpace(body.InstallationType) ? "Startup" : body.InstallationType.Trim();
    if (installation is not ("Startup" or "Transfer"))
        return Results.Json(new { ok = false, step = "installation", error = "Installation type is Startup or Transfer." }, statusCode: 400);

    var payload = new Dictionary<string, object?>
    {
        ["businessName"] = business,
        ["salesProposalId"] = proposalId,
        ["productName"] = StringOf(picked, "productName"),
        ["planType"] = BlankToNull(planType),
        ["installationType"] = installation,
        ["channel"] = BlankToNull(StringOf(picked, "channel")),
        ["advisorCompensationModel"] = BlankToNull(StringOf(picked, "advisorCompensationModel")),
        ["fiduciaryServiceType"] = BlankToNull(StringOf(picked, "fiduciaryServiceType")),
        ["fiduciaryServiceProvider"] = BlankToNull(StringOf(picked, "fiduciaryServiceProvider")),
        ["managedAccountProvider"] = BlankToNull(managed),
        ["managedAccountType"] = BlankToNull(StringOf(picked, "managedAccountType")),
        ["fundListCrm"] = BlankToNull(StringOf(picked, "fundListCrm")),
        ["levelCompensationBPS"] = BlankToNull(StringOf(picked, "levelCompensationBPS")),
        ["custodialStructure"] = BlankToNull(StringOf(picked, "custodialStructure")),
        ["advisorFirstName"] = BlankToNull(body.AdvisorFirstName) ?? "Swapnil",
        ["advisorLastName"] = BlankToNull(body.AdvisorLastName) ?? "Patil",
        ["advisorEmailAddress"] = BlankToNull(body.AdvisorEmailAddress) ?? "swapnil.patil@ascensus.com"
    };

    var warnings = new List<string>();
    var assetBand = StringOf(picked, "estimatedAssets");
    if (!string.IsNullOrWhiteSpace(assetBand))
    {
        warnings.Add("This command center row is split by asset band \"" + assetBand + "\". The create API types estimatedAssets as a number, and the sheet stores a label. The studio does not invent a number, so that band is not in the payload. If QA rejects the call, this row is not ready.");
    }

    var client = factory.CreateClient("qa");
    var requestJson = JsonSerializer.Serialize(payload);
    using var createResponse = await client.PostAsync(
        "investments",
        new StringContent(requestJson, Encoding.UTF8, "application/json"));
    var createBody = await createResponse.Content.ReadAsStringAsync();
    if (!createResponse.IsSuccessStatusCode)
    {
        return Results.Json(new
        {
            ok = false,
            step = "POST /investments",
            status = (int)createResponse.StatusCode,
            body = createBody,
            request = payload,
            warnings
        }, statusCode: 502);
    }

    using var created = JsonDocument.Parse(createBody);
    var investmentId = created.RootElement.GetProperty("investmentId").GetString()
        ?? throw new InvalidOperationException("Create response had no investmentId.");

    using var getResponse = await client.GetAsync("investments/" + investmentId);
    var getBody = await getResponse.Content.ReadAsStringAsync();
    if (!getResponse.IsSuccessStatusCode)
    {
        return Results.Json(new
        {
            ok = false,
            step = "GET /investments/{id}",
            status = (int)getResponse.StatusCode,
            body = getBody,
            investmentId,
            request = payload,
            warnings
        }, statusCode: 502);
    }

    using var fetched = JsonDocument.Parse(getBody);
    var data = fetched.RootElement.GetProperty("data");
    var view = BuildView(fetched.RootElement, data, picked, payload, warnings, body.StoryId, body.Note);
    await AppendRun(view);
    return Results.Json(new { ok = true, run = view });
});

app.MapGet("/api/investments/{id:guid}", async (Guid id, IHttpClientFactory factory) =>
{
    var client = factory.CreateClient("qa");
    using var response = await client.GetAsync("investments/" + id);
    var body = await response.Content.ReadAsStringAsync();
    return Results.Text(body, "application/json", Encoding.UTF8, (int)response.StatusCode);
});

app.MapGet("/api/investments/{id:guid}/favorites", async (Guid id, IHttpClientFactory factory) =>
{
    var client = factory.CreateClient("qa");
    using var response = await client.GetAsync($"investments/{id}/favorites");
    var body = await response.Content.ReadAsStringAsync();
    return Results.Text(body, "application/json", Encoding.UTF8, (int)response.StatusCode);
});

app.MapGet("/api/investments/{id:guid}/funds", async (Guid id, string? search, bool? isTicker, IHttpClientFactory factory) =>
{
    if (string.IsNullOrWhiteSpace(search) || search.Trim().Length > 40)
        return Results.Json(new { ok = false, error = "Search needs 1 to 40 characters. This is a lookup, not a full fund download." }, statusCode: 400);

    var ticker = isTicker ?? true;
    var client = factory.CreateClient("qa");
    var url = $"investments/{id}/funds/quicksearch?search={Uri.EscapeDataString(search.Trim())}&isTicker={(ticker ? "true" : "false")}";
    using var response = await client.GetAsync(url);
    var body = await response.Content.ReadAsStringAsync();
    return Results.Text(body, "application/json", Encoding.UTF8, (int)response.StatusCode);
});

app.Run();

JsonElement? FindRow(string? id)
{
    if (!File.Exists(centerPath))
        return null;
    using var doc = JsonDocument.Parse(File.ReadAllText(centerPath));
    var wanted = string.IsNullOrWhiteSpace(id) ? "23" : id.Trim();
    foreach (var row in doc.RootElement.GetProperty("rows").EnumerateArray())
    {
        if (row.TryGetProperty("id", out var rowId) && rowId.GetString() == wanted)
            return row.Clone();
    }
    return null;
}

static string? StringOf(JsonElement row, string name)
{
    if (!row.TryGetProperty(name, out var value) || value.ValueKind is JsonValueKind.Null or JsonValueKind.Undefined)
        return null;
    return value.ValueKind == JsonValueKind.String ? value.GetString() : value.ToString();
}

static string? BlankToNull(string? value) => string.IsNullOrWhiteSpace(value) ? null : value.Trim();

// Swapnil's dashboard naming habit: "QA <story> C<command center id>". The proposal id is appended later.
static string? DefaultName(CreateLinkRequest body, string? rowId)
{
    if (!string.IsNullOrWhiteSpace(body.BusinessName)) return body.BusinessName;
    if (!string.IsNullOrWhiteSpace(body.StoryId)) return $"QA {body.StoryId.Trim()} C{rowId}";
    return null;
}

string NewProposalId()
{
    while (true)
    {
        var id = DateTime.Now.ToString("yyMMddHHmmss");
        if (proposalClock.TryAdd(id, 0))
            return id;
        Thread.Sleep(20);
    }
}

static string UniqueBusinessName(string? requested, string proposalId)
{
    var name = string.IsNullOrWhiteSpace(requested) ? "Swapnil Review Models" : requested.Trim();
    return name.Contains(proposalId, StringComparison.Ordinal) ? name : name + " " + proposalId;
}

static object BuildView(JsonElement root, JsonElement data, JsonElement row, Dictionary<string, object?> request, List<string> warnings, string? storyId, string? note)
{
    string? S(JsonElement el, string name) =>
        el.TryGetProperty(name, out var v) && v.ValueKind == JsonValueKind.String ? v.GetString() : null;

    int? Code(JsonElement el, string name) =>
        el.TryGetProperty(name, out var v) && v.ValueKind == JsonValueKind.Number ? v.GetInt32() : null;

    var returned = Code(data, "commandCenterCode");
    var expected = int.TryParse(StringOf(row, "id"), out var parsed) ? parsed : (int?)null;
    if (expected != null && returned != null && expected != returned)
        warnings.Add($"QA matched command center {returned}, not the row you picked ({expected}). Trust the returned code. The payload did not land on that row.");

    return new
    {
        createdAt = DateTimeOffset.Now.ToString("o"),
        status = "Created",
        storyId = BlankToNull(storyId),
        note = BlankToNull(note),
        investmentId = root.GetProperty("investmentId").GetString(),
        istStatus = S(data, "istStatus"),
        completeInvestmentStatus = S(root, "completeInvestmentStatus"),
        businessName = S(data, "businessName"),
        salesProposalId = data.TryGetProperty("salesProposalID", out var pid) ? pid.ToString() : request["salesProposalId"]?.ToString(),
        portalLink = S(data, "portalLink"),
        commandCenterCode = returned,
        expectedCommandCenterId = expected,
        fundListName = S(data, "fundListName"),
        eligibleFundListPath = S(data, "eligibleFundListPath"),
        fundListExperience = S(data, "fundListExperience"),
        modelExperience = S(data, "modelExperience"),
        planDefaultExperience = S(data, "planDefaultExperience"),
        planElectionExperienceFFR = S(data, "planElectionExperienceFFR"),
        planElectionExperienceAFCA = S(data, "planElectionExperienceAFCA"),
        satelliteFundExperience = S(data, "satelliteFundExperience"),
        mappingAllowed = S(data, "mappingAllowed"),
        managedAccountAllowedDefault = S(data, "managedAccountAllowedDefault"),
        request,
        warnings
    };
}

async Task<List<JsonElement>> ReadRuns()
{
    await runsLock.WaitAsync();
    try
    {
        if (!File.Exists(runsPath))
            return [];
        using var doc = JsonDocument.Parse(await File.ReadAllTextAsync(runsPath));
        return doc.RootElement.ValueKind == JsonValueKind.Array
            ? doc.RootElement.EnumerateArray().Select(e => e.Clone()).ToList()
            : [];
    }
    finally
    {
        runsLock.Release();
    }
}

async Task AppendRun(object view)
{
    await runsLock.WaitAsync();
    try
    {
        var runs = new List<JsonElement>();
        if (File.Exists(runsPath))
        {
            using var existing = JsonDocument.Parse(await File.ReadAllTextAsync(runsPath));
            if (existing.RootElement.ValueKind == JsonValueKind.Array)
                runs.AddRange(existing.RootElement.EnumerateArray().Select(e => e.Clone()));
        }
        using var added = JsonDocument.Parse(JsonSerializer.Serialize(view));
        runs.Insert(0, added.RootElement.Clone());
        if (runs.Count > 1000)
            runs = runs.Take(1000).ToList();
        await File.WriteAllTextAsync(runsPath, JsonSerializer.Serialize(runs, new JsonSerializerOptions { WriteIndented = true }));
    }
    finally
    {
        runsLock.Release();
    }
}

record CreateLinkRequest(
    string? CombinationId,
    string? InstallationType,
    string? PlanType,
    string? ManagedAccountProvider,
    string? BusinessName,
    string? AdvisorFirstName,
    string? AdvisorLastName,
    string? AdvisorEmailAddress,
    string? StoryId,
    string? Note);

record StatusRequest(string? Status, string? Note);
