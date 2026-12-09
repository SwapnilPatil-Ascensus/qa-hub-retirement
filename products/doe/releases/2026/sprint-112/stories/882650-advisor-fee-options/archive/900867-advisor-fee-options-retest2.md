Task 900867 (story 882650) - QA retest 2, 2026-12-03 evening. Paste-ready. Nothing was posted to TFS by the agent.

**What changed in this pass**
The first pass left some app values blank. This pass created three new onboardings and filled every value that feeds the Advisor Fee Options and Elections form: 0.5% asset-based fee, dealer name, dealer CRD, RIA payment contact (name, EIN, account number), address with line 2, and the advisor phone. Advisor phone for the SMS code was (714) 307-4266. The advisor lookup by CRD 6249274 returns A. Reiley Crosby, GREENSPRING ADVISORS, LLC, phone (443) 564-4600. The advisor email was retyped after the lookup.

**Plans**

| Form | Plan | Onboarding | State |
| --- | --- | --- | --- |
| Individual(k) (IK-02) | 550172 | 85e96009-0fff-4809-9046-3e1ee2f9dc79 | Complete |
| Essentials Group (GRP-02) | 550174 | 5e8a7214-caf5-43dd-888e-46c02fa40e3b | Complete |
| Raymond James Group (RJ-02) | 550175 | 77d4b943-331e-4fb5-8306-1566db8532f3 | Complete |

**Result: still Fail on field mapping. Populating every value did not change the outcome.**

1. IK-02 (550172): Plan fee 0.5, firm name, EIN, advisor name, CRD, account number, address, and phone all merge into the PDF. The Option 2 checkbox is still unchecked. This confirms the IK-01 defect with a fully populated plan.
2. GRP-02 (550174): the Essentials Group fee form is blank again. Plan Name, Plan ID, Option 1, Option 2 and its percent, Section A, and every checkbox are empty, on the advisor DocuSign copy, the sponsor DocuSign copy, and the emailed signed PDF (324,954 B).
3. RJ-02 (550175): the Raymond James form is blank except the 3(38) checkbox, which is checked. Plan Name, Plan ID, Option 1, Option 2, and Section A are empty on the advisor DocuSign copy, the sponsor DocuSign copy, and the emailed signed PDF (393,639 B). Envelope 91B72411-F9C6-855A-81EF-6278BEC603B5.
4. Advisor's Firm Phone Number on IK-02 shows the CRD phone 4435644600, not the dealer phone typed in the app. Advisor Name on the PDF is the CRD name, not typed input.

**Not repeated this pass:** Cliff export (the emailed PDF matched Cliff byte for byte on the first pass), Option 1 flat-dollar path.

**Question for Aashay Bhargava:** are the Group and Raymond James merge fields wired in QA? The Adoption Agreement in the same Group envelope merged. Only the Advisor Fee form is blank. And should the IK Option 2 checkbox be driven by the same value that fills the percent?

Evidence: `releases/2026/sprint-112/stories/882650-advisor-fee-options/evidence/IK-02/`, `GRP-02/`, `RJ-02/`.
