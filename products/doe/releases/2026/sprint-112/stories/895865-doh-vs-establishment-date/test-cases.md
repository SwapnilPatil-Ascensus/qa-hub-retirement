# Test cases — 895865 Allow DOH equal to business establishment date

Story: [895865](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/895865)  
QA Task: [901235](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901235)  
Dev Testing reference: [901230](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/901230)  
Environment: QA only (`retsupport-qax.unqork.io`, Sales Portal QA, `secure-qa.ascensus.com` BAML)  
Scope: **Startup / new applications only** | Created: 2026-12-07 | Execution: **G2.2 Group Pass** (G2 pending)

## Suite summary

| ID | Case | Type | Product | Expected | Actual | Result |
| --- | --- | --- | --- | --- | --- | --- |
| TC-895865-001 | Teams / AC rule lock | Setup | — | Error only when H &lt; E; equal allowed | Teams + AC documented | **Pass** (doc) |
| TC-895865-002 | Dev evidence baseline | Setup | G2.2 Ascensus (DEVX) | H before → error; H equal → allow | Himanshu shots saved | **Pass** (dev evidence; not QA) |
| TC-895865-003 | H &lt; E blocks | Negative | G2.2 IK Startup | Red message shown | IK CoPilot path had no hire-date screen (551240) | **N/A** (path) |
| TC-895865-004 | H = E allows | Positive / Critical | G2.2 IK Startup | No hire-date error; Continue OK | Same — no hire-date screen | **N/A** (path) |
| TC-895865-005 | H &gt; E allows | Positive | G2.2 IK Startup | No hire-date error | Same | **N/A** (path) |
| TC-895865-006 | Establishment date alignment | Boundary | G2.2 Group Startup | UI DOH day matches console `businessEstablishmentDate` day | E UI `12/02/2026`; model `2026-12-02` / `hiddenEstablishmentDate` same | **Pass** |
| TC-895865-007 | H = E on G2.2 Group Startup | Positive | G2.2 Essentials Group | Equal allowed | Plan 551242; DOH 12/02; no error | **Pass** |
| TC-895865-008 | H &lt; E on G2.2 Group Startup | Negative | G2.2 Essentials Group | Error message | DOH 12/01 → exact message | **Pass** |
| TC-895865-009 | H = E on Group 2 Startup | Positive | G2 BAML or ShareBuilder | Equal allowed | — | **Not run** |
| TC-895865-010 | H &lt; E on Group 2 Startup | Negative | G2 BAML or ShareBuilder | Error message | — | **Not run** |
| TC-895865-011 | Message text unchanged | Obs | G2.2 Group | Exact string `Date of hire cannot be before business establishment date.` | Exact match on 551242 | **Pass** |
| TC-895865-012 | H &gt; E on G2.2 Group Startup | Positive | G2.2 Essentials Group | No hire-date error | DOH 12/03; no error | **Pass** |

## Detailed cases

| Case ID | Scenario & type | Preconditions / steps | Expected | Actual | Status |
| --- | --- | --- | --- | --- | --- |
| `TC-895865-001` | Rule confirmation (**Setup**) | Read AC; read Teams thread (`evidence/teams/03-teams-erik-ian-confirm-H-lt-E.png`). Confirm formula change `H<=E` → `H<E`. | Product owners agree equal is allowed. | Erik + Ian confirmed; Himanshu aligned. | **Pass** |
| `TC-895865-002` | Dev Testing archive (**Setup**) | Save task 901230 discussion images into `evidence/dev-testing/`. Note DEVX host (not QA). | Before/equal pair available for QA comparison. | Images downloaded + chat copies saved. | **Pass** |
| `TC-895865-003` | DOH one day before establishment (**Negative**) | G2.2 Sales Portal Startup IK. Set business establishment = **E**. On Employment Information set Date of hire = **E − 1 day**. Tab/blur/Continue. | Error: `Date of hire cannot be before business establishment date.` Cannot proceed with that DOH. | IK CoPilot Daily Fee Based Startup (551240) never reached a hire-date Employment Information screen. Covered on Group instead (TC-008). | **N/A** |
| `TC-895865-004` | DOH equal establishment (**Positive / Critical**) | Same onboarding. Set Date of hire = **E** (same calendar day). | No hire-date error. Field accepted; Continue past Employment Information (other required fields filled). | Covered on Group (TC-007). | **N/A** |
| `TC-895865-005` | DOH after establishment (**Positive**) | Same onboarding. Set Date of hire = **E + 1 day**. | No hire-date error. | Covered on Group (TC-012). | **N/A** |
| `TC-895865-006` | Data model alignment (**Boundary**) | With H = E, open console / submission and record `businessEstablishmentDate` (ISO ok). Compare to UI Date of hire. | Same calendar date; no off-by-one from timezone formatting. | UI E `12/02/2026`; `businessEstablishmentDate`=`2026-12-02`; `hiddenEstablishmentDate`=`2026-12-02`; H=E UI `12/02/2026`. | **Pass** |
| `TC-895865-007` | G2.2 Group Startup equal (**Positive**) | Essentials Group Startup. Establishment **E**, employee/owner DOH = **E**. | Equal allowed (same as IK). | Plan **551242**. E=`12/02/2026`, H=`12/02/2026`. No hire-date error. Shot `evidence/qa-g22-group/02-doh-equals-establishment-allowed.png`. | **Pass** |
| `TC-895865-008` | G2.2 Group Startup before (**Negative**) | Same Group path. DOH = **E − 1**. | Same error message. | H=`12/01/2026` → exact red message. Shot `01-doh-before-establishment-error.png`. | **Pass** |
| `TC-895865-009` | Group 2 Startup equal (**Positive**) | BAML initialize or ShareBuilder Startup. Establishment **E**, DOH = **E**. | Equal allowed per AC “all group 2 …”. | | **Not run** |
| `TC-895865-010` | Group 2 Startup before (**Negative**) | Same G2 path. DOH = **E − 1**. | Error message. | | **Not run** |
| `TC-895865-011` | Error copy (**Obs**) | Capture H &lt; E message text. | Matches Dev/Teams string exactly (no “cannot be on or before”). | Exact: `Date of hire cannot be before business establishment date.` | **Pass** |
| `TC-895865-012` | G2.2 Group Startup after (**Positive**) | Same Group path. DOH = **E + 1**. | No hire-date error. | H=`12/03/2026`. Shot `03-doh-after-establishment-allowed.png`. | **Pass** |

## Suggested date fixture (example)

Use one fixed **E** per run so screenshots are clear (adjust if form rejects future dates relative to “today”):

| Role | Example | Used on 551242 |
| --- | --- | --- |
| E (establishment) | `12/02/2026` | Yes |
| H &lt; E | `12/01/2026` | Yes |
| H = E | `12/02/2026` | Yes |
| H &gt; E | `12/03/2026` | Yes |

Dev used this exact trio on Acme — QA repeated with **QA SWP 1207 DOH Group** + EIN `72-8891322`.

## Testing ideas (backlog / optional)

- Rehire date present while DOH = E (ensure rehire rules do not reintroduce `<=`).
- Owner vs additional employee both with DOH = E.
- Establishment entered as typed UI date vs ISO in model (already in TC-006).
- Employee upload CSV with hire date = establishment (only if Swapnil expands scope; related history Bug 840868).
- Transfer path smoke **after** Startup pass (explicitly out of this pass).
- Alternate G2.2 IK product that exposes Employment Information hire date (CoPilot path did not).

## Results after execution

G2.2 Group Startup **Pass** on plan 551242. Group 2 Startup still **Not run**. Mirror into HTML report tabs. Log plan ids in `run-log.md` and `Docs/PLAN-LEDGER.md`.
