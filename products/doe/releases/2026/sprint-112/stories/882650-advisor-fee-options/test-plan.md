# Test plan - 882650 (three forms)

Sprint 112. QA only. Do not update TFS. The comment draft is `900867-tfs-comment.html`.

## In scope

| Form | Sales Portal | Reference PDFs (before / after / production) |
| --- | --- | --- |
| Individual(k) | Individual(k) Plan, Ascensus, Daily, Advisor Sold, Fee Based, Startup | `pdf-library/IK-Individual-k/1-`, `2-`, `3-` |
| Essentials Group | Group Plan, same picks, fiduciary provider not Raymond James | `pdf-library/GRP-Essentials-Group/1-`, `2-`, `3-` |
| Raymond James | Group Plan, same picks, fiduciary provider Raymond James | `pdf-library/RJ-Raymond-James/1-`, `2-`, `3-` |

Check one document, Advisor Fee Options and Elections, in DocuSign (pre-sign), in the completed-documents email and in Cliff (`EDMS_QA`).

## Out of scope

Level Commission, Direct Sold, LogRocket (other repo), PRO.

## Criteria

Derived from the three reference sets (see `Docs/REPORT-STANDARD.md` section 6):

1. **Template** matches AFTER: footer and revision, wording, Section A layout, removed blocks, page count.
2. **Merge fields** that PRODUCTION fills must be filled in QA: Plan Name and Plan ID (Group, RJ), Option 1 and 2 check boxes and amounts, Section A (8 fields), Advisor Name and Employer Name, signatures and dates.
3. **Same content** in DocuSign, email and Cliff. Only signing marks differ.
4. Items that are in PRODUCTION too (yellow SIGN HERE arrows, date placement) are baseline, not defects.

## Runs

| Run | Plan | Note |
| --- | --- | --- |
| IK-01, GRP-01, RJ-01 | 550158, 550163, 550164 | Run 1, 2026-12-03 |
| IK-02, GRP-02, RJ-02 | 550172, 550174, 550175 | Retest 2, every value populated |

## Verdict

| Result | Meaning |
| --- | --- |
| Pass | Template matches AFTER and every merge field PRODUCTION fills is filled, in all three outputs |
| Fail | Template matches but a merge field is missing, or the template is still BEFORE |
| Blocked | Sign-in, phone code or a missing reference PDF |

Do not write an OTP, token, password, or real SSN into any file.
