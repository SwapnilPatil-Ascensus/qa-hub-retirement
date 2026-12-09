# Scenario library (saved payloads for QA links)

Payload files: `Docs\scenarios\payloads\<key>.json`. Make links with:

```powershell
.\scripts\New-ScenarioLinks.ps1 -List                      # what is saved
.\scripts\New-ScenarioLinks.ps1 -Keys M1,M2 -ShowLinks     # fresh links
.\scripts\New-ScenarioLinks.ps1 -Show                      # reprint the last links
```

Each run gives a new `salesProposalId`. Links are kept only in `%TEMP%\ist-scenario-links.json`. Do not copy a link into a file. QA host only. Never Submit.

## Model screens (made for stories 890148 and 891374 on 2026-11-20)

All use Advisor Sold and Fee Based.

| Key | CC | What it covers | Install | Assets | Product / fiduciary |
| --- | --- | --- | --- | --- | --- |
| M1 | 23 | Custom models, 7 columns. Baseline for the Review model tables | Startup | 500,000 | Ascensus / None |
| M2 | 23 | Same, Transfer. Review also shows Transfer Plan Details | Transfer | 2,000,000 | Ascensus / None |
| M3 | 160 | ML 3(21). Models are shown (893804 rule) | Transfer | 2,000,000 | ML / 3(21) Merrill Lynch |
| M4 | 161-172 | ML 3(38), pick-one fund list | Startup | 500,000 | ML / 3(38) Merrill Lynch |
| M5 | 63-68 | Custom models, fixed fund list | Startup | 500,000 | Ascensus / 3(38) Mesirow |
| M6 | 41 | Fixed (predefined) models | Startup | 500,000 | Ascensus / 3(38) Creative Planning |
| M7 | 42 | Pick-one model | Startup | 500,000 | Ascensus / 3(38) Focus Partners |
| M8 | 97-98 | Fixed model, single model as default | Startup | 500,000 | Cetera Retire / 3(38) Cetera |

Only M1 (CC 23, Custom) has been walked to Review. Fixed and PickOne have not.

The walk for M1: blank fund list, add six funds, models Yes, fill the grid so each column totals 100, rebalance, plan default (individual fund), plan election, save favorite No, Review. Steps and values are in the 891374 story folder, `MODEL-TABLE-HEADERS-TEST.md`.

## Hide models Edit on Review (story 893804)

| Key | CC | Case | Expected on Review |
| --- | --- | --- | --- |
| S1 | 160 | Startup 500,000 | Model Portfolios card, no Edit |
| S2 | 160 | Startup 2,000,000 | No Edit |
| S3 | 160 | Transfer 500,000 | No Edit |
| S4 | 160 | Transfer 2,000,000 | Models question shown, Edit shown after Yes |
| S5 | 160 | Transfer 2,000,000 | Answer Yes, create models, Edit shown |
| B1 | 160 | Transfer exactly 1,000,000 | Models shown (boundary) |
| C23 | 23 | Baseline, no skip | Edit shown |

## Add a scenario

1. Write the JSON in `Docs\scenarios\payloads\<key>.json` with the 14 required fields.
2. Run it once with the script. Check `CommandCenterCode` or `Matched`.
3. Add a row to this table: key, CC, what it covers, install, assets, product and fiduciary.
4. If the payload is made for a story, also copy it to that story's `payloads\` folder.
