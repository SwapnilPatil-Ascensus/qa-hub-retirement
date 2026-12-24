# IST QA — create investment + deep link (default)

**QA only.** Use this instead of bookmarked `secure-qa` portal URLs when SecAuth or the partner portal is down. **Never commit portal `token=` links** to git or TFS.

## Flow

```mermaid
flowchart LR
  A[POST /investments JSON] --> B[investmentId]
  B --> C[Deep link on retsupport-qax]
  C --> D[Unqork IST screens]
```

1. **Create** — `POST https://internal-api-qa.ascensus.com/onboarding/api/investments` with the scenario payload (new `salesProposalId` each time). Swagger: same host `/onboarding/api/swagger/index.html`.
2. **Read** — Response / `GET investments/{id}` gives `investmentId`, `commandCenterCode`, `businessName`. Optional `portalLink` is for **normal** advisor entry only.
3. **Open** — Paste `investmentId` into a deep link (below). Sign in to Unqork if prompted (`Unqork Employee Login` or advisor session).
4. **Reuse** — Log ids in `qa-investment-registry.json` so you do not recreate the same scenario unless the investment is spent or polluted.

## Deep link templates

Replace `{investmentId}` with the GUID. Always use `style=ist-ascensus` and `userRole=Advisor`.

| Goal | URL |
| --- | --- |
| **Full workflow** (landing → lineup → models → …) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId={investmentId}&userRole=Advisor` |
| **Jump to Build a fund lineup** | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/istfundlineupopenarc/submission/6b1b1c5104a2a1493d35942c?investmentId={investmentId}&userRole=Advisor` |

Helper: `.\scripts\Get-IstDeepLink.ps1 -InvestmentId {guid} -Route FundLineup|LoadingPage`

## Portal link (legacy)

`GET investments/{id}` → `data.portalLink` → `secure-qa.ascensus.com/.../investments?token=...` → SecAuth → Unqork OIDC → usually `loadingpage`. **Same investment** as the deep link; only the front door differs. Old bookmarks fail when SSO is down, not because the id is invalid.

## Scenarios

Payload keys live in `Docs/scenarios/payloads/` (e.g. `C23.json`, `P42.json`, `H1.json`). Batch create:

```powershell
.\scripts\New-ScenarioLinks.ps1 -Keys @('C23','P42','H1')
```

Portal URLs print only to `%TEMP%\ist-scenario-links.json` (gitignored pattern — do not copy tokens into the repo).

## Registry

Reusable QA investments (no tokens): `Docs/qa-investment-registry.json`. Append after each create.

## When to use which route

| Story area | Prefer |
| --- | --- |
| Fund lineup add-search, upload, columns | **FundLineup** deep arc |
| Favorites, full path, Review, models after lineup | **LoadingPage** then walk |
| Review-only regression on existing data | Deep arc or loadingpage if you know the step; may need saved data on that id |

**Submit:** Stop unless Swapnil says to submit.