# Observations — 879035 masking pass

Ascensus Balance Forward, Ameriprise, and J.P. Morgan were each filled end to end and replayed on 2026-11-16. Masking is not the same on the three Group 1 plans.

| Id | Task | Screen | Field type | What the replay showed | For the developers |
| --- | --- | --- | --- | --- | --- |
| OBS-887606-001 | 887606 | Client business | Name, business, address, city, zip, email | masked | Lorem ipsum over a stripe. Typed values are not readable. |
| OBS-887606-002 | 887606 | Client business | Phone | empty | Left blank on purpose. Placeholder only. Not a defect. |
| OBS-887606-003 | 887606 | Firm information | Name, CRD, address, city, zip, email, phone | empty | Blank boxes after the values were typed. No lorem and no value. |
| OBS-887606-004 | 887606 | Client business | State | cleartext | The open state menu shows the selected state name. |
| OBS-887606-005 | 887606 | Session list | Identify | cleartext | The session display name is the client business name. |
| OBS-887606-006 | 887606 | Network, submission response | Advisor name, email, CRD, address | cleartext | `rawData` on the submission PUT/response is not sanitized. `userId` is the advisor email. |

## Run 2 — Ascensus BF, every field filled (session `6-01a1e525-7cbf-7e76-b9da-0106f54ae108`)

| Id | Task | Screen | Field type | What the replay showed | For the developers |
| --- | --- | --- | --- | --- | --- |
| OBS-887606-007 | 887606 | Landing | Advisor first, last, email | masked | Lorem ipsum over a stripe. |
| OBS-887606-008 | 887606 | Review your business information | Firm name, business name, advisor name, CRD, address, city, state, zip, email, phone | empty | Hatched boxes after values were typed. No lorem and no value. Same as OBS-887606-003. |
| OBS-887606-009 | 887606 | Plan details | Plan effective date, sequence number | empty | Hatched boxes, nothing rendered. |
| OBS-887606-010 | 887606 | Tell us about your business | Establishment date, tax year end, EIN, NAICS, business type | empty | Hatched boxes, nothing rendered. EIN is the one that matters most. |
| OBS-887606-011 | 887606 | Participants | First, last, relationship | masked | Lorem over a stripe. |
| OBS-887606-012 | 887606 | Owner | SSN, birth date, address 1 and 2, city, zip, state | masked | Lorem over a stripe. SSN placeholder `XXX-XX-XXXX` shows only before typing. |
| OBS-887606-013 | 887606 | Owner | Traditional and Roth account numbers | empty | Hatched boxes. |
| OBS-887606-014 | 887606 | Spouse | SSN, birth date, address, accounts | empty | Hatched boxes in the replay. |
| OBS-887606-015 | 887606 | Successor | Dropdown | masked | Hatched box. |
| OBS-887606-016 | 887606 | Successor | First, last, personal email | empty | Hatched boxes after typing. |
| OBS-887606-017 | 887606 | Feedback modal | Additional Comments free text | cleartext | The typed sentence is readable in the replay. This textarea is not masked. |
| OBS-887606-018 | 887606 | Session list | Identify | cleartext | Session name is the business name. Same as OBS-887606-005. |
| OBS-887606-019 | 887606 | Network, submission PUT response | Business name, EIN, addresses, phone, names, emails, plan name, sponsor link auth string | cleartext | Response body data is not sanitized. The sponsor link auth string is a credential and should never be recorded. Same family as OBS-887606-006. |
| OBS-887606-020 | 887606 | Replay | DocuSign pages, acknowledgment | not rendered | Not visible in the replay. DocuSign is a separate document. Needs a decision on whether that is expected. |

## How the three Group 1 plans handle the same fields

Watched after the value was typed, unless the note says otherwise. Masked means lorem ipsum. Empty means a hatched box with nothing in it. Cleartext means the typed value is readable.

| Screen / field | Ascensus BF | Ameriprise | J.P. Morgan |
| --- | --- | --- | --- |
| Firm name, advisor first name, address, email, phone | Empty | Firm name and advisor first and last masked. Address empty | Masked. Last name cleartext. State dropdown empty |
| CRD | Empty | Empty | Masked |
| Client first name, business, address, email, phone | Masked | Not separated from the firm review | Masked. Last name cleartext |
| Plan effective date | Empty | Not on a filled frame | Masked |
| Plan sequence | Empty | Not on a filled frame | Cleartext |
| Establishment date, EIN, NAICS | Empty | Masked | Masked |
| Tax year end, business type | Empty | Empty | Empty |
| Participant first and last | Masked | Not on a filled frame | Cleartext |
| Participant relationship | Masked | Not on a filled frame | Empty on the frame watched |
| Eligibility age and service | Not called out | Empty | Empty |
| Owner and spouse name in the heading | Cleartext | Cleartext | Cleartext |
| Owner SSN, birth date, address, city, zip | Masked | Not on a filled frame | Masked |
| Owner account numbers | Empty | Not on a filled frame | Masked |
| Spouse SSN, birth date, address, accounts | Empty | Not on a filled frame | Masked |
| Successor name and email | Empty | Not on a filled frame | Masked |
| State dropdown | Cleartext on the open menu (run 1). Masked on the owner (run 2) | Empty where watched | Empty |
| Feedback free text | Cleartext | Cleartext in the network body | Submitted. Textarea replay not opened |
| Session list name | Cleartext, the business name | Cleartext, the business name | Cleartext, the business name |
| Network submission response | Cleartext, including the sponsor link auth string | Cleartext, including the feedback sentence and the auth string | GET and PUT are in the session. Body not expanded |
| DocuSign and acknowledgment | Not in the replay | Not in the replay | Not in the replay |

## Run 3 — Ameriprise (sessions `6-01a1e5c2-6ab1-77cd-98c3-f589cf6806c6` and `6-01a1e5d8-d9fb-7977-aa62-37f98112bec1`)

| Id | Task | Screen | Field type | What the replay showed | For the developers |
| --- | --- | --- | --- | --- | --- |
| OBS-887606-021 | 887606 | Firm review | Firm name, advisor first and last | masked | Lorem. Ascensus left this screen empty. |
| OBS-887606-022 | 887606 | Firm review | Business name, CRD, address | empty | Still a hatched box after typing. |
| OBS-887606-023 | 887606 | Business info | Establishment date, EIN, NAICS | masked | Lorem. Ascensus left EIN, NAICS, and the date empty. |
| OBS-887606-024 | 887606 | Business info | Tax year end, business type | empty | Hatched boxes. |
| OBS-887606-025 | 887606 | Session list and Network | Business name, and the submission response | cleartext | Session name is the business name. The response body is not sanitized and includes the sponsor link auth string. Same family as OBS-887606-019. |

## Run 4 — J.P. Morgan (sessions `6-01a1e5e2-33bc-7dda-bc15-156c55db77f7` and `6-01a1e5f9-aa00-74d6-81a3-d5157bb21340`)

| Id | Task | Screen | Field type | What the replay showed | For the developers |
| --- | --- | --- | --- | --- | --- |
| OBS-887606-026 | 887606 | Firm and client business | Names, business, address, email, phone, CRD | masked, with last name cleartext | Lorem on the sensitive boxes. The last name stays the typed value. |
| OBS-887606-027 | 887606 | Business info | Establishment date, EIN, NAICS | masked | Same as Ameriprise. Not the empty Ascensus treatment. |
| OBS-887606-028 | 887606 | Plan details | Effective date | masked | Lorem. Ascensus left this empty. |
| OBS-887606-029 | 887606 | Plan details | Sequence number | cleartext | The three-digit sequence is readable. |
| OBS-887606-030 | 887606 | Participants | First and last | cleartext | Ascensus masked these. |
| OBS-887606-031 | 887606 | Owner and spouse | SSN, birth date, address, city, zip, account numbers | masked | Lorem. Ascensus left the account numbers and the spouse screen empty. |
| OBS-887606-032 | 887606 | Owner, spouse, successor | Name in the heading. State dropdown | cleartext name, empty state | The person name is readable in the heading. The state control stays an empty hatch. |
| OBS-887606-033 | 887606 | Successor | First, last, email | masked | Lorem. Ascensus left these empty. |
| OBS-887606-034 | 887606 | Session list | Identify | cleartext | Session name is the business name. Same on all three plans. |

## Group 2 — BAML Individual(k), screenshot-only review (2026-11-17)

The tester supplied eight screenshots described as LogRocket replay captures. No session ID or capture time was supplied, and the screenshots do not prove which values were typed or selected. Treat these as preliminary observations; both Group 2 cases remain **Not run** until the full replay is matched and reviewed. The original, unchanged screenshots are stored in `evidence\group-2-baml\replay-review-2026-11-17\`.

| Id | Task | Screen | Field type | Screenshot observation | Follow-up |
| --- | --- | --- | --- | --- | --- |
| OBS-887607-001 | 887607 | Sign-in / resend code | OTP destination phone | App display masks most digits but exposes a suffix in the supplied screenshots. | Confirm with product/security whether showing the suffix is intentional and acceptable. This is app-level masking; the capture alone does not isolate LogRocket behavior. |
| OBS-887607-002 | 887607 | OTP verification | One-time code inputs | Six cells show letter placeholders over striped fields; no numeric code is included in the report. | Verify in the replay that these are masking placeholders, not actual entered content. Never capture or retain an OTP. |
| OBS-887607-003 | 887607 | Owner details | Read-only first/last name | The name is readable in the heading and remains visible in the supplied screenshot. | Ask product/engineering whether read-only identity text must also be masked in replay. |
| OBS-887607-004 | 887607 | Owner details | SSN | A striped placeholder is visible; no SSN value appears. | Typed-state is not established by this screenshot; do not score as a successful mask yet. |
| OBS-887607-005 | 887607 | Owner details | Birth date | The field shows a Lorem-style placeholder and stripe. The open date picker shows a month/year and calendar grid, but no readable birth-date value. | Confirm whether the selected date can be inferred from the open picker and whether date-picker contents are in scope for masking. |
| OBS-887607-006 | 887607 | Owner / spouse details | Personal email | One frame shows a Lorem-style placeholder; another shows a blank striped field. The user's separate report that an email domain is visible is not established by these screenshots. | Match the frame to a typed value and capture a sanitized replay view before classifying. |
| OBS-887607-007 | 887607 | Spouse details | Read-only first/last name | The name is readable in the heading and name fields and remains visible in the supplied screenshot. | Ask product/engineering whether spouse/beneficiary names should be masked. |
| OBS-887607-008 | 887607 | Spouse details | Birth-date validation | The message “Cannot be a future date” is visible while the birth-date field displays a Lorem-style placeholder. | Confirm whether validation messages are expected to remain visible in replay; no actual date is shown. |
| OBS-887607-009 | 887607 | Business information | Establishment date | The field shows a Lorem-style placeholder and stripe while the date picker is open. The actual field value is not readable. | Confirm the selected date is not exposed by the picker or other replay state. |
| OBS-887607-010 | 887607 | Plan details | Fund lineup | Fund tickers/names are readable in a static lineup view. | Confirm this is expected reference/product data and not user-entered data; source is not shown in the capture. |
| OBS-887607-011 | 887607 | Business / personal details | Dropdowns, address fields | Some striped fields appear blank; the images do not show whether a value was selected or typed before capture. | Do not label these “masked” or “empty after typing” until the interaction and replay frame are matched. |

### Group 2 questions for QA / product

- Should read-only owner and spouse names remain readable in replay?
- Is the last-four-only OTP destination display and any visible email domain an approved disclosure?
- Does masking apply to the selected value or month/year shown while a date picker is open?
- Are validation messages expected in replay?
- Are fund-lineup names/tickers considered static reference data and therefore intentionally readable?
- For each blank dropdown/address frame, was a value selected or entered before the replay frame?

No Group 2 session was independently opened during this review. The evidence appendix contains the eight user-provided screenshots unchanged, as requested. The OTP cells show letter placeholders rather than a numeric code; no bearer token, SSN value, or account number is included.

When a row is cleartext or empty, draft the comment in this folder. Include the session id and the screen. Leave the typed value out.
