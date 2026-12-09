# Paste into TFS task 887608 — Group 2.2 / Sales Portal (LogRocket masking)

LogRocket masking retest — Group 2.2 (Sales Portal → Ascensus IK Direct BF Startup). QA project **smallbusinessonboarding-qa**. Update 23 Nov 2026.

## Status table

| Item | Status | Notes |
| --- | --- | --- |
| Entry path | **Done** | QA Sales Portal → sponsor email → Unqork Ascensus IK · Direct Sold · Balance Forward · Startup |
| Plan / onboarding | **542650** | Onboarding `a7459d20-6dfc-485e-a2a5-5a7ff18286b6` · DocuSign `signing_complete` |
| Screen replay — business / EIN / NAICS / contact name / DOB / address | **Pass** | Masked or hatched |
| SSN (typed) | **Pass w/ note** | Empty in replay (same Ascensus BF pattern as Group 1) |
| Feedback Additional Comments (cleartext) | **Acceptable (observation)** | Same as G1/G2; does not fail the combo per team |
| Welcome email | **Pass** | Template A confirmed (~3:29 PM) — Next Steps + both Fort Washington addresses · investment provider · no fax |
| Network tab (Request Body / `blobData` cleartext) | **Open — Aashay / Matt** | Same Unqork Network ask; expanded `blobData` on this session |

## LogRocket

https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a204e8-a6aa-747b-b150-2296e17e2002/0  
Ascensus User · ~3:18 PM EST · ~11:08 duration · feedback ~10:59 scrub

## Bottom line

Group 2.2 UI masking for typed PII is good (Pass w/ feedback observation). Welcome template A OK. Open item: **Network Request Body** (Aashay + Matt). Leave task in To Do — tested; not moving to In Progress before vacation.
