# 01 - Plan

## 1. What is being released

Trakit **29415**, "Team Ravens - IST Changes to PRO", item 892397 "Roll to PROD / 11/20". Summary on the page: "IST 3.1 Changes to be rolled to PRO". Product owner Paul Peca. BA Palak Bhatt. Scrum master Emanuel Pedraza. DBA not required (Suraj Kumar).

| Story | What | Owner of the checkout |
| --- | --- | --- |
| **867081** | New Sponsor Completion final communication email for Balance Forward (new language, Balance Forward web page, QR code). Ameriprise, J.P. Morgan, Pershing, Ascensus | **Swapnil** (Group 1 and 2.2) |
| **875477** | `recordkeepingEffectiveDate` is filled with today's date on Transfer plans for J.P. Morgan, Ameriprise, Pershing Balance Forward IK. Hidden field | **Swapnil** (Group 1) |
| 888043 | IST Favorites: show the full fund lineup | Jodi |
| 889482 | IST Edit button on Review is erroring (production issue) | Jodi |
| 891374 | IST Review tables have headers | Jodi |
| 890148 | IST Hybrid QDIA column headers on Review | Jodi |

Your Trakit row to confirm: the Implementation Tasks table lists one test row, owner Jodi Morrison, details "IST Testing by Jodi / Group1 Balance Forward Plan / Group2.2 IK Balance Forward Plan". That wording puts the two Group plans on Jodi's row. **Tell Jodi you own them**, so there are not two sets of production plans.

## 2. Timeline from the Trakit page

| When (11/20) | Task | Owner |
| --- | --- | --- |
| 10:02 PM | Implement IST G2.2 changes | Aashay Bhargava |
| 10:07 PM | Verify the changes | Aashay Bhargava |
| 11:00 PM | Test items | Jodi Morrison (and you for Group 1 and 2.2) |
| 11:00 PM | Trakit status = Completed | Palak Bhatt, Aashay |
| 11:00 PM | Notify NOC (psl_noc@ascensus.com, application.support@ascensus.com) | DevOps |

The header of the same page says start `20-11-2026 11:00 AM EST`, end `20-11-2026 12:00 AM EST`. That does not match the table. **Swapnil confirmed on 2026-11-20 8:50 AM that the release is today, Friday, 11:00 AM EST.** Read the PM times in the table as stale. Palak has not confirmed.

**Do not start in PRO until Aashay says the change is in and verified.** A run before the change tests the old email and the old code.

The Rollback table on the page is empty (Rollback Code, Rollback DBA, no owner). If a check fails, you tell Palak and Aashay. The rollback call is theirs.

## 3. What each story should do

### 867081 Welcome email

- Sent **once**, from `no-reply@ascensus.com`, **after** the sponsor finishes DocuSign. Not before.
- Group 1 sends **template B**. Group 2.2 sends **template A**. Erik Youdal confirmed that on 2026-11-12.
- Template B subject `Welcome to your Individual(k) plan`. Template A subject `Welcome to your Ascensus Individual(k) Plan`.
- Four images show: logo, green peak, `BalFwdQR.png`, gray pinnacle.
- The Balance Forward page link and the QR code open the Balance Forward page. Public page seen in QA: `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/`.
- Full checklist: `04-email-check-and-results-log.md`.

### 875477 recordkeepingEffectiveDate

- On a Transfer plan for Ameriprise, J.P. Morgan, or Pershing Balance Forward IK, the hidden field `recordkeepingEffectiveDate` is filled with today's date. Not editable, not on any screen.
- It feeds the Adoption Agreement amend/reinstate date, ARK Plan > Rules > Compliance > Document Effective Date, and Sybase `Client..PlanInfo.DocRevwEffDate`.
- The fix lives in the eApp **Acknowledgement (Sponsor)** module (named in the story's discussion). So read the value **after the sponsor finishes**, not after the advisor step. On 2026-11-18, before the fix was in QA, the field was absent in the payloads of Transfer plans 541168, 541169, 541170, and 541172 (see the story's `investigation.md`).
- QA result (your task 890361, Done): "RKD is populated with the correct date" for J.P. Morgan 541169, Pershing 541170, Ascensus 541172, Ameriprise 541358, State Farm 541356, with `"recordkeepingEffectiveDate": "11/19/2026"`. Milind confirmed. Format seen: `MM/DD/YYYY`.
- Expected today: `"recordkeepingEffectiveDate": "11/20/2026"`. At 11:00 AM Eastern the UTC date is also 11/20, so the rollover (after 7:00 PM Eastern) does not apply to a morning run. The story does not name a timezone. If you slip past 7:00 PM and see 11/21, ask before failing.

## 4. Why these plans

| Plan | Covers | Reason |
| --- | --- | --- |
| P1 Ameriprise Transfer | 867081 B and 875477 | Ameriprise firm is locked, no dealer CRD, no account number. Fewest fields. QA twin: plan 541359 (Ameriprise Transfer, finished). Ameriprise template B was proven in QA on plan 536668 |
| P2 Group 2.2 Startup | 867081 A | The only way to get template A |
| P3 J.P. Morgan Transfer (optional) | 875477 | AC says "same for Ameriprise and Pershing". Also proves the J.P. Morgan sentence |
| P4 Pershing Transfer (optional) | 875477 | Dealer CRD and one account number required |

Inference, not verified: the three products share one Sponsor Acknowledgement module, so one Transfer plan proves the deployment. P3 and P4 prove each product key.

Pick a different Group 1 product for P1 if you prefer. The per-product differences are in `02-test-data.md`.

## 5. Order of work

1. Before 11:00 AM EST: collect PRO links, set up the recorder. Section 7 questions are being asked by Swapnil and do not block the run.
2. After 11:00 AM EST, once Aashay says the release is deployed and verified: start **P1** (advisor part, about 10 minutes). Do not wait on mail.
3. While P1 mail arrives, start **P2** in a second browser profile or window (Sales Portal). The phone code for P2 needs you, so finish P1's sponsor step first if the phone is busy.
4. Sponsor portions and DocuSign for both.
5. Mails land. Screenshot per `04-...`. Send me the screenshots, I compare with template A or B.
6. Ask Aashay or Milind to read `recordkeepingEffectiveDate` for P1 (section 3).
7. P3 and P4 if allowed.
8. Hand the plan ids to Ops for cleanup. Write the results log.

## 6. Pass and fail

| Check | Pass |
| --- | --- |
| P1 Welcome | Template B. Subject, greeting `QA SWP 1120 Ameriprise Transfer IK Plan: <client number>` (business name from `02-test-data.md`), `Dear Swapnil Patil,`. Sentence says **Ameriprise**. Fax `218-855-6010`. No Next Steps. Four images. One mail, after DocuSign |
| P1 recordkeepingEffectiveDate | Present, today's date, `MM/DD/YYYY`. Not visible on any screen. `installationType` is `Transfer` |
| P2 Welcome | Template A. Subject `Welcome to your Ascensus Individual(k) Plan`. Next Steps with both Fort Washington addresses. "your investment provider". No fax. Four images. One mail, after DocuSign |
| Both | Links open. QR opens the Balance Forward page. No broken images |

A missing field is not a pass. If you cannot read the field, write **Not run** and say why.

## 7. Questions to settle

The send-ready version, grouped by person, is `06-questions.md`. The table below is the short list.

| # | Question | Ask |
| --- | --- | --- |
| 1 | Production test plans are cleaned up by emailing the plan list to Operations (see `08-cleanup-email.md`). Still open: does that also cover the Salesforce record, ARK plan, DocuSign envelope, and any Billtrust invoice? | Rebecca Wichner |
| 2 | How is `recordkeepingEffectiveDate` read in PRO? QA used `GET /fbu/uapi/modules/6792524815bdae364f7e8f7c/submissions/<submission-id>` with a signed-in Unqork session. The PRO module id is not known. Who reads it live, or can you get access? | Aashay, Milind |
| 3 | Release window. Swapnil says 11:00 AM EST today. Palak has not confirmed | Palak |
| 4 | Which timezone is "today" for the field? | Himanshu, Erik |
| 5 | Advisor CRD. Swapnil chose `009211` as the standing test CRD. Not yet tried in PRO. A CRD can pull in advisor details, and in PRO that could be a real person. QA used `6249274` | Erik |
| 6 | A synthetic SSN that PRO accepts. QA accepted area 900. PRO may validate. Never use a real one | Erik |
| 7 | Does Jodi also plan Group 1 and 2.2 plans? | Jodi |
| 8 | Does the Sales Portal in PRO need the Unqork employee login (Google sign-in)? QA did on 2026-11-19 | Aashay |
| 9 | QA Transfer plan 541359 sent `Ascensus Request for Prior Plan Information - 541359`. Does the same mail in PRO go to anyone outside Ascensus? You enter no prior provider contact, so it should come to you. Check where it went | Milind |
| 10 | Who owns rollback, and what is it? The page has no owner | Palak |

## 8. Risks

| Risk | What to do |
| --- | --- |
| Real artifacts in production (DocuSign envelope, Salesforce, ARK, invoice) | Answer question 1 first. Use the data in `02-test-data.md` only. One plan per scenario |
| Duplicate EIN stops the form ("Is this the right EIN?") | **Go Back.** Use the next EIN in `02-test-data.md`. Never submit the call or email follow-up |
| PRO phone or email code is slow | Do not start P2 until you can take the phone code |
| Mail lands in Junk or is late | Reload Outlook, check Junk, wait 5 minutes, then record it as late. Do not create a second plan for the same check |
| Images blocked in Outlook | Right-click the message > Download images. Then screenshot |
| DocuSign says images cannot be displayed | Seen in QA. Signature tabs still work. Click every "Required - Sign Here". Never click Finish Later or Decline |
| Wrong environment | Host must be `retsupport.unqork.io` or `secure.ascensus.com` for PRO, and the landing title and logo must match the product. Stop if not |

## 9. Optional rehearsal

You can run P1 once in **QA** first, with the same data sheet (new EIN), to learn the screens and capture the sponsor answers for a Transfer, which QA never recorded. Ask me if you want it. I have not run it.
