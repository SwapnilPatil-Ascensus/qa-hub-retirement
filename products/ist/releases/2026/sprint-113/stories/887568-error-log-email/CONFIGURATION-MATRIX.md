# Configuration matrix — 887568

Canonical screenshot in TFS story description ([887568](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/887568)). Reconcile any column mismatch with Himanshu (tasks **897110** QA updation, **897111** Prod updation).

## Naming convention

`{client} - Onboarding API - Group {n} - {GetOnboarding|SaveOnboarding} - 4xx/5xx`

| Environment | `{client}` prefix on Alerts Dashboard |
| --- | --- |
| Dev | `retsupport-dev` |
| QA | `retsupport-qax` |
| Production | `retsupport` (after prod updation) |

## In-scope alerts (12 rows — 3 groups × 2 operations)

Each row is one UDLC **Error Log** alert. Recipient for all: **DigitalOnboarding@ascensus.com**. Priority / threshold: match TFS screenshot (typically **P2**-style naming in dev `.msg` samples; confirm numeric threshold in dashboard).

| # | Group | Operation | Example alert name (QA) | URL path pattern (verify in UDLC) | QA | PRO |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | G1 | GetOnboarding | `retsupport-qax - Onboarding API - Group 1 - GetOnboarding - 4xx/5xx` | Unqork external API call log path for G1 **Get** | ☐ | ☐ |
| 2 | G1 | SaveOnboarding | `retsupport-qax - Onboarding API - Group 1 - SaveOnboarding - 4xx/5xx` | G1 **Save** path | ☐ | ☐ |
| 3 | G2 | GetOnboarding | `retsupport-qax - Onboarding API - Group 2 - GetOnboarding - 4xx/5xx` | G2 **Get** path | ☐ | ☐ |
| 4 | G2 | SaveOnboarding | `retsupport-qax - Onboarding API - Group 2 - SaveOnboarding - 4xx/5xx` | G2 **Save** path | ☐ | ☐ |
| 5 | G2.2 | GetOnboarding | `retsupport-qax - Onboarding API - Group 2.2 - GetOnboarding - 4xx/5xx` | G2.2 **Get** path | ☐ | ☐ |
| 6 | G2.2 | SaveOnboarding | `retsupport-qax - Onboarding API - Group 2.2 - SaveOnboarding - 4xx/5xx` | G2.2 **Save** path | ☐ | ☐ |

Repeat the same six names with `retsupport-dev` on **DEV** and `retsupport` on **PRO** when validating those environments.

### API anchor (for path verification)

Onboarding REST (QA Swagger): [internal-api-qa.ascensus.com/onboarding/api/swagger](https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html)

Typical resource shape (confirm in Swagger + UDLC UI):

- **GetOnboarding** → `GET …/onboardings/{onboardingId}`
- **SaveOnboarding** → `POST` or `PUT …/onboardings/{onboardingId}` (operation name in Unqork module)

UDLC matches on **logged URL path** from Unqork external API integration, not only Swagger host.

## Out of scope (document only)

| Item | Note |
| --- | --- |
| DocuSign alert emails | Attached on **897109** — use as **email layout** reference only |
| IST Get/Save (task 900477) | Separate development; not in 887568 AC |
| OTP, PAS, other APIs | Explicitly excluded in story |

## Evidence to capture per row (QA)

1. Dashboard row showing alert name + **OK** or **Alert** + **Last Triggered**.
2. Redacted API log line or Swagger response showing **4xx/5xx** used for the test.
3. Outlook: **Triggered** (and **Recovered** after fix) sent to **DigitalOnboarding@ascensus.com** or mailbox you can read (forward / delegate).