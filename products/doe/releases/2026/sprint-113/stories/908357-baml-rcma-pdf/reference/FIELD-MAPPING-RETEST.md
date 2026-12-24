# Field mapping retest — PROD with data vs Jan 2027 release (2026-12-24)

## Files compared

| Label | File | Pages |
| --- | --- | --- |
| PROD (current) | `evidence/pdf/PROD_WithData_Sep2026_Brochure.pdf` | 92 |
| Jan 4 2027 release candidate | `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` | 94 |

## Important: sponsor values are different plans

PdfPig shows **different sponsor payloads** (not byte-identical mask). That is OK for **908357** — we verify **field slots** and **brochure legal text**, not that both PDFs used the same onboarding row.

| Field | PROD sample (signed plan) | Jan 2027 stub sample |
| --- | --- | --- |
| `legalPlanName` | Sharp IQ Consulting LLC Ik Plan | Baml RCMA LLC Ik Plan |
| `businessName` | Sharp IQ Consulting LLC | Baml RCMA LLC |
| `businessAddress` | 4183 Franklin rd … Murfreesboro TN | 1000 Brickell Ave … Miami FL |
| `businessEIN` | 41-2416403 | 84-2300000 |
| `planFiduciary1` | Vonedwin Watley | BAML RCMA |
| `SertifiSStamp_1` | Sign block + date 12/12/2026 on PROD | `[[SertifiSStamp_1]]` on unsigned stub |

**Mapping verdict:** **Pass** — all six logical fields appear on RCMA Application pages **3–4** (and repeat pages per 909311) in **both** PDFs.

## `[[SertifiSStamp_1]]` — what it is

- Template field **`SertifiSStamp_1`**: read-only AcroForm target for the **Sertifi / DocuSign** signature stamp on pages **4, 21, 39**.
- **Unsigned / QA-generated PDF:** you often still see literal text `[[SertifiSStamp_1]]` in the extract — no sponsor signature applied yet.
- **Signed PROD PDF:** fiduciary name and signature date print in the sign block; DocuSign envelope ID also appears in the header. That is expected production behaviour, not a mapping defect.

## Story 908357 scope check

| Story ask | Result |
| --- | --- |
| Jan 4 2027 ADV brochure | **Pass** — cover p.42, Item 2, +history p.44 on After only |
| Agreement / 408(b)(2) unchanged vs PROD | **Pass** — same substance; PROD has DocuSign header/footer on each page |
| Field map unchanged | **Pass** |
| Page count | **92 → 94** — **Pass** |

## Screenshots

Rendered from PDFs (not chat): `evidence/pdf-pages/*-annotated.png`