# Legend — abbreviations used in LogRocket masking QA

Story **879035**. Use this sheet whenever you see short codes in comments, folders, or packages.

## Why we test LogRocket

LogRocket records what a user clicks and types so Support / Dev can replay a production issue without a repro from the customer.  
Because it will run in **production**, typed values must appear **masked** (or blank) in the replay — never cleartext PII, bank numbers, or secrets.  
We verify that in **QA** (`smallbusinessonboarding-qa`) before go-live.

## How to read a field in the replay

| What you see | Verdict | Meaning |
| --- | --- | --- |
| **Masked** | Pass | Lorem / XXX / hatch over the typed value |
| **Blank / empty / hatched empty** | Pass (note) | Value was typed but replay shows nothing — accepted; tell developers |
| **Cleartext** | Fail for PII | Typed value is readable. Exception: feedback free-text = **observation** (Paul) — does not fail the combo |

## Tasks (TFS)

| Code | Task | Meaning |
| --- | --- | --- |
| **879035** | Parent story | LogRocket for SBR client flow tracking |
| **887606** | Group 1 | DOE partner apps (Ascensus, Ameriprise, JPM, Amundi, …) |
| **887607** | Group 2 | BAML + ShareBuilder |
| **887608** | Group 2.2 | Sales Portal → Ascensus IK Direct Balance Forward |

## Group / run codes

| Short | Full name |
| --- | --- |
| **G1** | Group 1 (task 887606) |
| **G1-A … G1-H** | Group 1 run A through H (one partner + Transfer or Startup) |
| **G2** | Group 2 (task 887607) |
| **G2-A** | Group 2 — BAML Individual(k) |
| **G2-B / SB** | Group 2 — ShareBuilder |
| **SB-A … SB-D** | ShareBuilder combination A–D |
| **G22 / Group 2.2** | Task 887608 Sales Portal path |
| **G22-A** | Group 2.2 — Ascensus IK Direct BF Startup (owner-only) |

## Product / flow words

| Short | Full name |
| --- | --- |
| **LR** | **LogRocket** — session replay product / the recording |
| **BF** | **Balance Forward** valuation (vs Daily) |
| **Daily** | Daily valuation product |
| **IK / Individual(k)** | Individual(k) plan |
| **DOE** | Digital Onboarding Experience (Unqork sponsor/advisor flows) |
| **Sales Portal** | QA Unqork portal that emails the sponsor start link |
| **Direct / Direct Sold** | Sold without advisor intermediary |
| **Startup** | New plan (no transfer of an existing IK) |
| **Transfer** | Existing plan / assets being transferred |
| **DocuSign** | E-sign step (often **not** inside the Unqork LR recording) |
| **OTP** | One-time passcode (email or phone) |
| **EIN** | Employer Identification Number |
| **NAICS** | Industry code |
| **SSN** | Social Security Number |
| **DOB** | Date of birth |
| **IST** | Investment Selection Tool (parked — not in this package) |
| **TFS / ADO** | Azure DevOps work items (agent does **not** update; Swapnil pastes) |

## Checklist categories (Matt — “K” codes)

Sensitive-data classes LogRocket must not expose:

| Code | Category |
| --- | --- |
| **K1** | PII (name, SSN, DOB, address, email, phone, …) |
| **K2** | Financial / account (routing, bank account, plan accounts, balances, …) |
| **K3** | PHI / health (N/A on these forms) |
| **K4** | Client / partner data (business name, EIN, firm, CRD, …) |
| **K5** | Credentials / secrets (OTP, passwords, auth tokens) |
| **K6** | Restricted / privileged |
| **K7** | Other confidential Ascensus data (fees, etc.) |
| **K8** | Anything **displayed** on screen (tables, headings, JSON) |
| **K9** | Network request/response bodies |
| **K10** | Events / metadata (session list name, identify, custom events) |

## Test criteria (“C” codes)

| Code | What we check |
| --- | --- |
| **C1** | Typed identity text |
| **C2** | Personal identifiers (SSN, DOB, EIN, …) |
| **C3** | Financial / account fields |
| **C4** | Credentials (OTP, tokens) |
| **C5** | Dropdowns |
| **C6** | Date pickers |
| **C7** | Free text (feedback Additional Comments) |
| **C8** | Read-only displayed names |
| **C9** | Validation messages |
| **C10** | Static reference data (funds, fees) |
| **C11** | Network bodies |
| **C12** | Events / session-list metadata |
| **C13** | Screen coverage (is DocuSign in replay?) |
| **C14** | Health data scan |

## Product questions (“Q” codes) — for Matt / team

| Code | Topic |
| --- | --- |
| **Q1** | Read-only owner/spouse names in headings — must mask? |
| **Q3** | Fund lineup / fee schedule — public reference OK? |
| **Q5** | OTP destination last-four (`***-***-4266`) OK? |
| **Q6 / Q10** | Session list showing **business name** OK? |
| **Q7** | Network body sanitizing in scope? |
| **Q8 / Q12** | DocuSign not in Unqork replay — expected? |
| **Q9** | Validation / date-picker chrome readable OK? |
| **Q11** | **Feedback Additional Comments cleartext** — mask or accept? |

## IDs you will see in tables

| Term | Meaning |
| --- | --- |
| **Plan id** | Numeric plan (e.g. 542650) |
| **Onboarding id** | GUID for the onboarding session |
| **Submission id** | Unqork submission id |
| **LogRocket session** | URL under `app.logrocket.com/.../sessions/...` — **open this to watch the video** |

## QA LogRocket project (only)

https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions
