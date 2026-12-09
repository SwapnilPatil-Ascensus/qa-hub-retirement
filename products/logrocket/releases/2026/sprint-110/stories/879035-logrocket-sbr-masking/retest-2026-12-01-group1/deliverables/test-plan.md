# Test plan — Group 1 Ascensus BF Transfer retest (2026-12-01)

Story **879035** · Task **887606** · QA `smallbusinessonboarding-qa` only.

## Goal

Re-verify LogRocket UI masking after the fix for Ascensus Balance Forward **Transfer**, document evidence, and keep the LogRocket session link for walkthroughs.

## Scope

| In | Out |
| --- | --- |
| Ascensus BF Transfer (one partner, one flow) | Startup (deferred) |
| Matt PII list UI scrub | Other Group 1 partners |
| Feedback modal | Production LogRocket |
| Document Network status | Auto-update TFS |

## Environment

- DOE: `doe-qa-automation` Ascensus BF
- LogRocket: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions
- Session under test: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a2320e-509a-7daf-a516-c096e2ac7f90/0

## Cases

| Id | Title | Steps (summary) | Expected | Actual (1 Dec) | Result |
| --- | --- | --- | --- | --- | --- |
| TC-G1T-01 | Advisor/firm fields masked | Finish advisor; scrub firm review in LR | Masked / hatched | Hatched | **Pass** |
| TC-G1T-02 | Client business fields masked | Scrub business review | Masked / hatched | Hatched | **Pass** |
| TC-G1T-03 | EIN typed not cleartext | Type EIN; scrub `businessEIN` | Masked or empty | Empty | **Pass** (empty note) |
| TC-G1T-04 | NAICS typed not cleartext | Type NAICS; scrub | Masked or empty | Empty | **Pass** (empty note) |
| TC-G1T-05 | Participant SSN masked | Type SSN; scrub ~participant | Masked | Hatched | **Pass** |
| TC-G1T-06 | Address / accounts masked | Type address + accounts; scrub | Masked | Hatched | **Pass** |
| TC-G1T-07 | Feedback comments | Type Lorem in Additional Comments; scrub modal | Team-acceptable (Lorem/hatch OK) | Lorem + hatch | **OK** |
| TC-G1T-08 | Network blobData | Open Network; expand createplancontact / blobData | No PII cleartext after fix | Not fully scrubbed | **Not reconfirmed** (Aashay/Matt open) |

## Data (synthetic — do not paste secrets into TFS)

| Field | Value used |
| --- | --- |
| Business | QA SWP 1201 Ascensus BF Transfer |
| Plan | 549350 |
| Client | Jordan Hale |
| Firm | QA Cedar Advisors |

## Deliverables

- HTML report with screenshots
- STEPS-what-we-did
- Word copies
- TFS paste draft
- Evidence PNGs under `../evidence/AscensusBF-Transfer/` and `images/`
