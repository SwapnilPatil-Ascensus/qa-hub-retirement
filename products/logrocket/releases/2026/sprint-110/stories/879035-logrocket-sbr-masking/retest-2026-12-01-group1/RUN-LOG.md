# Run log — Group 1 Ascensus BF — 2026-12-01

## Transfer — DOE + LogRocket UI complete

| Field | Value |
| --- | --- |
| Business | QA SWP 1201 Ascensus BF Transfer |
| Client | Jordan Hale |
| Plan id | **549350** |
| Onboarding | `e042aa9a-bc1b-4164-add9-c5b33923eeb1` |
| Submission | `6b0edcbf3e90cd5be4033c56` |
| Offering | AscensusBalFwdIk |
| Advisor Finish | ~9:43 AM EST |
| Sponsor DocuSign | ~9:52 AM EST · `event=signing_complete` |
| Existing plan | Yes · effective 01/01/2020 · seq 001 |
| Firm | QA Cedar Advisors · CRD/dealer 6249274 |
| EIN (typed) | 72-0112012 |
| Feedback | Easy + Additional Comments (Lorem Ipsum) typed for LR check |

**LogRocket session (QA):**  
https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a2320e-509a-7daf-a516-c096e2ac7f90/0  
Session name: QA SWP 1201 Ascensus BF Transfer · recorded 12/1/2026 ~9:42 AM EST · duration ~14:36

DB at ~9:52: 3 docs · CreateAuditDocumentSubmitted (heading to Final).

### Transfer LR verdict (UI)

| Check | Result |
| --- | --- |
| Firm / business names, address, email, phone | **Pass — Masked** (hatched) |
| EIN / NAICS (typed) | **Empty** in replay (Ascensus pattern; not cleartext) |
| Participant SSN, mailing address, Traditional/Roth account # | **Pass — Masked** |
| Feedback Additional Comments | **OK** — Lorem Ipsum + hatch; Swapnil confirmed acceptable / not a fail (same stance as Nov Group 1 observation) |
| Network Request Body / `blobData` | **Not reconfirmed this pass** — still the known Aashay/Matt open from prior Group 1 (887606) |

Evidence: `evidence/AscensusBF-Transfer/`

## Startup

Deferred — Transfer UI confirmed; next sequence is Group 2 unless Startup is still required for this retest pack.

## Blockers

None for Transfer UI. Network sanitize remains product follow-up (Aashay/Matt) unless closed separately.
