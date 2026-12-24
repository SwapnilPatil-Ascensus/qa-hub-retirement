# PRO RCMA PDF verification — 908357

Use on the **signed** Combined PDF from PRO (`PRO-908357-BAML-IK-Combined.pdf`). QA reference: `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` and annotated crops in the HTML report **Visual review** tab.

## Visual checklist (you or agent)

| # | Area | PDF page (release layout) | Pass if |
| --- | --- | --- | --- |
| 1 | Page count | whole doc | **94** pages (±0). **Fail** if **92** with only Sept 2026 brochure band |
| 2 | Brochure cover | ~**42** | Title band shows **January 4, 2027** (not September 18, 2026) |
| 3 | Item 2 Material Changes | ~**43** | Interim bullets include **FSA** incentive language and **Analytics** interim update (compare to `AFTER_p43-item2-annotated.png`) |
| 4 | Brochure history | ~**44**+ | Sept 18, 2026 update section present (release-only extra page vs old PROD) |
| 5 | Legal plan name | ~**3** | Matches business you typed (`PRO 908357 BAML IK 0103` or `{name} Ik Plan`) |
| 6 | Business name / address | ~**3** | Boston / `10 Fake Drive` / MA **02110** |
| 7 | EIN | ~**4** | **12-9990103** (hyphen optional on PDF) |
| 8 | Plan fiduciary | ~**4** | Non-empty; matches acknowledgement |
| 9 | Sertifi / signature | ~**4** | **Signed** with date — **not** literal `[[SertifiSStamp_1]]` |
| 10 | Agreement body | 1–41 | No unexpected blank critical sections (spot-check headers) |

## Agent validation (when you send the PDF)

Agent will:

1. Run page count + text extract (same approach as QA Walk A).
2. Search extracted text for `January 4, 2027`, `FSA`, and absent-only old Sept 2026 **cover** phrasing on p.42 band.
3. Compare brochure delta table to `PDF-COMPARE.md` (Pass = same **document change** as Jan 2027 release, with **your** sponsor values on p.3–4).
4. Update **ROLL TO PRO** checklist in `908357-BAML-RCMA-PDF-QA-Report.html`.

**Pass:** Items 1–4 and 9 meet release brochure expectations; 5–8 match your PRO test data.  
**Fail:** 92-page doc, Sept 2026 brochure date, old Item 2 only, or unsigned stamp on finished envelope.

## Reference images (QA — not PRO)

| QA crop | File |
| --- | --- |
| Jan 2027 cover | `evidence/pdf-pages/AFTER_p42-cover-annotated.png` |
| Item 2 release | `evidence/pdf-pages/AFTER_p43-item2-annotated.png` |
| Fields p.3–4 | `evidence/pdf-pages/AFTER_p03-fields-annotated.png`, `AFTER_p04-fields-annotated.png` |
| PROD old (contrast) | `evidence/pdf-pages/PROD_p42-cover-annotated.png` |

## Optional PRO vs QA sponsor values

Different business names between QA stub (`Baml RCMA LLC`) and PRO (`PRO 908357…`) are **expected**. Story cares about **template / brochure / merge slots**, not matching Sharp IQ PROD sample.