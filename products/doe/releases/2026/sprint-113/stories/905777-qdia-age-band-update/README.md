# 905777 — Glidepath Update · QDIA Age Band Update

**Type:** Research / analysis (pre-QA) · Sprint **113** · Group 2.2  
**Story:** [905777](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/905777)  
**Analysis:** [909063](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909063) (Aashay)  
**QA (later):** [909067](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909067) (Swapnil)

Application not working in QA yet — this folder is the **research pack** Aashay asked for: affected screens, PDFs, product matrix, gaps.

## Open first

| File | Purpose |
| --- | --- |
| `905777-QDIA-Age-Band-Research-Report.html` | Full report (tabs) + Word sibling |
| `RESEARCH.md` | Main research narrative |
| `analysis.md` | Screen ↔ PDF map |
| `test-cases.md` | Draft for 909067 |
| `source/905777`, `source/909063` | TFS read-only pull |

## Re-pull TFS

```powershell
.\products\ist\scripts\Get-Story.ps1 -Id 905777 -OutDir .\products\doe\releases\2026\sprint-113\stories\905777-qdia-age-band-update\source\905777
.\products\ist\scripts\Get-Story.ps1 -Id 909063 -OutDir .\products\doe\releases\2026\sprint-113\stories\905777-qdia-age-band-update\source\909063
```

## Rebuild report

```powershell
.\products\doe\releases\2026\sprint-113\stories\905777-qdia-age-band-update\build-report.ps1
```

KB baseline: `knowledge/onboarding-kb/doe/group2.2/` (QDIA screenshot `07-fund-lineup-qdia.png`).