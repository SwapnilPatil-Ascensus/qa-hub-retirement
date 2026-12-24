# Baseline PDF locations — BAML RCMA (908357)

Use these when you need the **Before** (PRO / Sept 2026 brochure) copy or the **blank template** with AcroForm fields.

## Names used in 909311 analysis

| Label | Role | Pages (approx.) |
| --- | --- | --- |
| **bamlRCMA (1).pdf** / **bamlRCMA (PRO CURRENT)** | Production template today (Sept 18, 2026 brochure) | 92 |
| **Merrill Small Business 401(k) Package (Ascensus Copy) January 2027 Version.pdf** | New Ascensus copy on SharePoint (Jan 4, 2027 brochure) | 94 |
| **BamlRCMAWithData_-_After.pdf** | Model output with masked data (your evidence) | 94 |

## SharePoint / ticket tracking

| Story | Ticket list item | Content |
| --- | --- | --- |
| **908357** | [Group 1 Ticket Tracking ID **73**](https://ascensus0.sharepoint.com/sites/DigitalOnboarding/Lists/Group%201%20%20Ticket%20Tracking/DispForm.aspx?ID=73) | Jan 2027 package link (“document” in AC) |
| **850005** | [Group 1 Ticket Tracking ID **62**](https://ascensus0.sharepoint.com/sites/DigitalOnboarding/Lists/Group%201%20%20Ticket%20Tracking/DispForm.aspx?ID=62) | Sept 2026 BAML Agreement Update (408b2, ADV2A, ADV2B) |

Aashay’s email attachment name (per 909311 discussion): **Merrill Small Business 401(k) Package (Ascensus Copy) January 2027 Version.pdf**.

## In this QA Hub folder

| Path | What |
| --- | --- |
| `evidence/pdf/bamlRCMA_PRO_Before_Blank.pdf` | **Before** — PRO `bamlRCMA (1)` blank (92 pp.) |
| `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` | **After** — stub with masked merge (94 pp.) |
| `reference/Merrill_Small_Business_401k_Retirement_Program_Agreement_Prod.pdf` | Alternate PRO export (92 pp., not byte-identical to bamlRCMA blank) |
| `evidence/text/*-extract-full.txt` | PdfPig full extracts for both |
| `evidence/reference-screens/item2-*.png` | Side-by-side Item 2 review |

**Before WithData** was not available from production; QA uses **blank PRO Before** + **After WithData** for content and merge verification (see `PDF-COMPARE.md`).

## Production checkout (Swapnil only)

After roll, RCMA also surfaces in **DCA Plan Documents** (BAML only) — see `knowledge/team-white/02-doe-product-and-business/Integration-of-Onboarding-Documents-into-DCA.md`. Agents do **not** open PRO for this story.