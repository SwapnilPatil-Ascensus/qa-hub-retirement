# Stand-up — findings to confirm (LogRocket masking)

**For:** Daily stand-up / product confirmation  
**Date prepared:** 22 Nov 2026 (for 23 Nov discussion)  
**Story:** 879035 · Tasks 887606 / 887607 / 887608  
**Environment:** QA only — `smallbusinessonboarding-qa`  
**Legend:** [00-LEGEND-abbreviations.md](00-LEGEND-abbreviations.md)

---

## Why this matters (one sentence)

We are clearing LogRocket for **production** so support can replay what a user did **without** seeing real PII/bank/secrets — only enough to reproduce in QA/Dev.

---

## Ask the team to confirm

### 1. Feedback “Additional Comments” = cleartext (main finding)

| | |
| --- | --- |
| **What** | After “You're all set”, the feedback modal free-text box is **readable** in LogRocket |
| **Seen on** | Group 1 Ascensus BF Transfer · BAML restart · ShareBuilder (all combos typed) · Group 2.2 Ascensus Sales Portal |
| **Risk** | User could type SSN, account #, phone, or other personal data into that box |
| **Checklist** | C7 / K1 / K6 / **Q11** |
| **Current QA stance** | Logged as finding. Per Paul: **observation — does not fail the combo** for this pass |
| **Need from team** | **Confirm:** leave as-is for prod, **or** mask / block this field before go-live? |

**Evidence (open the session video):**

| Where | Plan | LogRocket |
| --- | --- | --- |
| Group 1 Ascensus BF Transfer | 542636 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1faab-56e7-7c3e-9fd3-641e9b1ef17d/0 (~12:27) |
| Group 2 BAML | 542646 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1fb92-f651-7385-836d-9ea736122cec/0 (~30:31) |
| ShareBuilder | 542647+ | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a20433-433c-72df-9c01-756c7ddca054/0 |
| Group 2.2 Sales Portal | 542650 | https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a204e8-a6aa-747b-b150-2296e17e2002/0 (~10:59) |

Screenshots named `*CLEARTEXT*` under each package’s evidence / deliverables images.

---

### 2. Other findings / notes (not combo fails under current rules)

| # | Finding | Verdict today | Confirm? |
| --- | --- | --- | --- |
| A | **SSN typed but empty** in Ascensus Balance Forward replay (Group 1 pattern + Group 2.2) | Pass with note (blank accepted) | OK for prod, or should SSN always show as masked lorem? |
| B | **Session list** shows **business name** + onboarding id | Product question **Q6 / Q10** | Accept business name in LR list, or mask? |
| C | **DocuSign** UI usually **not** inside Unqork LogRocket recording | Product question **Q8 / Q12** | Expected? (DocuSign page itself shows PII on screen) |
| D | Phone OTP UI may show **last four** of phone (`***-***-4266`) | Product question **Q5** | Accept last-four? |
| E | Network / request bodies **not fully audited** this pass | Open **Q7** | In scope for this release? |
| F | Minor UI obs (e.g. duplicate non-IRA heading on one Ameriprise run) | Not a masking defect | FYI only |

---

### 3. What already looks good (so we don’t re-debate)

Across Group 1 samples, BAML funding, ShareBuilder, and Group 2.2 Sales Portal:

- Typed **SSN / DOB / EIN / NAICS / address / bank routing & account** (where the screen exists) → **masked or blank**
- ShareBuilder successor / employee roster PII → **masked or hatched**
- No cleartext OTP codes saved in QA docs; codes pulled from SQL in QA

**Overall combo results under current acceptance:** Pass or Pass-with-observation (feedback).

---

## Suggested stand-up outcome

Record one of:

1. **Feedback cleartext accepted for go-live** (document risk; users advised not to paste PII)  
2. **Must mask feedback free-text before prod** (dev ticket)  
3. **Defer** — more partners / IST / network audit first  

Also tick **Q5, Q6/Q10, Q8/Q12** if time.

---

## Pointers

| Doc | Use |
| --- | --- |
| [02-QA-REVIEW-coverage-matrix.md](02-QA-REVIEW-coverage-matrix.md) | Full scenario table + plan / onboarding / LR links |
| [00-LEGEND-abbreviations.md](00-LEGEND-abbreviations.md) | G1, BF, LR, K/C/Q codes |
| Detailed packages | `../retest-2026-11-20/deliverables/` · `../retest-2026-11-22-sharebuilder/deliverables/` · `../retest-2026-11-22-group22/deliverables/` |
