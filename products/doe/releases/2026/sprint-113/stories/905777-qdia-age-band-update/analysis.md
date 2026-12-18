# Analysis — screens ↔ PDFs ↔ products (905777)

## Screen traceability

| Screen ID | Name (Unqork / UX) | Advisor | Sponsor | i(k) | Group | Change |
| --- | --- | --- | --- | --- | --- | --- |
| SCR-01 | Sales Portal → create plan | ● | — | ● | ● | Criteria pick product + lineup type |
| SCR-02 | Fund List tabs | ● | ? | ● | ● | Leads to lineup choice |
| SCR-03 | Hybrid/lineup confirmation + **QDIA age table** | ● | ? | ● | ● | **Primary** — sub-header + 5 rows |
| SCR-04 | Advisor Review | ● | — | ● | ● | Confirm table if rendered |
| SCR-05 | Sponsor client Review | — | ● | ● | ● | Confirm sponsor parity |
| SCR-06 | Almost done / Preparing documents | ● | ● | ● | ● | Loader only |
| SCR-07 | DocuSign packet | ● | ● | ○ notice | ● | Group: QDIA Notice PDF |
| SCR-08 | Completed Docs email | — | ● | ○ notice | ● | Group: attachment PDF |

○ notice = QDIA Notice **not** required for i(k) per AC.

**?** = sponsor fund-lineup revisit — confirm in QA; advisor may own fund selection in Sales Portal + advisor spine.

## PDF traceability (909063)

| PDF template | UI lineup trigger (expected) | Group notice | i(k) notice |
| --- | --- | --- | --- |
| CoPilotHybridFeeQDIA.pdf | Essentials Fee Based · Hybrid | Yes | No |
| CoPilotPassiveFeeQDIA.pdf | Essentials Fee Based · Passive | Yes | No |
| CoPilot25bpsQDIA.pdf | Essentials Level · 25 bps | Yes | No |
| CoPilot50bpsQDIA.pdf | Essentials Level · 50 bps | Yes | No |
| CoPilotRaymondJamesQDIA.pdf | RJ advisor/group products | Confirm | Confirm |
| CopilotOneDigitalQDIA.pdf | One Digital | Confirm | Confirm |
| Sharebuilder*QDIA.pdf (×4) | ShareBuilder glidepath sleeves | Confirm G2 | Unlikely IK |

## Expected band content (all surfaces)

Same table on **SCR-03** and **Group QDIA Notice PDF**:

| Label | Birth years |
| --- | --- |
| Income | 1900 – 2022 |
| Conservative | 2023 – 2031 |
| Moderate | 2032 – 2041 |
| Growth | 2042 – 2051 |
| Aggressive | 2052 – |

Sub-header text must include **as of 1/1/2027**.

## PAS / Cliff checklist (Group)

When application works in QA:

1. Complete Group plan through DocuSign or at least document generation.
2. Compare **QDIA Notice** in DocuSign, Completed Docs email, and Cliff export.
3. Verify **Adoption Agreement** and other PEK docs **unchanged** except notice swap (regression).
4. Record `portfoliosmodelid_code` in submission JSON vs fund lineup choice.