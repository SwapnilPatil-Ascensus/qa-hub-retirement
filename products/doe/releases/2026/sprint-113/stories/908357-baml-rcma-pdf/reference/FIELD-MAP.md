# AcroForm / merge field map — BAML RCMA

Source: TFS task [909311](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909311) (Dec 2026). Stub task [911189](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/911189) uses the same names.

## Fields (compare YAML / model → PDF)

| Field name | Pages | Purpose |
| --- | --- | --- |
| `legalPlanName` | 3, 4, 17, 21, 33, 39 | Plan name |
| `businessName` | 3, 4, 21 | Sponsor / business name |
| `businessAddress` | 3, 17, 19 | Business address |
| `businessEIN` | 4 | EIN on RCMA Application |
| `planFiduciary1` | 4, 19, 21, 39 | Fiduciary / signatory name |
| `SertifiSStamp_1` | 4, 21, 39 | E-sign stamp (read-only); stub may still show `[[SertifiSStamp_1]]` text |

## Observed merge on After evidence (2026-12-23)

From `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` (masked stub data — verify against your YAML values):

| Field | Sample on PDF (page 3–4) |
| --- | --- |
| `legalPlanName` | Baml RCMA LLC Ik Plan |
| `businessName` | Baml RCMA LLC |
| `businessAddress` | 1000 Brickell Ave … Miami FL 33131 |
| `businessEIN` | 84-2300000 |
| `planFiduciary1` | BAML RCMA |
| `SertifiSStamp_1` | Placeholder text `[[SertifiSStamp_1]]` still visible (unsigned stub) |

## Template note (909311)

Jan 2027 Ascensus copy and PRO **bamlRCMA** share the **same** field names and widget geometry. Main legal change is the **ADV-2A brochure** (Jan 4, 2027 vs Sept 18, 2026), not the field map.