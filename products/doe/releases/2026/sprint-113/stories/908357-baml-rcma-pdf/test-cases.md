# Test cases — 908357 BAML RCMA (retest 2026-12-24)

**Pair:** `PROD_WithData_Sep2026_Brochure.pdf` vs `BamlRCMAWithData_After_Jan2027.pdf` (both with sponsor data).

| ID | Case | Result |
| --- | --- | --- |
| TC-908357-003 | Six merge fields populated p.3–4 | **Pass** |
| TC-908357-004 | PROD RCMA Application has plan/sponsor/EIN | **Pass** |
| TC-908357-005 | Release RCMA Application has plan/sponsor/EIN | **Pass** |
| TC-908357-006 | Brochure cover Sept 18 2026 → Jan 4 2027 | **Pass** |
| TC-908357-007 | Page count 92 → 94 | **Pass** |
| TC-908357-008 | Item 2 FSA / Analytics interim | **Pass** |
| TC-908357-009 | Agreement substance unchanged | **Pass** |
| TC-908357-010 | PROD vs release WithData compare | **Pass** (brochure-only delta) |
| TC-908357-011 | Sertifi stamp unsigned vs signed | **Pass (expected)** |
| TC-908357-012 | Same mask bytes PROD vs release | **N/A** (different sample plans) |
| TC-908357-013 | G2 BAML E2E | **N/A** |

**QA task 909061:** PDF-only **Pass** for story scope.