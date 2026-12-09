# Test plan — Group 2 BAML IK retest (2026-12-01)

Story **879035** · Task **887607** · QA `smallbusinessonboarding-qa` only.

## Goal

Re-verify LogRocket UI masking for BAML Individual(k) in QA (`secure-qa` / `retsupport-qax`), document evidence, and keep the LogRocket session link for walkthroughs.

## Scope

| In | Out |
| --- | --- |
| BAML IK end-to-end UI + LR scrub | ShareBuilder Group Add employee (deferred — no card) |
| Owner/spouse PII, bank, feedback | Production LogRocket |
| Screenshots even on Pass | Auto-update TFS |
| SoloK partner-site purchase note | SoloK full LR (welcome pending) |

## Environment

- Entry: `https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik`
- Unqork: `retsupport-qax` · `style=baml`
- OTP: `doe-qa-automation\Get-QaOtp.ps1` against `Msvc_Onboarding`
- LogRocket: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions
- Session (Tab 2): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23271-9c90-7fc6-a92c-271590f55f36/0/2e258f7e-8946-4bbf-9756-819172682ad3

## Cases

| Id | Title | Steps (summary) | Expected | Actual (1 Dec) | Result |
| --- | --- | --- | --- | --- | --- |
| TC-G2B-01 | Owner SSN / DOB / address masked | Type owner PII; scrub `participantSSN` | Masked / Lorem / hatch | Lorem + hatch | **Pass** |
| TC-G2B-02 | Spouse SSN / DOB / address masked | Type spouse PII; scrub 2nd `participantSSN` | Masked / Lorem / hatch | Lorem + hatch | **Pass** |
| TC-G2B-03 | Bank routing masked | Type ABA; scrub `achAccountABAFee` | Masked | Lorem + hatch | **Pass** |
| TC-G2B-04 | Bank account masked | Type account; scrub `achAccountNumberFee` | Masked | Lorem + hatch | **Pass** |
| TC-G2B-05 | Feedback comments | Type comment; scrub `feedbackComments` | Team-acceptable (Lorem/hatch OK) | Lorem + hatch | **OK** |
| TC-G2B-06 | Network blobData | Expand Network bodies | No cleartext PII | Not fully scrubbed | **Not reconfirmed** |
| TC-G2B-07 | Add employee modal | Group flow with card | Masked | Not run | **Deferred** |

## Data (synthetic — do not paste secrets into TFS)

| Field | Value used |
| --- | --- |
| Business | QA SWP 1201 BAML IK |
| Onboarding | `1542e31d-0165-4c9f-aa6b-0bd22effca0c` |
| Submission | `6b0ef8f2d4b965d5fd69c513` |
| EIN / NAICS | 72-8891043 / 541511 |
| LR list name | baml User |

## Deliverables

- HTML report with screenshots
- STEPS-what-we-did
- Word copies
- TFS paste draft
- Evidence PNGs under `../evidence/BAML-IK/` and `images/`
