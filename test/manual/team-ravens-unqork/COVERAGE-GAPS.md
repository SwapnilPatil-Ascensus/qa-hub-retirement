# Coverage gaps — Team Ravens manual regression (living list)

**Filed TFS plan:** [910112](https://tfs.ascensus.com/tfs/PSG/Portfolio/_testPlans/define?planId=910112&suiteId=910113) · **36** cases (includes G1 negative/sanity + IST link setup). Descriptions use HTML tables; no repo paths.

## Covered in plan 910112

| Area | Cases | Notes |
| --- | --- | --- |
| G1 landings | 8 partners | Read-only smoke; LAND-08 State Farm included |
| G1 shared flows | Advisor, sponsor, dashboard | 3 |
| G2 BAML + ShareBuilder | 4 | Blocked when secure-qa auth fails |
| G2.2 Sales Portal | 3 email + 8 combos | Matrix not exhaustive (Newport, Digital, Star, etc.) |
| IST wizard | CC23 lineup, target date, favorites, Review | 4 |
| IST setup | Swagger CC23, Swagger ML CC160, Partner Dashboard | 3 (LINK-01..03) |

## Known gaps (not filed yet)

| Gap | Priority | Suggestion |
| --- | --- | --- |
| G1 landing **screenshots** in repo | P0 evidence | Capture on VPN → `_shared/reference-screens/g1/` |
| G2.2 matrix **more partners** | P1 | Add combos per `G22-SALES-PORTAL-MATRIX.md` as QA verifies |
| **Pick One** / fixed model CC rows | P2 | Add when Ravens picks standing row (e.g. Mercer fixed) |
| **DocuSign** G2 hard stops | P2 | JS automation exists; optional manual smokes |
| **LogRocket** masking | Separate | Story 879035 / logrocket product |
| **Shared Steps** in TFS | P2 | Sales Portal sign-in + synthetic persona modules |
| **Attachments** on TFS cases | P2 | Reference PNGs from `_shared/reference-screens` (manual or script) |
| G1 **LAND-09+** partners | As needed | Partner matrix in KB |

## Format / hygiene

- TFS steps: push script converts markdown bold to HTML `<B>` (not literal `**`).
- Description: links section + Preconditions / test data / create-investment blocks (not raw markdown in `<pre>`).
- Re-run after edits: `Export-AllTfsManualCases.ps1` then `Push-TfsManualRegression.ps1 -Update`.