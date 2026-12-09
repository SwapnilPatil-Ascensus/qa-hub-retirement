# Paste into TFS 900867 (story 882650) — Group and Raymond James

QA only. TFS was not updated from this run.

## GRP-01 — plan 550163 — Fail (template present, merge empty)

Ascensus Essentials Group, client QA SWP 1203 G22 FeeForm Group, onboarding 4b27dc89-2f0e-4331-9f03-2b15e45c95b0. Complete in QA (15 documents). Welcome 3:33 PM, Completed Docs 3:32 PM. Cliff EDMS_QA Doc 36575099, ADVISOR FEE OPTIONS, 3 pages.

The PDF is UFE Advisor Fee Options and Elections iTags (Rev. 9/2026). Every data-merge field and checkbox is blank on the advisor DocuSign copy, the sponsor DocuSign copy, and the Cliff copy. The Adoption Agreement in the same envelope did merge.

## RJ-01 — plan 550164 — Fail (template present, merge empty except 3(38))

Raymond James 3(38) Group, client QA SWP 1203 G22 FeeForm RJ, onboarding 146e8ab2-0092-4856-bc87-ec643542a86c. Same onboarding was resumed after the advisor signed. Sponsor signed 5:53 PM (signing_complete). CommandId 6 Final 5:53:56 PM. 5 documents in dbo.Document. Cliff EDMS_QA 4/4 COMPLETE, Doc 36578083, ADVISOR FEE OPTIONS, 2 pages. Completed Docs email 5:53 PM (Advisor Fee Option Form.pdf). Welcome 5:54 PM. Envelope 66FC2741-70C0-859D-8019-3ECDFAC7032C.

The PDF is UFE Advisor Fee Options and Elections h.PAI Raymond James iTags (Rev. 9/2026). Checked on the sponsor DocuSign PDF, the completed-email PDF, and Cliff:

- Plan Name, Plan ID, Option 1, Option 2 (0.5% from the UI does not appear), and Section A payment fields are blank.
- Section B 3(38) Investment Manager checkbox is checked.
- Advisor and Employer signatures are both stamped 12/3/2026. Name and Title lines stay blank.

## IK-01 reminder — plan 550158

Option 2 checkbox stays unchecked while 0.5% is populated (Cliff Doc 36570232). Firm phone shows the CRD phone.

Evidence folders: evidence/IK-FeeBased, evidence/Group-Ascensus, evidence/Group-RJ.
