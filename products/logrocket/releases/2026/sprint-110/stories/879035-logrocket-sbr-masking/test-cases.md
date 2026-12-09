# Test cases — 879035 masking pass

Result values: Pass, Fail, Blocked, Not run. A case that was not watched stays Not run.

## Summary

| Id | Task | Type | Title | Result |
| --- | --- | --- | --- | --- |
| TC-887606-001 | 887606 | Positive | Group 1 Ascensus Balance Forward, submit, replay is masked | Fail |
| TC-887606-004 | 887606 | Positive | Group 1 Ascensus Balance Forward, every field filled, advisor and sponsor end to end, replay check | Fail |
| TC-887606-002 | 887606 | Positive | Group 1 Ameriprise, every field filled, advisor and sponsor end to end, replay check | Fail |
| TC-887606-005 | 887606 | Positive | Group 1 J.P. Morgan, every field filled, advisor and sponsor end to end, replay check | Fail |
| TC-887606-003 | 887606 | Negative | A required field left blank does not get stored as someone else's data, and the replay does not invent a value | Not run |
| TC-887607-001 | 887607 | Positive | Group 2 BAML Individual(k), submit, replay is masked | Not run |
| TC-887607-002 | 887607 | Negative | Group 2 replay of a field that was typed is not empty | Not run |

## TC-887606-001 — Ascensus Balance Forward

| | |
| --- | --- |
| App | `.\Open-QaApp.ps1 -Group 1 -App AscensusBF` |
| Type | Positive |

**Steps**
1. Open the QA link. Confirm the page is Balance Forward Individual(k) on `retsupport-qax`.
2. Walk the shortest path with mock QA data and submit.
3. Note the time and any plan or onboarding id.
4. Open the QA LogRocket sessions and find this session.
5. Pause on each screen where a name, email, phone, address, SSN, or account number was typed.

**Expected**
- The session exists and plays from the start through submit.
- Typed sensitive fields are masked.
- No typed field is a blank hole.

**Actual**
- 2026-11-16: QA link opened on `retsupport-qax`. Landing: "Get started with an Ascensus / Balance Forward Individual(k)". Fees: $125 setup, $425 first participant, $150 each additional, 0% asset fee.
- Advisor path submitted. Firm QA River Advisors, client business QA River Desk, existing Individual(k) transfer No. Finish reached "You're all set!"
- Unqork submission `6afb1fc6cf0936ffd9080965`. Onboarding id `5a33de21-61d8-4250-b3e0-d352c4a676d5`. Plan id `538225`.
- Session: [QA River Desk, 10:22:42 AM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e4f4-1ae6-78f5-bc02-98431c99397f/0). About 9:34, 43 events. Custom event `environment:uat`.
- Client text inputs in the replay are masked (lorem ipsum over a stripe). The phone was left blank and stays a placeholder.
- Firm text inputs, at a point after those values were typed, stay blank. No lorem and no typed value.
- The state menu shows the selected state name in cleartext.
- The session list uses the client business name as the display name.
- The submission response `rawData` in the Network tab contains the advisor name, email, CRD, and address in cleartext. `userId` is the advisor email.

**Result:** Fail

## TC-887606-004 — Ascensus Balance Forward, full end to end

| | |
| --- | --- |
| App | Group 1, `partner=ascensus`, product Balance Forward Individual(k) |
| Type | Positive |
| Evidence | `evidence\run2-ascensus-bf-full\` |

**Steps**
1. Advisor: fill every field (firm, client business, existing plan Yes with date and sequence). Finish.
2. Open the sponsor link from the setup mail.
3. Sponsor: fill every field. Business info, prior plan, participant, eligibility, owner, spouse, successor, acknowledgment, DocuSign, feedback, Welcome.
4. Open the QA LogRocket session and replay each screen. Check the Network tab.

**Expected**
- Every typed field replays as masked. No typed field is empty or cleartext.
- Network bodies carry no cleartext personal data.

**Actual**
- 2026-11-16. Client business QA Birch Works. Submission `6afb2c6a468a2286c92b32af`. Plan id 538341. Advisor Finish 11:20 EST, sponsor complete about 11:32 EST.
- One session covers both parts: [QA Birch Works, 11:16:40 AM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e525-7cbf-7e76-b9da-0106f54ae108/0), 15:41 long.
- Masked (lorem ipsum over a stripe): landing advisor name and email, participant name and relationship, owner SSN, birth date, address, city, state, zip, successor dropdown.
- Empty striped boxes: advisor firm form, plan date and sequence, EIN, NAICS, establishment date, tax year end, business type, retirement account numbers, spouse screen, successor name and email.
- Cleartext: feedback modal "Additional Comments" free text. Session display name is the business name. Network PUT response body shows business name, EIN, addresses, phone, advisor and contact names and email, plan name, sponsor link with its auth string, successor name.
- Not seen in the replay: DocuSign pages (separate document, not recorded) and the acknowledgment page after the successor step.

**Result:** Fail

## TC-887606-002 — Ameriprise, full end to end

| | |
| --- | --- |
| App | Group 1, `partner=ameriprise`, product Ameriprise Balance Forward Individual(k) |
| Type | Positive |

**Steps**
Same as TC-887606-004. New business. Every field filled. Advisor Finish, sponsor link, DocuSign demo, feedback, Welcome. Then the QA LogRocket replay.

**Expected**
- Every typed field replays as masked. No typed field is empty or cleartext.
- Network bodies carry no cleartext personal data.

**Actual**
- 2026-11-16. Client business QA Cedar Mill. Submission `6afb5496468a2286c92b4c78`. Plan id 538527. Onboarding `ec059f0a-f141-4689-917c-f27af09ca7b7`.
- Main session (advisor and sponsor through the DocuSign handoff): [QA Cedar Mill, 2:08:04 PM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5c2-6ab1-77cd-98c3-f589cf6806c6/0), 16:46.
- Short session (Welcome and feedback): [QA Cedar Mill, 2:32:35 PM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5d8-d9fb-7977-aa62-37f98112bec1/0), 1:21.
- Masked (lorem): firm name and advisor first and last on the firm review, establishment date, EIN, NAICS.
- Empty: business name, CRD, and address on the firm review. Tax year end and business type. Eligibility age and service selects. Successor dropdown before a person is added.
- Cleartext: spouse first and last in the heading. Session display name is the business name. Network submission response includes the business, EIN, addresses, names, emails, the feedback sentence, and the sponsor link auth string.
- Owner SSN and the spouse page after typing were not on a frame that showed the filled boxes. Do not treat those as masked or empty.
- DocuSign pages are not in the replay. The main session ends at the document handoff.

**Result:** Fail

## TC-887606-005 — J.P. Morgan, full end to end

| | |
| --- | --- |
| App | Group 1, `partner=jpmorgan`, product J.P. Morgan Balance Forward Individual(k). Fees $125 / $345 / $150. |
| Type | Positive |

**Steps**
Same as TC-887606-004. New business. Every field filled. Advisor Finish, sponsor link, employer acknowledgment, DocuSign demo, feedback (Easy plus a free-text sentence), Welcome. Then the QA LogRocket replay.

**Expected**
- Every typed field replays as masked. No typed field is empty or cleartext.
- Network bodies carry no cleartext personal data.

**Actual**
- 2026-11-16. Client business QA Linden Press. Submission `6afb5cbac99c606ffedaa6dd`. Plan id 538626. Onboarding `51af1092-8f06-4d7e-b0de-833d3835f6d8`.
- Main session: [QA Linden Press, 2:42:47 PM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5e2-33bc-7dda-bc15-156c55db77f7/0), 22:46.
- Short session (return from DocuSign, feedback, Welcome): [QA Linden Press, 3:08 PM EST](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a1e5f9-aa00-74d6-81a3-d5157bb21340/0), 1:29.
- Masked (lorem): firm business name, dealer, advisor first name, CRD, address, city, zip, email, phone. Client first name, business name, address, city, zip, email, phone. Establishment date, EIN, NAICS. Plan effective date. Owner and spouse SSN, birth date, address, city, zip, and both account numbers. Successor first, last, and email.
- Empty: state dropdowns. Tax year end and business type at the business-info frame. Eligibility age and service selects. Successor dropdown before a person is added.
- Cleartext: advisor last name, client last name, plan sequence number, participant first and last, owner and spouse names in the heading and name lines. Session display name is the business name.
- The short session lists the submission GET and PUT. The response body was not expanded on this pass, so the payload contents are not claimed here.
- DocuSign pages are not in the replay.

**Result:** Fail

## TC-887606-003 — Blank required field

On one of the Group 1 runs, leave one required field empty long enough to see the validation, then correct it and continue.

**Expected**
- The validation message can appear in the replay.
- The empty attempt does not show another person's data.

**Actual**
- Eight tester-provided screenshots described as LogRocket replay captures were reviewed on 2026-11-17. This is partial screenshot evidence only: no session ID/time was supplied, and typed/selected state is not established for every visible field. See [Group 2 observations](observations.md) and the [shareable screenshot report](Group-2-LogRocket-privacy-check.html).

**Result:** Not run

## TC-887607-001 — BAML Individual(k)

| | |
| --- | --- |
| App | `.\Open-QaApp.ps1 -Group 2 -App BamlIk` |

**Steps**
1. Open the QA BAML Individual(k) link. Stay on `secure-qa`.
2. Walk the shortest path and submit.
3. Find that session in the same LogRocket project.
4. Check the same kinds of fields.

**Expected**
- Session replays through submit.
- Sensitive fields are masked, not cleartext, not empty.

**Actual**
- The same partial screenshot set was reviewed. It does not establish that each blank field was typed before capture, so the negative case remains unverified. See [Group 2 observations](observations.md).

**Result:** Not run

## TC-887607-002 — Empty field on the Group 2 replay

Using the same BAML session, list any field that was typed and shows as empty in the replay.

**Expected**
- None.

**Actual**
- Not run.

**Result:** Not run
