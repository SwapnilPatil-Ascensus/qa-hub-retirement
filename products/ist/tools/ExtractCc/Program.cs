using System.IO.Compression;
using System.Text.Json;
using System.Xml;

var repo = args.Length > 0
    ? args[0]
    : Path.GetFullPath(Path.Combine(AppContext.BaseDirectory, "..", "..", "..", ".."));

var xlsx = Path.Combine(repo, "Docs", "Command Center - IST.xlsx");
var outFile = Path.Combine(repo, "IstStudio", "App_Data", "command-center.json");

if (!File.Exists(xlsx))
{
    Console.Error.WriteLine("Missing " + xlsx);
    return 1;
}

Directory.CreateDirectory(Path.GetDirectoryName(outFile)!);

using var zip = ZipFile.OpenRead(xlsx);
var strings = ReadSharedStrings(zip.GetEntry("xl/sharedStrings.xml")
    ?? throw new InvalidOperationException("No shared strings."));

var sheet = zip.GetEntry("xl/worksheets/sheet1.xml")
    ?? throw new InvalidOperationException("No sheet1.");

var rows = ReadRows(sheet, strings);
if (rows.Count < 3)
{
    Console.Error.WriteLine("Expected a header row and data rows.");
    return 1;
}

var header = rows[1];
var map = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
foreach (var (col, value) in header)
{
    var key = value.Trim();
    if (key.Length > 0)
        map[col] = key;
}

string? Field(Dictionary<string, string> row, string name)
{
    foreach (var (col, headerName) in map)
    {
        if (!headerName.Equals(name, StringComparison.OrdinalIgnoreCase))
            continue;
        return row.TryGetValue(col, out var value) && value.Trim().Length > 0 ? value.Trim() : null;
    }
    return null;
}

var records = new List<Dictionary<string, string?>>();
for (var i = 2; i < rows.Count; i++)
{
    var row = rows[i];
    var product = Field(row, "productName");
    var id = Field(row, "istCommandCenterID");
    if (string.IsNullOrWhiteSpace(product) || string.IsNullOrWhiteSpace(id))
        continue;

    records.Add(new Dictionary<string, string?>
    {
        ["id"] = id,
        ["productName"] = product,
        ["channel"] = Field(row, "channel"),
        ["advisorCompensationModel"] = Field(row, "advisorCompensationModel"),
        ["levelCompensationBPS"] = Field(row, "levelCompensationBPS"),
        ["planType"] = Field(row, "planType"),
        ["fiduciaryServiceType"] = Field(row, "fiduciaryServiceType"),
        ["fiduciaryServiceProvider"] = Field(row, "fiduciaryServiceProvider"),
        ["fundListCrm"] = Field(row, "fundListCRM"),
        ["managedAccountProvider"] = Field(row, "managedAccountProvider"),
        ["managedAccountType"] = Field(row, "managedAccountTypeQDIA"),
        ["estimatedAssets"] = Field(row, "estimatedAssets"),
        ["custodialStructure"] = Field(row, "custodialStructure"),
        ["fundListExperience"] = Field(row, "fundListExperience"),
        ["modelExperience"] = Field(row, "modelExperience"),
        ["planDefaultExperience"] = Field(row, "planDefaultExperience"),
        ["managedAccountAllowedDefault"] = Field(row, "managedAccountAllowedDefault"),
        ["planElectionExperienceFFR"] = Field(row, "planElectionExperienceFFR"),
        ["planElectionExperienceAFCA"] = Field(row, "planElectionExperienceAFCA"),
        ["satelliteFundExperience"] = Field(row, "satelliteFundExperience"),
        ["fundListName"] = Field(row, "fundListName"),
        ["eligibleFundListPath"] = Field(row, "eligibleFundListPath"),
        ["planDefaultType"] = Field(row, "planDefaultType"),
        ["modelDefaultType"] = Field(row, "modelDefaultType"),
        ["planDefaultElection"] = Field(row, "planDefaultElection"),
        ["planDefaultTargetDateAutoTransfer"] = Field(row, "planDefaultTargetDateAutoTransfer"),
        ["forfeitureInvestment"] = Field(row, "forfeitureInvestment"),
        ["afcaInvestment"] = Field(row, "afcaInvestment"),
        ["mappingAllowed"] = Field(row, "mappingAllowed")
    });
}

var payload = new
{
    source = "Docs/Command Center - IST.xlsx",
    sheet = "CommandCenter",
    extractedOn = "2026-11-13",
    note = "Indexed from the Command Center workbook. This is not the Excel-to-JSON generator. Each row is one IST shape. installationType is not a column here; the studio still sends it.",
    count = records.Count,
    rows = records
};

var json = JsonSerializer.Serialize(payload, new JsonSerializerOptions { WriteIndented = true });
File.WriteAllText(outFile, json);

Console.WriteLine($"rows {records.Count}");
Console.WriteLine("sample id 23: " + (records.FirstOrDefault(r => r["id"] == "23")?["productName"] ?? "(none)"));
Console.WriteLine("fundListExperience: " + string.Join(", ", records.Select(r => r["fundListExperience"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("modelExperience: " + string.Join(", ", records.Select(r => r["modelExperience"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("planDefaultExperience: " + string.Join(", ", records.Select(r => r["planDefaultExperience"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("planElectionExperienceFFR: " + string.Join(", ", records.Select(r => r["planElectionExperienceFFR"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("planElectionExperienceAFCA: " + string.Join(", ", records.Select(r => r["planElectionExperienceAFCA"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("satelliteFundExperience: " + string.Join(", ", records.Select(r => r["satelliteFundExperience"]).Where(v => v != null).Distinct().Order()));
Console.WriteLine("mappingAllowed: " + string.Join(", ", records.Select(r => r["mappingAllowed"]).Where(v => v != null).Distinct().Order()));
return 0;

static List<string> ReadSharedStrings(ZipArchiveEntry entry)
{
    var list = new List<string>();
    using var stream = entry.Open();
    using var reader = XmlReader.Create(stream, new XmlReaderSettings { DtdProcessing = DtdProcessing.Prohibit });
    while (reader.Read())
    {
        if (reader.NodeType != XmlNodeType.Element || reader.LocalName != "si")
            continue;
        using var si = reader.ReadSubtree();
        var text = new System.Text.StringBuilder();
        while (si.Read())
        {
            if (si.NodeType == XmlNodeType.Element && si.LocalName == "t")
                text.Append(si.ReadElementContentAsString());
        }
        list.Add(text.ToString());
    }
    return list;
}

static List<Dictionary<string, string>> ReadRows(ZipArchiveEntry entry, List<string> strings)
{
    var rows = new List<Dictionary<string, string>>();
    using var stream = entry.Open();
    using var reader = XmlReader.Create(stream, new XmlReaderSettings { DtdProcessing = DtdProcessing.Prohibit });
    while (reader.Read())
    {
        if (reader.NodeType != XmlNodeType.Element || reader.LocalName != "row")
            continue;

        var row = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        using var subtree = reader.ReadSubtree();
        while (subtree.Read())
        {
            if (subtree.NodeType != XmlNodeType.Element || subtree.LocalName != "c")
                continue;

            var reference = subtree.GetAttribute("r") ?? "";
            var column = Letters(reference);
            if (column.Length == 0 || ColumnNumber(column) > 29)
            {
                subtree.Skip();
                continue;
            }

            var type = subtree.GetAttribute("t");
            var value = ReadCellValue(subtree, type, strings);
            if (!string.IsNullOrWhiteSpace(value))
                row[column] = value.Trim();
        }

        if (row.Count > 0)
            rows.Add(row);
    }
    return rows;
}

static string? ReadCellValue(XmlReader cell, string? type, List<string> strings)
{
    string? raw = null;
    if (cell.IsEmptyElement)
        return null;

    using var subtree = cell.ReadSubtree();
    while (subtree.Read())
    {
        if (subtree.NodeType != XmlNodeType.Element)
            continue;
        if (subtree.LocalName is "v" or "t")
            raw = subtree.ReadElementContentAsString();
    }

    if (raw == null)
        return null;
    if (type == "s" && int.TryParse(raw, out var index) && index >= 0 && index < strings.Count)
        return strings[index];
    return raw;
}

static string Letters(string cellRef)
{
    var i = 0;
    while (i < cellRef.Length && char.IsLetter(cellRef[i]))
        i++;
    return i == 0 ? "" : cellRef[..i];
}

static int ColumnNumber(string letters)
{
    var n = 0;
    foreach (var ch in letters)
        n = n * 26 + (char.ToUpperInvariant(ch) - 'A' + 1);
    return n;
}
