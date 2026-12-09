# Task 889305 — QA review: Sponsor Complete email

| Field | Value |
| --- | --- |
| **Type** | Task (QA review) |
| **ID** | 889305 |
| **Sprint** | 110 (2026) |
| **Assigned** | Swapnil Patil |
| **Environment** | QA only (`retsupport-qax`). Do not open PRO. |
| **TFS** | https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/889305 |
| **Parent story** | [867081](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/867081) — updated Sponsor Completion email (Balance Forward language, webpage, QR code) |
| **Checked** | 2026-11-11. Product Links page, four Group 1 QA landings, QA Sales Portal, and Outlook on the web. |

## Story 867081

As a Balance Forward sponsor / client, I want to receive an updated Sponsor Completion final communication email that uses the new language and includes the BF webpage information and QR code, so that I can complete the Balance Forward experience more independently.

**Acceptance criteria**

- The existing Sponsor Completion – Balance Forward – Sponsor Final Communication email is replaced with the new approved content.
- The email includes the Balance Forward webpage information from the approved content.
- The email includes the QR code that directs users to the Balance Forward webpage.
- Links and the QR code resolve to that webpage.
- Rendering is checked in a desktop mail client.
- Products named on the story: Ameriprise, J.P. Morgan, Pershing, and Ascensus.

## What this task is

Complete onboarding in **QA** for the five products below. When the sponsor portion is finished, open the Sponsor Complete email and compare it to the approved samples. The subject says **Welcome**, not "Sponsor Complete". That welcome message is the one to review.

If images are missing, right-click the message and choose **Download images**.

**Group 1:** Ameriprise, J.P. Morgan, Pershing, Ascensus Balance Forward.

**Group 2.2:** Ascensus IK Direct Balance Forward.

Approved samples are the two files in [Balance_Forward_Sample_Emails](Balance_Forward_Sample_Emails/Balance_Forward_Sample_Emails.zip). The same two files are attached to Erik Youdal's mail **Balance Forward Sample Emails** (Wed 11/11/2026 2:40 PM, Outlook on the web). His note says they are the Group 1 sample and the Group 2 sample.

| Sample file | Erik's label | Use for |
| --- | --- | --- |
| `Welcome to your Individual(k) plan` | Group 1 sample | Ameriprise, J.P. Morgan, Pershing. The attached example names **JP Morgan** in the contribution sentence. Ameriprise and Pershing must name themselves. |
| `Welcome to your Ascensus Individual(k) Plan` | Group 2 sample | Ascensus Balance Forward (Group 1) and Ascensus IK Direct Balance Forward (Group 2.2). |

## What to do

1. Use the QA links below. Do not open a `retsupport.unqork.io` (PRO) link.
2. Run one onboarding per product. Put your own Ascensus address on the sponsor. Synthetic business name.
3. Finish the sponsor sign step. Wait until the UI shows the sponsor portion complete.
4. In Outlook on the web, open the new message from `no-reply@ascensus.com`. Download images if they are blocked.
5. Check the acceptance rows in **What to check**. Save the message as `.eml` or `.msg` and a screenshot of the body.
6. Fill the execution log. The task passes only when all five cases pass.

Outlook today has Erik's sample attachments. It does not yet have a Sponsor Complete message from a QA onboarding. Those arrive only after step 3.

## Before you start

- NPA or office network, so QA mail and Unqork QA load.
- A mailbox you can read. Use your own Ascensus address or the team QA mailbox. Do not use a personal address.
- Synthetic business data only (fake business name, `@example.com` is fine only if mail is not required; for this test the sponsor address must be a mailbox you can open).
- One onboarding per product. Do not reuse one plan across products.
- Record the onboarding id shown on the QA screen. It is how you match the email to the run.

## How to finish onboarding (same path for every product)

1. Open the QA link for that product (table below). Confirm the landing title and logo match the product. If they do not, stop. You are on the wrong offering.
2. Start the advisor flow. Enter advisor name, email, business, address, and dealer number. Use a CRD only if the field is on the page.
3. Complete Plan Details with a new plan (client has no existing plan), a small fund list, and one default fund.
4. Submit the advisor portion. The advisor-completed mail may arrive. That mail is not this test.
5. Open the sponsor link from the sponsor mail (or the sponsor handoff on the confirmation screen).
6. Sign in with the sponsor one-time code. Complete the sponsor screens and sign (DocuSign or the sign step this product uses).
7. Wait until the UI shows the sponsor portion complete.
8. Open the mailbox for the sponsor address you entered.

Group 2.2 does not start from a Group 1 partner URL. Use the QA Sales Portal steps in the next section, then continue from step 5. The Sales Portal **Generate welcome email** message is the start-onboarding mail. It is not the Sponsor Complete mail.

## QA links (Group 1)

| Product | QA link |
| --- | --- |
| Ameriprise | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ameriprise&product=AmeripriseBalFwdIk |
| Pershing | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=bny-pershing#/display/67cf10aae89cad5001b1cdac?partner=pershing&product=PershingBalFwdIk |
| J.P. Morgan | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=jpm#/display/67cf10aae89cad5001b1cdac?partner=jpmorgan&product=JPMorganBalFwdIk |
| Ascensus Balance Forward | https://retsupport-qax.unqork.io/app/eapp-1737642567136?style=ascensus#/display/67cf10aae89cad5001b1cdac?partner=ascensus&product=AscensusBalFwdIk |
| Ascensus IK Direct Balance Forward (Group 2.2) | QA Sales Portal: https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 |

Source page (opened 2026-11-11, signed in): [DOE Product Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx). The four Group 1 URLs match the **QA: Group 1 - IK** table. The Sales Portal URL matches **Group 2.2: Sales Portal → QA**. DEV and PRO rows on that page are not for this task.

## Link check (2026-11-11)

| Link | Result |
| --- | --- |
| Ameriprise QA | Loads. Title: **Get started with an Ameriprise Individual(k)**. |
| Pershing QA | Loads. Title: **Get started with Pershing Individual(k)**. |
| J.P. Morgan QA | Loads. Title: **Get started with JP Morgan Individual(k)**. |
| Ascensus Balance Forward QA | Loads. Title: **Get started with an Ascensus Balance Forward Individual(k)**. |
| QA Sales Portal | Loads with no sign-in. Title: **Sales Portal - QA**. There is no menu item named "Ascensus IK Direct Balance Forward". |

**Sales Portal selections for case 05**

1. **Select plan type:** Individual(k) Plan.
2. **Select the Partner → Name:** Ascensus. That is the only partner in the list.
3. **Select the valuation method:** Balance Forward. Leave **Daily** unselected. Daily is a different product and shows Advisor Sold / Direct Sold. Balance Forward hides that choice.
4. **Select installation type:** Startup.
5. **Provide the following:** sponsor first name, last name, and the Ascensus mailbox you can open.
6. **Generate welcome email.** Open that mail and continue onboarding. The Sponsor Complete mail is the later Welcome message, after the sponsor finishes.

## Outlook

Checked Outlook on the web, mailbox Swapnil Patil, 2026-11-11.

- Message present: **Balance Forward Sample Emails**, Erik Youdal, 2:40 PM. Two attachments, same files as the sample zip. Body: "Attached are the Group 1 and Group 2 samples."
- No Sponsor Complete / Welcome message from `no-reply@ascensus.com` for a finished QA plan. That is expected until an onboarding is completed.
- Review the generated mail in this same Outlook on the web session (desktop browser). If images are blocked, **Download images**, then screenshot. That covers the story's desktop-client check.

## Sample emails (what to match)

Erik's zip has **two** messages, not one per product. Both are from `Ascensus <no-reply@ascensus.com>`. Both use the same four images, hosted on `exd.unqork.io`:

- `logo-ascensus.png` — Ascensus logo
- `peak-green-angle.jpg` — green header angle
- `BalFwdQR.png` — QR code for the Balance Forward web page
- `pinnacle-gray.png` — gray footer graphic

If any of those are broken, right-click the message and choose **Download images**, then look again. Pass only when all four display.

The names in the samples (Minnie Mouse, Donald Duck, Minnie's Muffins, client numbers 536229 and 536313) are Erik's examples. Your QA mail must show the sponsor name, business name, and 6-digit client number from **your** run.

### A — Ascensus direct template

File: `[EXTERNAL] Welcome to your Ascensus Individual(k) Plan.eml`

Use this for **Ascensus IK Direct Balance Forward (Group 2.2)**. The written case `889305-04` also points Group 1 Ascensus here. Erik Youdal approved Group 1 against the Group 1 sample (template B layout, fax present, no Next Steps) on 2026-11-12. Do not fail a Group 1 Ascensus mail for missing template A.

| Item | Sample |
| --- | --- |
| Subject | `Welcome to your Ascensus Individual(k) Plan` |
| Greeting | Client number and business on one line (`536313 Minnie's Muffins`), then the sponsor name (`Donald Duck,`) |
| Block that must be present | **Next Steps for your Individual(k) plan** — annual participant statements, set Ascensus as an interested party for quarterly investment statements, Regular Delivery (Box 599, Fort Washington, PA 19034) and Overnight Delivery (575 Pinetown Rd., Unit 599, Fort Washington, PA 19034) |
| Contribution form | Send the form to Ascensus ("us"). Send the dollars to **your investment provider**. Do not send the dollars to Ascensus. |
| Fax line | Not in this template |
| Contact | Phone `877-221-0238`, email `individual_k@ascensus.com` |
| Footer | "Everyone deserves to feel financially secure.", `www.ascensus.com`, Copyright ©2025 Ascensus, LLC |

### B — Partner template

File: `[EXTERNAL] Welcome to your Individual(k) plan.eml`

The file Erik sent is the **J.P. Morgan** wording. Use this layout for **J.P. Morgan, Ameriprise, and Pershing**. Only the partner name in the contribution sentence should change.

| Item | Sample |
| --- | --- |
| Subject | `Welcome to your Individual(k) plan` |
| Greeting | `Dear {sponsor name},` and a line `{business} IK Plan: {6-digit client number}` (`Minnie's Muffins IK Plan: 536229`) |
| Block that must be absent | No "Next Steps", no statements paragraph, no Regular or Overnight delivery addresses |
| Contribution form | Send the form to Ascensus. Send the dollars, with deposit instructions, to the **named partner**. The sample says **JP Morgan**. Ameriprise must say Ameriprise. Pershing must say Pershing. A J.P. Morgan mail that says "your investment provider" fails. An Ameriprise mail that says "JP Morgan" fails. |
| Fax line | `218-855-6010` is present |
| Contact | Phone `877-221-0238`, email `individual_k@ascensus.com` |
| Footer | Same as template A, including Copyright ©2025 |

### Shared body (both templates)

All of these must be present, and each form or guide link must open:

- "Congratulations on your decision to save for retirement and welcome to Ascensus."
- "Resources to Help You Successfully Manage Your Plan"
- Dedicated **Balance Forward Plan** web page for the Individual(k) plan
- Guidance on transactions and notifications to Ascensus
- Answers to frequently asked questions
- Detailed filing information for Form 5500-EZ
- Designation of Beneficiary Form — keep it; do not send a copy to Ascensus
- Salary Deferral Election Form — for the sponsor's records only
- Contribution Form — the partner-specific sentence above
- Invoicing from `ascensus@billtrust.com`, with the customer number and enrollment token on the invoice
- Individual(k) Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, Basic Plan Document
- "When contacting Ascensus… please have your 6-digit client number available" and that number matches the plan
- "Scan the QR code to access the Balance Forward web page."

## What to check

Fail the case if any row fails.

| Check | Pass |
| --- | --- |
| Which template | Group 1 Ascensus Balance Forward and Group 2.2 Ascensus IK Direct Balance Forward match template A. J.P. Morgan, Ameriprise, and Pershing match template B, with that partner's name in the contribution sentence. |
| One mail, after sponsor completion | Exactly one welcome message for this plan. It was not sent before the sponsor finished. |
| From / To | From `no-reply@ascensus.com`. To is the sponsor address you entered. |
| Subject | Template A or B, as the table above. Not the advisor-completed mail and not the Sales Portal welcome mail. |
| Names and client number | Sponsor name, business name, and 6-digit client number match this run. |
| Images | All four images display after **Download images** if they were blocked. |
| Partner leak | Template B names only this partner. Template A says "your investment provider" and does not name Ameriprise, Pershing, or J.P. Morgan. |
| New language | Body matches the sample for that template (Next Steps only on template A, partner name only on template B, shared resource list on both). This is the replacement of the old Sponsor Completion mail. |
| Balance Forward webpage | The sentence "We have a dedicated Balance Forward Plan web page for your Individual(k) plan" is present. Open **Balance Forward Plan web page**. It must load the Balance Forward page. Record the final URL. |
| QR code | Image `BalFwdQR.png` displays (alt text "Scan for balance forward information"). Scan it. It must open the same Balance Forward page as the text link. |
| Other links | Beneficiary, Salary Deferral, Contribution, Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, and Basic Plan Document links open. Do not follow a link that points at production. |
| Desktop rendering | Read the message in Outlook on the web on a desktop browser, after **Download images**. Layout is one column, images are not broken, and the QR is 140×140 and readable. |

## Cases

| ID | Product | Group | Match |
| --- | --- | --- | --- |
| TC-889305-01 | Ameriprise | 1 | Template B, contribution sentence says Ameriprise |
| TC-889305-02 | J.P. Morgan | 1 | Template B, contribution sentence says JP Morgan (the sample file) |
| TC-889305-03 | Pershing | 1 | Template B, contribution sentence says Pershing |
| TC-889305-04 | Ascensus Balance Forward | 1 | Template A |
| TC-889305-05 | Ascensus IK Direct Balance Forward | 2.2 | Template A |

Run 01 through 05. A product fails on its own. Do not mark the task passed if any of the five fails.

## Execution log

| Case | Onboarding id | Welcome mail received | Template (A or B) | Images after download | Result |
| --- | --- | --- | --- | --- | --- |
| 01 Ameriprise | `1aa868dc-ce1c-495e-8da1-2e346abb46d0` (plan `536668`, envelope `07392aa7-74a0-8aa4-8198-19b33cb30bba`) | Welcome at 5:23 PM, after DocuSign. Subject `Welcome to your Individual(k) plan`. | B | All four loaded, including `BalFwdQR.png` at 140×140. Download images was not needed. | Pass for this plan. Contribution sentence says Ameriprise. Client number 536668. Balance Forward link opens the public Balance Forward page. QR image was not scanned. |
| 02 J.P. Morgan | `57d756ad-1640-4dee-bc6a-5483a37f4342` (plan `536669`, envelope `5805215e-9663-85d7-8198-28ab6cb60b39`) | Welcome at 6:31 PM, after DocuSign. Subject `Welcome to your Individual(k) plan`. | B | All four loaded, including `BalFwdQR.png` at 140×140. Download images was not needed. | Pass for this plan. Contribution sentence says JP Morgan. Client number 536669. QR image was not scanned. |
| 03 Pershing | `58a017da-d97a-451a-942a-546e64db4193` (plan `536670`, envelope `a8bf2799-d842-84e2-803b-2e64dcb80bee`) | Welcome at 6:50 PM, after DocuSign. Subject `Welcome to your Individual(k) plan`. | B | All four loaded, including `BalFwdQR.png` at 140×140. Download images was not needed. | Pass for this plan. Contribution sentence says Pershing. Client number 536670. QR image was not scanned. |
| 04 Ascensus Balance Forward | First plan `536671`, submission `6af500f4468a2286c928b147`, envelope `e6962a83-f404-809d-80d2-a5088fba0b53`. Retry plan `536869`, onboarding `4055d504-a16b-4e88-885e-5f2a8ddeb68b`, submission `6af5c6ab468a2286c9290d55`, envelope `0cef2403-2bd8-8c65-81ba-14e90bb80c80`. | Plan 536671: Welcome at 7:14 PM on 2026-11-11, subject `Welcome to your Individual(k) plan`. Plan 536869: Welcome at 9:12 AM on 2026-11-12, same subject. Both say “your investment provider”. Both include fax 218-855-6010. No Next Steps or delivery addresses. Matches Erik's Group 1 sample. | Group 1 sample, approved by Erik Youdal 2026-11-12 | Four images present, QR 140×140 | Pass for Group 1. Test case expects template A, which belongs to Group 2.2. See [889305-findings-ascensus.md](889305-findings-ascensus.md). |
| 05 Ascensus IK Direct Balance Forward | Onboarding `6542e732-3b26-497c-bea6-c541c922785b`, submission `6af5e387468a2286c92929fa`, plan `536878`. DocuSign demo transaction `ti=b1847f23403547279bb3d4b584790b14`. Envelope id was not on the return page. | Welcome at 11:25 AM on 2026-11-12, subject `Welcome to your Ascensus Individual(k) Plan`. Greeting `536878 QA Oak Supply` then `Swapnil Patil,`. Next Steps and both Fort Washington addresses present. Contribution sentence says “your investment provider”. No fax. | A | Four images present. QR alt “Scan for balance forward information”, displayed 140×140. Download images was not needed. | Pass for template A. Form and guide links were not opened. QR was not scanned with a phone. See [889305-findings-ascensus-ik-direct.md](889305-findings-ascensus-ik-direct.md). |

## Verdict

- [x] Pass — all five Welcome mails match the sample Erik approved for that product. Group 1 Ascensus matches the Group 1 sample, not the written template A in case `889305-04`. Group 2.2 plan 536878 matches template A.
- [ ] Fail — defect logged: {ID}
- [ ] Blocked — NPA, mailbox, or sponsor sign-in

Task 889305 stays open. Form and guide links were not opened on the Group 2.2 mail, and the QR was not scanned with a phone. Same skipped checks as the Group 1 runs.

---

## Add these cases in TFS Test Plans

Portal: `http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_testPlans`

1. Open **Test Plans**. Pick the DOE / Onboarding plan your team already uses. If you have no plan you can edit, choose **New** > **Test plan**. Name it `DOE Sponsor Complete email`. Set the area path and iteration to Sprint 110.
2. In that plan, choose **New** > **Static suite**. Name it `889305 Sponsor Complete email`.
3. Select that suite. Choose **New test case** five times, once per row below. Paste the title, then the steps. Each step is one row: action in the left column, expected result in the right column.
4. On the test case, open **Add link** > **Existing item** > link type **Related**. Enter `889305`. Save.
5. Assign each case to yourself. Set Priority to 1.
6. When you run them: open the suite, **Run** > **Run for web application**, mark each step Pass or Fail, and attach the email (saved as `.msg` or `.eml`) plus a screenshot of the body after **Download images**.
7. On task 889305, the Related links will list the five cases. When all five pass, paste a short note on the task: products tested, onboarding ids, and that images displayed after download.

Shared steps for cases 01–04 (change only the product name and the URL):

**Title:** `889305-01 Sponsor Complete email — Ameriprise (Group 1)`

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Open the Ameriprise QA link (`product=AmeripriseBalFwdIk`). | Landing title and logo are Ameriprise Individual(k). |
| 2 | Complete the advisor flow with synthetic data. Write down the onboarding id. Use a sponsor email you can open. | Advisor portion shows complete. |
| 3 | Open the sponsor link, finish the sponsor screens, and sign. | UI shows the sponsor portion complete. |
| 4 | Open the sponsor mailbox. Find the message sent for this onboarding. | Exactly one message. Subject is `Welcome to your Individual(k) plan`. From `no-reply@ascensus.com`. It was not sent before step 3. |
| 5 | If images are missing, right-click and choose Download images. | Ascensus logo, green peak, Balance Forward QR code, and gray pinnacle all display. |
| 6 | Compare the body to template B in the sample zip. | Greeting is `Dear {name}` plus `{business} IK Plan: {client number}`. No Next Steps or delivery-address block. Contribution sentence names Ameriprise (not JP Morgan, not "your investment provider"). Fax `218-855-6010` is present. Client number matches this plan. |

Repeat with these titles and the matching URL:

- `889305-02 Sponsor Complete email — J.P. Morgan (Group 1)` — `product=JPMorganBalFwdIk`. Step 6: contribution sentence says **JP Morgan**.
- `889305-03 Sponsor Complete email — Pershing (Group 1)` — `product=PershingBalFwdIk`. Step 6: contribution sentence says **Pershing**.
- `889305-04 Sponsor Complete email — Ascensus Balance Forward (Group 1)` — `product=AscensusBalFwdIk`. Use template A: subject `Welcome to your Ascensus Individual(k) Plan`. Step 6 expects the Next Steps block and delivery addresses, "your investment provider", and no fax line.

**Title:** `889305-05 Sponsor Complete email — Ascensus IK Direct Balance Forward (Group 2.2)`

| Step | Action | Expected result |
| --- | --- | --- |
| 1 | Open the QA Sales Portal. Select Individual(k) Plan, partner Ascensus, valuation method Balance Forward, installation Startup. Enter sponsor name and a mailbox you can open. Generate welcome email. | One start-onboarding email arrives. This is not the Sponsor Complete email. The portal has no item named "Ascensus IK Direct Balance Forward". |
| 2 | Open the welcome email and continue onboarding through advisor and sponsor, including sign. Write down the onboarding id. | UI shows the sponsor portion complete. |
| 3 | Open the sponsor mailbox. | Exactly one message. Subject is `Welcome to your Ascensus Individual(k) Plan`. From `no-reply@ascensus.com`. Sent only after the sponsor finished. |
| 4 | If images are missing, right-click and choose Download images. Compare the body to template A. | All four images display. Next Steps and both delivery addresses are present. Contribution sentence says "your investment provider" and does not name J.P. Morgan, Ameriprise, or Pershing. No fax line. Client number matches this plan. |

---

## Story vs the mails we have (2026-11-12)

Outlook search: `Welcome to your`. This section uses the written cases on task 889305 and story 867081. It does not use anyone's later approval.

Story 867081 asks for the new Sponsor Completion content, the Balance Forward webpage, a QR code that opens that page, and a desktop read. Products named on the story: Ameriprise, J.P. Morgan, Pershing, and Ascensus. The task splits that into two templates.

**Template A** — subject `Welcome to your Ascensus Individual(k) Plan`. Greeting is the client number and business on one line, then the sponsor name. Next Steps and both Fort Washington addresses are present. Contribution sentence says "your investment provider". No fax.

**Template B** — subject `Welcome to your Individual(k) plan`. Greeting is `Dear {name}` and `{business} IK Plan: {number}`. No Next Steps and no delivery addresses. Contribution sentence names that partner. Fax `218-855-6010` is present.

The cases say A for Ascensus Balance Forward (Group 1) and for Ascensus IK Direct (Group 2.2). They say B for Ameriprise, J.P. Morgan, and Pershing, with that partner's name in the contribution sentence.

| Case | Plan | Story expects | Mail in Outlook | Against the story |
| --- | --- | --- | --- | --- |
| 01 Ameriprise | 536668, QA Muffin Shop, Wed 5:23 PM | B, sentence says Ameriprise | Subject `Welcome to your Individual(k) plan`. `Dear Swapnil Patil`. No Next Steps. Fax present. Sentence says Ameriprise. | Matches B |
| 02 J.P. Morgan | 536669, QA Harbor Books, Wed 6:31 PM | B, sentence says JP Morgan | Same B layout. Sentence says JP Morgan. | Matches B |
| 03 Pershing | 536670, QA Lake Bakery, Wed 6:50 PM | B, sentence says Pershing | Same B layout. Sentence says Pershing. | Matches B |
| 04 Ascensus Balance Forward | 536671, QA Market Press, Wed 7:14 PM. Retry 536869, QA Pine Studio, Thu 9:12 AM | A | Both subjects are `Welcome to your Individual(k) plan`. Both use `Dear`. No Next Steps. No delivery addresses. Fax is present. Sentence says "your investment provider", not a partner name. | Does not match A. The shell is B. The contribution sentence is the A sentence. |
| 05 Ascensus IK Direct, Group 2.2 | 536878, QA Oak Supply, Thu 11:25 AM | A | Subject `Welcome to your Ascensus Individual(k) Plan`. Greeting `536878 QA Oak Supply`, then the sponsor name. Next Steps and both addresses. Sentence says "your investment provider". No fax. | Matches A |

All six Welcome messages are in the inbox. The 9:12 AM and 11:25 AM rows each show twice in the search list. Each pair is the same message. Every mail has the four images, including the QR at 140×140, read in Outlook on the web.

The story also says the links and the QR open the Balance Forward page. The Ameriprise link opened `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/`. The other plan links were not opened. The QR was not scanned with a phone on any plan.

## Confirmed with Erik (2026-11-12)

Group 1 is template B. Group 2.2 is template A. Both match what we received.

- Ameriprise 536668, QA Muffin Shop: template B. Contribution sentence says Ameriprise.
- J.P. Morgan 536669, QA Harbor Books: template B. Contribution sentence says JP Morgan.
- Pershing 536670, QA Lake Bakery: template B. Contribution sentence says Pershing.
- Ascensus Balance Forward 536671, QA Market Press, and 536869, QA Pine Studio: template B. Subject `Welcome to your Individual(k) plan`, fax present, no Next Steps. Contribution sentence says "your investment provider".
- Ascensus IK Direct 536878, QA Oak Supply: template A. Subject `Welcome to your Ascensus Individual(k) Plan`, Next Steps, both Fort Washington addresses, "your investment provider", no fax.

Noticed: case `889305-04` still says Group 1 Ascensus should get template A. Erik confirmed Group 1 is template B, and the "your investment provider" sentence on that mail is expected. Template A is Group 2.2 only, and plan 536878 matches it.
