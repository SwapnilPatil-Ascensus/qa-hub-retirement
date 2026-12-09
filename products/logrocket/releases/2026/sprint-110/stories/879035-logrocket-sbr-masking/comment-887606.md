# Paste comment — 887606

Not posted. Parent 879035 stays open.

## Summary

QA Group 1, three plans, QA only. Each plan was filled on every field, advisor and sponsor, through DocuSign and the Welcome page. The replay does not handle the fields the same way on the three plans. All three fail the masking check.

## Plans

1. Ascensus Balance Forward. Business QA Birch Works. Plan 538341. Submission `6afb2c6a468a2286c92b32af`. Session https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e525-7cbf-7e76-b9da-0106f54ae108/0
2. Ameriprise. Business QA Cedar Mill. Plan 538527. Submission `6afb5496468a2286c92b4c78`. Session https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5c2-6ab1-77cd-98c3-f589cf6806c6/0
3. J.P. Morgan. Business QA Linden Press. Plan 538626. Submission `6afb5cbac99c606ffedaa6dd`. Session https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5e2-33bc-7dda-bc15-156c55db77f7/0

## How the replay treats the same fields

- Ascensus BF: landing name and email, participant name, and owner SSN, birth date, and address are masked. Firm review, plan date, sequence, EIN, NAICS, dates, business type, account numbers, the spouse screen, and successor name and email are empty boxes. Feedback free text is cleartext.
- Ameriprise: firm name, advisor name, establishment date, EIN, and NAICS are masked. Tax year end, business type, CRD, and address stay empty. The spouse name in the heading is cleartext.
- J.P. Morgan: EIN, NAICS, establishment date, plan date, SSN, birth date, address, account numbers, and successor name and email are masked. Last name, plan sequence, and participant names are cleartext. State dropdowns and the eligibility selects are empty.

## Same on all three

- The session list name is the business name.
- DocuSign pages are not in the replay.
- On Ascensus and Ameriprise the submission response body is cleartext, including the sponsor link auth string. The J.P. Morgan session shows the same submission GET and PUT. That response body was not expanded on this pass.

A bare-minimum Ascensus pass earlier the same day also failed (session https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e4f4-1ae6-78f5-bc02-98431c99397f/0, plan 538225).
