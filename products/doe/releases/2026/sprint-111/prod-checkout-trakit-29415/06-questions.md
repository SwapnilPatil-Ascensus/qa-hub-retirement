# 06 - Questions to settle before the production checkout

Fill in **Answer** as people reply. Short messages are at the end of each section so you can paste them into Teams.

## A. Anitha Moturi and Nic Kopetsky (Team White)

Your team creates plans from DOE in PRO on every ARK release ("Test - Create below offering plan from DoE", then "Plan Setup from DOE"). We want to follow what you already do.

| # | Question | Answer |
| --- | --- | --- |
| A1 | How do you mark a production test plan so Ops and support know it is a test (business name prefix, a flag, a note)? | |
| A2 | Is there a written standard for production test data (names, EIN, SSN, address, advisor CRD)? Where is it? If not, what do you type? | |
| A3 | What EIN and SSN do you use in PRO? Does PRO reject SSN area `900`? | |
| A4 | Who cleans up after a production test plan? | Answered by Russ Holm's forwarded thread: email the plan list to Rebecca Wichner (Operations), who inactivates the plans in PRO. See `08-cleanup-email.md`. Still open: are the Salesforce record, ARK plan, DocuSign envelope, and invoice covered? |
| A5 | Do you sign DocuSign for real in PRO, or is there a test path? | |
| A6 | Which advisor CRD do you use in PRO so a real advisor is not pulled in? | |
| A7 | Can one of you read ARK for our test plan (Plan > Rules > Compliance > Document Effective Date) after we finish? | |

Message: "Hi Anita, Nick. For today's 11/20 release (11 AM EST) I will run two DOE plans in PRO (Group 1 Ameriprise transfer, Group 2.2). How do you tag test plans and clean them up? Is there a written test-data standard (EIN, SSN, CRD)? I will mark mine QA SWP 1120."

## B. Erik Youdal

| # | Question | Answer |
| --- | --- | --- |
| B1 | Do you agree that the one Group 1 plan for both stories is **Ameriprise, Transfer**? (Template B for 867081, and `recordkeepingEffectiveDate` for 875477.) | |
| B2 | Is it enough to run Group 1 once, with Group 2.2 for template A, and skip J.P. Morgan and Pershing? | |
| B3 | Is advisor CRD `009211` OK as our standing production test CRD? Does PRO look it up and return a real advisor? (Swapnil's choice, 2026-11-20. QA used `6249274`.) | |
| B4 | Is a PRO checkout expected to include the Adoption Agreement amend or reinstate date on DocuSign? | |
| B5 | If a plan fails in PRO, who decides roll back? | |

## C. Paul Peca (product owner)

| # | Question | Answer |
| --- | --- | --- |
| C1 | OK to create production test plans (about 2 to 4) during the 11/20 release? | |
| C2 | Is one plan per scenario the agreed coverage, with Jodi covering IST? | |
| C3 | Who signs off the production checkout result? | |

## D. Emanuel Pedraza (scrum master)

| # | Question | Answer |
| --- | --- | --- |
| D1 | Where do the checkout plan and the video go (the Team Ways of Working folder is empty)? | |
| D2 | Should a written production test-data standard live in Team Ravens Agreements, or on the Team White site? | |
| D3 | Russ Holm forwarded the cleanup email example. Does he own anything else about production test conventions? | Russ Holm is on the Cc line of the cleanup thread |

## E. Himanshu Mishra and Aashay Bhargava (deployment and verification)

| # | Question | Answer |
| --- | --- | --- |
| E1 | Confirm the plan: **one Group 1 plan, Ameriprise Transfer**, covers 867081 (template B) and 875477 (`recordkeepingEffectiveDate`). Is that enough, or do you want J.P. Morgan and Pershing too? | |
| E2 | Story 875477 changed the eApp **Acknowledgement (Sponsor)** module. Is the value set after the sponsor acknowledges? Where should we read it? | |
| E3 | The PRO module id for the eApp submission (QA is `6792524815bdae364f7e8f7c`). Who reads `data.rawData.recordkeepingEffectiveDate` live? | |
| E4 | Which timezone makes "today" for the field? After 7 PM Eastern, UTC is already the next day. Not an issue at 11 AM. | |
| E5 | Release time. Swapnil says today 11:00 AM EST. Trakit task table says implement 10:02 PM, test 11:00 PM. Please confirm | Swapnil's answer: 11:00 AM EST |
| E6 | When will you say the release is deployed and verified, so the run starts after it? | |
| E7 | Does the Trakit need my rows (Group 1 and Group 2.2) separate from Jodi's test row? | |

Message: "Hi Himanshu, Aashay. For the 11/20 release I will run Group 1 Ameriprise Transfer (covers the new Welcome email and recordkeepingEffectiveDate) and Group 2.2 in PRO. Confirm one Ameriprise transfer is enough. Who can read recordkeepingEffectiveDate in PRO after the sponsor signs, and which timezone is today? When will the release be verified?"

## F. Milind Sawde (ARK)

| # | Question | Answer |
| --- | --- | --- |
| F1 | Can you check ARK Document Effective Date for my Ameriprise transfer after the sponsor signs? | |
| F2 | Does the Transfer plan send "Request for Prior Plan Information" outside Ascensus in PRO? (In QA, 541359 sent it.) | |

## G. Palak Bhatt and Jodi Morrison

| # | Question | Answer |
| --- | --- | --- |
| G1 | Palak: rollback rows on the Trakit page are empty. Who owns rollback and what is it? | |
| G2 | Palak: confirm release is today 11:00 AM EST. | Swapnil's answer: 11:00 AM EST |
| G3 | Jodi: do you also plan to run Group 1 or Group 2.2? Your row names them. I will own those two. | |

Status 2026-11-20 8:50 AM: Swapnil has not received answers and will ask them himself. These do not block the run. Release time is settled (11:00 AM EST today).

## What I recommend if nobody answers in time

- Run P1 and P2 only. Use the `QA SWP 1120` convention in `07-research-and-data-convention.md`.
- Stop and ask before any step that creates something you cannot undo, if the cleanup owner is still unknown.
- Mark the result **Not run** for any check you could not do. Do not mark it a pass.
