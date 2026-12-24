# PDF compare — retest with both files **with data** (2026-12-24)

## Files

| | Path | Pages | SHA256 |
| --- | --- | ---: | --- |
| **PROD (current)** | `evidence/pdf/PROD_WithData_Sep2026_Brochure.pdf` | 92 | `f6071142a90ac90054e22ae34bd0cf5a5fab0fc5ecb2df084674376b073a090a` |
| **Jan 4 2027 release** | `evidence/pdf/BamlRCMAWithData_After_Jan2027.pdf` | 94 | `8f5562a1e3d2585adbc95211a6c4a3580b3e2e360e3585cec3a433ae7537a84c` |

Blank PRO template (`bamlRCMA_PRO_Before_Blank.pdf`) is **reference only** — primary compare is **WithData** pair above.

## Story 908357 verdict

| Check | Result |
| --- | --- |
| Brochure effective **Jan 4, 2027** | **Pass** (p.42) |
| Item 2 interim disclosure update | **Pass** (p.43) |
| Extra history section | **Pass** (p.44+ on release only) |
| Agreement / 408(b)(2) substance | **Pass** (PROD has DocuSign envelope header) |
| Six field mapping | **Pass** (both populated; see below) |
| Page count 92 → 94 | **Pass** |

## Sponsor data (not identical between samples)

PROD PDF uses a **production signed plan** (Sharp IQ Consulting sample). Release PDF uses **QA stub** plan (Baml RCMA LLC). Values differ; **field slots** match. See `reference/FIELD-MAPPING-RETEST.md`.

## Sertifi / sign block

- Release stub: `[[SertifiSStamp_1]]` on unsigned generate.
- PROD: fiduciary name + signature date; DocuSign envelope ID on pages.

## Visual evidence

Screenshots are **rendered from these PDFs**: `evidence/pdf-pages/*-annotated.png` (see HTML **Visual review** tab).

## Extracts

- `evidence/text/PROD_WithData-extract-full.txt`
- `evidence/text/After_WithData-extract-full.txt`