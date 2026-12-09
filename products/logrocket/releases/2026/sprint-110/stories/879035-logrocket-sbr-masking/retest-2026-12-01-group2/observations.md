# Observations — Group 2 retest 2026-12-01

## BAML IK — LogRocket UI

| Field | Typed | LR | Verdict |
| --- | --- | --- | --- |
| Owner name | Yes | Hatched | Masked — Pass |
| Owner SSN | Yes | Lorem ips | Masked — Pass |
| Owner DOB | Yes | Hatched | Masked — Pass |
| Owner email / address | Yes | Lorem / hatch | Masked — Pass |
| Spouse name / SSN / DOB / address | Yes | Lorem / hatch | Masked — Pass |
| Bank routing | Yes | Lorem + hatch | Masked — Pass |
| Bank account | Yes | Lorem + hatch | Masked — Pass |
| Feedback comments | Yes | Lorem + hatch | OK |

Overall: **Pass**. No cleartext on scrubbed screens.

Session list name: **baml User** (not business name). Use Tab 2 for completed onboarding; Tab 1 is abandoned OTP.

OTP: always SQL `Get-QaOtp.ps1` for email and phone.

## Other flows

- ShareBuilder Group Add employee: deferred (no QA test card).
- ShareBuilder SoloK: purchase Success; welcome / LR pending.
