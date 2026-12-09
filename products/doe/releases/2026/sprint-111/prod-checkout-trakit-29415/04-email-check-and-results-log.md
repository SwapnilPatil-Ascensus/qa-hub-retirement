# 04 - Welcome email check and results log

## 0. Plan (updated 2026-11-20): you say "done", I read the mail

You do not need to send screenshots. When you say the plans are done:

1. I open Outlook on the web in the browser, search the subjects below, and read each mail. Outlook must already be signed in as you. I never enter a password or code. If Outlook is signed out, I tell you.
2. I compare each Welcome mail with template A or B (section 2), and fill the verdict table (section 3).
3. I list every mail with its time, so you can see the sequence.
4. I send you the details: the client number for each plan, pass or fail per check, and anything that looked wrong.

Search these subjects:

| Subject | Plan |
| --- | --- |
| `Welcome to your Individual(k) plan` | P1 (and P3, P4): template B |
| `Welcome to your Ascensus Individual(k) Plan` | P2: template A |
| `Set-up your Individual(k) plan` and `Set up your Individual(k) plan` | start mails, not the story mail |
| `Individual(k) onboarding link sent to` | advisor notice, not the story mail |
| `Confirmation:` and `Completed: Your documents are ready for download.` | not the story mail |
| `Ascensus Request for Prior Plan Information` | Transfer only |

I match mails to plans by the business name: `QA SWP 1120 Ameriprise Transfer` (P1), `QA SWP 1120 Ascensus G22 Startup` (P2), `QA SWP 1120 JPM Transfer` (P3), `QA SWP 1120 Pershing Transfer` (P4).

## 0b. Plan id for Milind (Group 1)

Milind needs the **client number** (the 6-digit plan id) of the Group 1 plan. It is in the P1 Welcome mail (`QA SWP 1120 Ameriprise Transfer IK Plan: <client number>`) and in the Confirmation mail. I will read it and give it to you. Message:

"Milind, Group 1 Ameriprise transfer test plan from the 11/20 release: client number `<client number>`, business `QA SWP 1120 Ameriprise Transfer`, sponsor signed at `<time>`. Please check ARK Plan > Rules > Compliance > Document Effective Date, and `recordkeepingEffectiveDate` if you can read it. Expected date 11/20/2026."

Send the client number only. No codes or links.

## 1. What to send me (only if I cannot read your Outlook)

For each Welcome mail (P1, P2, and P3 or P4 if run), open it in Outlook on the web in a desktop browser. If images are blocked, click **Download images** first.

Take these screenshots, in this order, and name them like `P1-welcome-1-header.png`:

| # | What the screenshot shows | Why |
| --- | --- | --- |
| 1 | `header`: subject, From, To, time received. Message list showing there is **one** Welcome mail for this plan | Subject picks A or B. One mail only. From `no-reply@ascensus.com` |
| 2 | `top`: logo, greeting, business name and client number | Template and identity |
| 3 | `contribution`: the Contribution Form paragraph | The sentence says the partner (B) or "your investment provider" (A) |
| 4 | `nextsteps`: the area where "Next Steps" would be (A) or the area just above Resources (B) | Next Steps present on A, absent on B |
| 5 | `resources`: the resource list in the middle (Balance Forward page sentence, forms, guides) | Shared body |
| 6 | `footer`: QR image, phone, fax line (B only), email, copyright | Fax, QR, contact |

Also, if Outlook lets you: save the mail as `.eml` or `.msg` and put it in this folder under `evidence/`. I can read every link and every image URL from the file. Do not send me a screenshot that shows a code, a sign-in page, or a DocuSign link.

Optional, five minutes: click the **Balance Forward page** link and scan the QR code with your phone camera. Write the URL each one opens. QA never scanned the QR.

## 2. How I decide A or B

| | Template A (Group 2.2) | Template B (Group 1) |
| --- | --- | --- |
| Subject | `Welcome to your Ascensus Individual(k) Plan` | `Welcome to your Individual(k) plan` |
| Greeting | `<client number> <business>` on one line, then `Swapnil Patil,` | `Dear Swapnil Patil,` then `<business> IK Plan: <client number>` |
| Next Steps block | **Present.** Regular Delivery Box 599, Fort Washington, PA 19034. Overnight 575 Pinetown Rd., Unit 599, Fort Washington, PA 19034 | **Absent.** No delivery addresses |
| Contribution sentence | "your investment provider". No partner name | Names the partner. P1: **Ameriprise**. P3: JP Morgan. P4: Pershing |
| Fax `218-855-6010` | **Absent** | **Present** |
| Phone and email | `877-221-0238`, `individual_k@ascensus.com` | Same |
| Footer | "Everyone deserves to feel financially secure.", `www.ascensus.com`, Copyright ©2025 Ascensus, LLC | Same |
| Images | `logo-ascensus.png`, `peak-green-angle.jpg`, `BalFwdQR.png` (140x140, alt "Scan for balance forward information"), `pinnacle-gray.png` | Same four |
| Balance Forward link and QR | Open `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/` | Same |

Shared body (both): "Congratulations on your decision to save for retirement and welcome to Ascensus."; "Resources to Help You Successfully Manage Your Plan"; Balance Forward web page sentence; transactions guidance; FAQ; Form 5500-EZ filing information; Designation of Beneficiary; Salary Deferral Election; Contribution Form; Billtrust invoicing; Annual Guide; Plan Sponsor Guide; IRS Opinion Letter; Basic Plan Document; "Scan the QR code to access the Balance Forward web page."

Sample files from Erik: `releases/2026/sprint-110/stories/867081-sponsor-complete-email/evidence/sample-emails/`. Passing QA mails for the same products: plans 536668 (Ameriprise, B) and 536878 (Group 2.2, A).

Template rules (Erik Youdal, 2026-11-12): Group 1 Ascensus follows B with "your investment provider". Group 2.2 follows A. Group 1 for Ameriprise, J.P. Morgan, and Pershing follows B with the partner named.

## 3. Verdict table (I fill this when you say `Group 1 done` or `Group 2.2 done`)

| Check | P1 Ameriprise (B) | P2 Group 2.2 (A) | P3 J.P. Morgan (B, optional) | P4 Pershing (B, optional) |
| --- | --- | --- | --- | --- |
| Template matches | | | | |
| Subject | | | | |
| One mail, after DocuSign | | | | |
| From `no-reply@ascensus.com`, To is you | | | | |
| Name, business, client number match the run | | | | |
| Partner sentence correct, no leak | | | | |
| Next Steps and fax as expected | | | | |
| Four images | | | | |
| Balance Forward link opens | | | | |
| QR scanned | | | | |
| Result | | | | |

## 4. Results log (you fill in during the run)

### Timeline

| Item | Value |
| --- | --- |
| Aashay confirmed release in PRO at | |
| Recorder started at | |
| P1 started / advisor finished / sponsor signed | |
| P2 started / sponsor signed | |
| P3, P4 (if run) | |

### Story 867081

| Plan | Client number | Welcome arrived | Template | Verdict | Evidence file |
| --- | --- | --- | --- | --- | --- |
| P1 Ameriprise Transfer | | | B expected | | |
| P2 Group 2.2 Startup | | | A expected | | |
| P3 J.P. Morgan (optional) | | | B expected | | |
| P4 Pershing (optional) | | | B expected | | |

### Story 875477

| Plan | recordkeepingEffectiveDate (read by) | installationType | Expected | Pass or fail |
| --- | --- | --- | --- | --- |
| P1 Ameriprise Transfer | | | `11/20/2026`, Transfer | |
| P3 J.P. Morgan (optional) | | | `11/20/2026`, Transfer | |
| P4 Pershing (optional) | | | `11/20/2026`, Transfer | |

Adoption Agreement amend or reinstate date seen in DocuSign for P1:

### Anything that differed from the run sheet

| Screen | What you saw | Screenshot |
| --- | --- | --- |
| | | |

### Cleanup requested

| Plan | Client number | Asked who | Done |
| --- | --- | --- | --- |
| P1 | | | |
| P2 | | | |

### After the run

- [ ] `Group 1 done` said. Agent read the P1 mails and compared with template B.
- [ ] `Group 2.2 done` said. Agent read the P2 mails and compared with template A.
- [ ] P1 client number sent to Milind (you send it).
- [ ] Milind confirmed ARK Document Effective Date and recordkeepingEffectiveDate for P1 (11/20/2026).
- [ ] Palak told: both stories pass, fail, or not run, with the reason.
- [ ] Plan ids given to Ops for cleanup (after Milind looked).
- [ ] You post your own TFS comment. I draft it on request. I do not touch TFS.
