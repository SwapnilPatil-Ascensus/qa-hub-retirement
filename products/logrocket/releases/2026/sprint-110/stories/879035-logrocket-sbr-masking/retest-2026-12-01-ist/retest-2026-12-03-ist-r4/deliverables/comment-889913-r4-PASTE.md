**IST 889913 - masking retest r4 (2026-12-03)**

Retested IST on QA with fresh links for all seven shapes (C23, M7, M8, H189, M2, S1, B1). H189, M2, S1 and B1 could not run on 12-02 (SSO) and ran today. Each flow was walked to Review with all sections expanded and the footer visible.

LogRocket (smallbusinessonboarding-qa, session 6-01a23bf6-c5e4-79de-9af0-93a08e4b8ef5): the first page "Welcome <advisor name>" is masked for all 7 shapes (it is readable in the live product, which is expected). The Review page sections are masked (hatched) for all 7 shapes. Result: **Pass** for masking.

Not verified: the Network request body (advisor name, email, business name in the landingpage call, seen in clear on 11-22/11-23). The Network tab has no rows in the replay, so I cannot repeat it. Please confirm that with the developers if needed.

Notes: Download a copy clicked on B1, C23, M7, M8; no Submit on any shape. M8 Review shows no value for the Administrative Fee Credit Account label (Forfeiture shows one value).

Attach: IST-Coverage-and-Results-r4-2026-12-03.docx (or .html + images).
