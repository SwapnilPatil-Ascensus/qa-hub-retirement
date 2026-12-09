# 882650 - Revised Advisor Fee options form (Group 2.2)

**Open `882650-Advisor-Fee-Options-QA-Report.html`.** It is the record: story header, then three tabs (Individual(k), Essentials Group, Raymond James). The Word copy has the same content. This file is the index.

| | |
| --- | --- |
| Story | [882650](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/882650) |
| Dev task | [900865](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900865) Dev testing, Aashay Bhargava (Done) |
| QA deployment | [900866](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900866) Aashay Bhargava (To Do on 2026-12-03) |
| QA task | [900867](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900867) QA Testing, Swapnil Patil (In Progress) |
| PRO deployment | [900869](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900869) (To Do) |
| Sprint / env | 112 / QA only |
| Status | Six plans, all Complete. TFS not updated. Comment drafted in `900867-tfs-comment.html`. |

## Verdict

| Form | Plans | Template | Field merge | Overall |
| --- | --- | --- | --- | --- |
| Individual(k) | 550158, 550172 | PASS | FAIL: Option 2 checkbox unchecked (% and Section A merge) | FAIL |
| Essentials Group | 550163, 550174 | PASS | FAIL: every merge field blank | FAIL |
| Raymond James | 550164, 550175 | PASS | FAIL: blank, only the static 3(38) box ticked | FAIL |

Retest 2 (IK-02, GRP-02, RJ-02) typed every value and got the same result as run 1.

**PROD baseline (2026-12-03):** the old production templates merge all of these fields. The new templates fill less, so this is a regression. Yellow SIGN HERE arrows and the date under the signature are in PROD too, so they are baseline.

## Plans

| Run | Plan | Onboarding id | Form | Cliff doc |
| --- | --- | --- | --- | --- |
| IK-01 | 550158 | `da1ba645-709e-4704-95a3-a5366cfd852a` | Individual(k) | 36570232 |
| IK-02 | 550172 | `85e96009-0fff-4809-9046-3e1ee2f9dc79` | Individual(k) | search by plan |
| GRP-01 | 550163 | `4b27dc89-2f0e-4331-9f03-2b15e45c95b0` | Essentials Group | 36575099 |
| GRP-02 | 550174 | `5e8a7214-caf5-43dd-888e-46c02fa40e3b` | Essentials Group | search by plan |
| RJ-01 | 550164 | `146e8ab2-0092-4856-bc87-ec643542a86c` | Raymond James | 36578083 |
| RJ-02 | 550175 | `77d4b943-331e-4fb5-8306-1566db8532f3` | Raymond James | search by plan |

All six are in `Docs/PLAN-LEDGER.md`.

## Not checked

- Option 1 (flat dollar) path.
- "Check here if the automated advisor fee processing option will NOT be used" path.
- Balance Forward Individual(k) variant.

## Questions for Aashay

1. Are the iTag field names in the new templates mapped to the DOE payload? PROD merges, QA does not.
2. Is QA deployment 900866 complete?
3. Are the Per Capita / Pro Rata sub-boxes removed on purpose on Group and RJ?
4. Which phone should the Individual(k) Firm Phone show (it shows the advisor CRD phone)?

## Files

| File | Use |
| --- | --- |
| `882650-Advisor-Fee-Options-QA-Report.html` | **The report.** Three tabs, section menu in each tab |
| `882650-Advisor-Fee-Options-QA-Report.docx` | Same content for Word. 0.5 in margins, caption under every image |
| `900867-tfs-comment.html` | Paste-ready TFS comment (draft only) |
| `build-report.ps1` | Builds the HTML, the Word file and the comment. `-NoDocx` for HTML only |
| `build-images.ps1` | Builds `evidence/compare/` (strips and page pairs, PROD values masked) |
| `pdf-library/` | PDFs per form: BEFORE, AFTER, PRODUCTION 2026-12-03, QA run 1, QA retest 2. See `pdf-library/INDEX.md` |
| `COPY-PASTE-PROD-AND-QA-RUN-SHEET.md` | Data sheet for a manual run. It also holds the PRO rules. Do not copy PRO items into the report |
| `test-plan.md`, `test-cases.md`, `run-log.md`, `observations.md` | Working records |
| `reference/before`, `reference/after`, `reference/Prod -12032026` | Originals from Aashay and from production. Unchanged |
| `evidence/` | Screenshots, mail, exports per run. `evidence/compare/` is generated |
| `source/` | Read-only TFS pulls |
| `archive/` | Superseded IK-only report, the first Word reports, the first comment drafts |

Standard for this layout: `Docs/REPORT-STANDARD.md`.

## Sign-off

- [x] Every case has a result or says Not run
- [x] Every plan is in `Docs/PLAN-LEDGER.md`
- [x] The comment draft is in this folder
- [x] No password, token, OTP, or real SSN in any file
- [x] PROD values are masked in every image
- [x] Nothing was posted to TFS by the agent
