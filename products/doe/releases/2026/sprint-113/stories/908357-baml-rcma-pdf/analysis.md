# Analysis — 908357 / 909061

Pulled read-only 2026-12-23. Sprint 113. **PDF-only** (no G2 BAML UI). **Retest:** PRO blank `bamlRCMA` (92 pp.) vs After stub (94 pp.) — see `PDF-COMPARE.md`.

## Intent

Replace BAML **RCMA / Merrill Small Business 401(k)** agreement package so sponsors see the **January 4, 2027** ADV brochure (and related disclosures), effective per product ticket [SharePoint ID 73](https://ascensus0.sharepoint.com/sites/DigitalOnboarding/Lists/Group%201%20%20Ticket%20Tracking/DispForm.aspx?ID=73).

## Lineage

```mermaid
flowchart LR
  A[850005 Sept 18 2026 RCMA] --> B[PRO bamlRCMA template]
  C[908357 Jan 4 2027 update] --> D[Ascensus Jan 2027 PDF]
  D --> E[Stub YAML masked PRO data]
  E --> F[BamlRCMAWithData After PDF]
  B --> G[Before stub optional]
  G --> H[PDF diff brochure only]
  F --> H
```

## Testing model (Swapnil)

| Step | Owner | Tool |
| --- | --- | --- |
| Mask PRO-shaped onboarding data | QA | Manual / existing mask rules |
| Feed **existing onboarding request** (YAML/JSON) | Himanshu **911189** | Generate PDF API stub |
| Compare output PDF | Swapnil **909061** | PdfPig / visual; field map |
| Full G2 walk | Later | When BAML QA app works |

## Key TFS artifacts

| ID | Role |
| --- | --- |
| 909311 | PDF diff + field mapping (Done) |
| 911189 | Stub testing Dev/QA (In Progress) |
| 909061 | QA Verification (In Progress) |
| 850005 | Prior RCMA release (Done) |

Full 909311 narrative is in `source/909311/story.md` (description).