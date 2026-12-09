# Paste comment — Task 887606 (Group 1 retest)

Not posted by the agent. Parent **879035** stays open. Paste into TFS task **887606**.

---

## Summary

Retest completed 20 November 2026 in QA project **smallbusinessonboarding-qa**. Acceptance used for this pass: **masked / blank / hatched = Pass**; **cleartext typed value = Fail**.

Eight Group 1 combinations were created (Transfer and Startup across Ascensus BF, Ameriprise, JPM BF, Ascensus Daily, Amundi Daily). Matched LogRocket sessions were reviewed in part. **Defect to call out: Feedback “Additional Comments” free text is cleartext** (confirmed on plan 542636). Sensitive fields reviewed so far (owner/spouse SSN, address, accounts, State dropdowns, funding inputs where applicable) show as masked or blank.

Full HTML record with screenshots: `retest-2026-11-20/deliverables/Retest-2026-11-20-Group1-Group2-LogRocket.html`

## Plans (plan id + onboarding id + LogRocket)

| Run | Partner / combo | Plan | Onboarding | DB | LogRocket |
| --- | --- | --- | --- | --- | --- |
| G1-A | Ascensus BF Transfer | **542636** | `21448846-45a5-4739-9e7e-ba9ff6ce757d` | Final / 4 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 |
| G1-B | Ascensus BF Startup | **542637** | `f604c629-12b3-4191-8ae7-aeca799399b8` | Final / 4 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faee-a8e4-7038-993d-3a7fc5696e64/0 (shared B/C/D) |
| G1-C | Ameriprise Transfer | **542638** | `2c13f306-9c3a-4482-a52d-60cb04dedac4` | Final / 4 | same shared session |
| G1-D | Ameriprise Startup | **542639** | `20d2fab7-9647-4f47-b0e8-e1d93b2300e0` | Final / 4 | same shared session |
| G1-E | JPM BF Transfer | **542640** | `0ce6e931-0972-4614-9d49-d66f1f634de1` | Final / 4 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb13-1d88-7dec-a71f-94cd7d746c0f/0 |
| G1-F | JPM BF Startup | **542641** | `377b39de-8a46-4a24-a46e-d70a8a34a4d1` | Final / 4 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb1f-8431-7b54-afae-eb42f4c242ba/0 (shared F/G) |
| G1-G | Ascensus Daily Transfer | **542642** | `513eb92c-2ae6-4493-8cd9-c07967b356e0` | Not final (stopped at Funding before fixture) | same as F/G |
| G1-H | Amundi Daily Transfer | **542645** | `dbc86985-8676-4b5b-a83f-4fc056c00ba3` | Final / 5 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb6d-f032-7335-a641-9d47af5568f2/0 and https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb85-36d9-720d-9322-28d4b4929752/0 |

## Findings (Group 1)

- **Fail:** Feedback Additional Comments is cleartext (G1-A evidence). Same pattern risk on other runs where a comment was typed.
- **Pass (reviewed samples):** Owner/spouse SSN, DOB, address, accounts, State dropdowns, eligibility — masked or hatched/blank.
- **Pass (samples):** Advisor firm / client business / dealer CRD / funding field chrome (G1-G) — masked or hatched.
- Session list displays **business name** + onboarding id (question for product: acceptable?).
- DocuSign UI is generally **not** in the Unqork replay (envelopeId may appear on URL). Confirm expected.
- Network panel bodies not fully audited this pass.

## Questions still open for product / Matt

Q1 headings, Q3 fund lineup, Q5 OTP last-four (Group 2), Q6/Q10 session list business name, Q7 network bodies, Q8/Q12 DocuSign scope, Q9 validation/date picker text, **Q11 feedback free text**.

## Evidence location

`releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/retest-2026-11-20/evidence/` and the HTML deliverable above. No cleartext SSN, account number, OTP, or resume token is copied into comments.
