# 908357 — BAML RCMA Agreement Update (effective 1/4/2027)

**Type:** PDF-only QA (stub / model) · Sprint **113** · Group **2** BAML  
**Story:** [908357](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/908357)  
**QA task:** [909061](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909061) (Swapnil)  
**Analysis:** [909311](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909311) (Aashay, Done)  
**Stub testing:** [911189](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/911189) (Himanshu)

**Prior rollout (same document family):** [850005](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/850005) — New RCMA Document 9/18/2026 (Done, PRO via [TrakIT 28809](https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/[TrakIT---28809]-[Team-Ravens]---[New-RCMA-&-Allow-expanded-characters]---[09-16].aspx)). QA task [853961](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/853961).

## Constraint (this sprint)

Group 2 BAML QA app is **not available** — **PDF-only** compare:

- **PROD with data:** `evidence/pdf/PROD_WithData_Sep2026_Brochure.pdf` (92 pp., Sept 2026 brochure).
- **Jan 4 2027 release with data:** `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` (94 pp.).

Screenshots in the HTML report are **rendered from these PDFs** (`evidence/pdf-pages/*`), not chat images.

## Open first

| File | Purpose |
| --- | --- |
| `908357-BAML-RCMA-PDF-QA-Report.html` | Report — **Visual review** tab (PDF page shots + red/blue change boxes) |
| `reference/FIELD-MAPPING-RETEST.md` | PROD vs release field table + Sertifi note |
| `PDF-COMPARE.md` | After PDF vs PRO baseline / 850005 deltas |
| `test-cases.md` | Cases for 909061 |
| `909061-tfs-comment.html` | Paste-ready TFS Discussion (verdict + embedded PDF snapshots) |
| `reference/FIELD-MAP.md` | Six merge fields (from 909311) |
| `reference/BASELINE-PDF-LOCATIONS.md` | Where **Before** / PRO PDFs live |
| `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` | Your **After** stub output (copied in) |
| `source/` | TFS read-only exports |

## YAML / stub request (not in QA Hub)

QA Hub does **not** contain the BAML RCMA stub YAML. Task **911189** says to use the **existing onboarding request** for stub testing. Field names are documented in `reference/FIELD-MAP.md` (same six names on both Jan 2027 and PRO templates per 909311).

**Where to look on your machine:**

| Location | Notes |
| --- | --- |
| Onboarding solution / Unqork **Disclosures and Notices : Generate PDF API** module `68907ad81933d4fa3329c290` | Promoted with 850005 (TrakIT 28809) |
| Stub pipeline task **911189** | Onboarding request / YAML for Generate PDF API (not stored in Hub) |
| `retirement-tfs\Onboarding\...\TestData\` | Automation JSON (e.g. `BAMLGroupOnboardingDataWithFunds.json`) — **not** the RCMA PDF stub file |

If you have a local `BamlRCMAWithData` YAML or JSON, copy it into `reference/stub-request/` and note the path in `PDF-COMPARE.md`.

## Re-pull TFS

```powershell
.\products\ist\scripts\Get-Story.ps1 -Id 908357 -OutDir .\products\doe\releases\2026\sprint-113\stories\908357-baml-rcma-pdf\source\908357
.\products\ist\scripts\Get-Story.ps1 -Id 909311 -OutDir .\products\doe\releases\2026\sprint-113\stories\908357-baml-rcma-pdf\source\909311
.\products\ist\scripts\Get-Story.ps1 -Id 911189 -OutDir .\products\doe\releases\2026\sprint-113\stories\908357-baml-rcma-pdf\source\911189
.\products\ist\scripts\Get-Story.ps1 -Id 850005 -OutDir .\products\doe\releases\2026\sprint-113\stories\908357-baml-rcma-pdf\source\850005
```

## Roll to PRO — Sunday 2027-01-03

| File | Purpose |
| --- | --- |
| `ROLL-TO-PRO-2027-01-03.md` | Day-of summary + test data + handoff |
| `MANUAL-STEPS-PROD-BAML-RCMA-E2E.md` | Full PRO BAML IK steps + screenshots |
| `PDF-VERIFICATION-PRO-CHECKLIST.md` | What to verify on signed Combined PDF |
| Report tab **ROLL TO PRO** | Checklist + reference crops (after `build-report.ps1`) |
| `evidence/PRO-checkout/` | Drop PRO Combined PDF here (gitignored if large — use chat) |

## Rebuild report

```powershell
.\products\doe\releases\2026\sprint-113\stories\908357-baml-rcma-pdf\build-report.ps1
```