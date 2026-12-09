# Group 1 Ameriprise — what actually happens (QA, 2026-11-11)

Walked on `AmeripriseBalFwdIk`. Plan `536668`. Advisor and sponsor are the same person. The screen order and how the plan id reaches the Welcome mail are in [10-group1-onboarding-flow.md](10-group1-onboarding-flow.md). The pass/fail note and screenshots are in [889305-findings-ameriprise.md](../06-ado-work/2026/sprint-110/889305-findings-ameriprise.md).

## Advisor screens

1. **Get started with an Ameriprise Individual(k).** Optional CRD, or first name, last name, email. Fees: $125 setup, $375 first participant, $150 each extra participant. **Get started.**
2. **Review your business information.** Firm name is already **Ameriprise Financial Svcs, LLC** and cannot be edited. CRD, address, state, zip, email, and phone are required here even though CRD was optional on the landing page. Phone mask is `(XXX) XXX-XXXX`. State is a searchable list.
3. **Provide your client's business information.** Sponsor first and last name, business name, street (P.O. Box is rejected), city, state, zip, business email, business phone.
4. **Does your client already have an Individual(k) plan they are transferring?** **No** for a new plan, then **Finish**. **Yes** asks for plan effective date and a 3-digit sequence number.
5. **You're all set.** The page says the advisor gets a confirmation and the client gets a link.

There was no separate dealer screen on this Ameriprise path.

## Emails sent at Finish (4:53 PM)

These two messages arrive together. They are not the Sponsor Complete Welcome.

| Mail | Subject | Who it is for | What it proves |
| --- | --- | --- | --- |
| Sponsor setup | `[EXTERNAL] Set-up your Individual(k) plan` | The business email | Ameriprise is named. **Get started** opens the sponsor flow on QA. Logo, green peak, and gray pinnacle load. No QR code and no Balance Forward web page. |
| Advisor notice | `[EXTERNAL] Individual(k) onboarding link sent to QA Muffin Shop` | The advisor email | Says the link went to QA Muffin Shop at the sponsor address. Next notice comes after the sponsor finishes. Resend contact: SmallBusiness@ascensus.com or 833-893-3233. Same three images. No QR code. |

## Sponsor screens after Get started

Opened from the setup mail. Still Ameriprise (`product=AmeripriseBalFwdIk`). Completed 2026-11-11 through DocuSign. Values are in [qa-tester-profile.md](qa-tester-profile.md).

1. **Set up your Individual(k) in just a few minutes.** **I'm ready to get started.**
2. **Before you start.** Owner-only rules, EIN, NAICS, establishment date. **Continue.**
3. **Review your business information.** Prefilled from the advisor: Swapnil Patil, QA Muffin Shop, ADDR-02, email, phone. **Continue.**
4. **Tell us more about your business.** Establishment date, tax year end (month-end list, `mm/dd`), EIN `XX-XXXXXXX`, 6-digit NAICS, business type (C Corp, S Corp, LLC, Partnership, Sole Proprietorship).
5. **Is this the right EIN?** Only if the EIN is already in QA. Do not submit the call/email follow-up. **Go Back** and use a new EIN.
6. **Has the business ever had a non-IRA based retirement plan?** **No** hides the plan sequence number. **Continue.**
7. **Have the business taxes been filed for the prior tax year?** **Yes**, then **Continue.**
8. **Great, we're happy to have you join us.** Transition into participants. **Continue.**
9. **Will anyone else participate in the plan?** **No** for the owner only.
10. **Review the participation eligibility rules.** Preselected age 21 and 12 months of service. Left as shown.
11. **Tell us more about yourself.** Name is already filled. Social Security number, birth date, and address are required. Checking **It is the same as my business address** copies the business address and locks those fields. Personal email is already the sponsor address. Traditional and Roth account numbers are optional.
12. **Designate a successor plan administrator (optional).** **Skip.**
13. **Almost done.** DocuSign must be finished in this session. **Finish Later** or **Decline to Sign** forces a restart.
14. **Employer Acknowledgment.** Check **I acknowledge that I am an authorized representative of the employer.** **Continue.**
15. DocuSign demo (`apps-d.docusign.com`, site `demo.docusign.net`). Agree to electronic records, adopt the signature, sign every required tab, then **Finish**. Documents on this envelope: 3101 Adoption Agreement (5 pages), 10532-RPS Trust-Custodial Agreement (11 pages), Recordkeeping Service Agreement - Ameriprise BalFwdIK (6 pages). The PDF page images said they could not be displayed. The fields and signature tabs still worked. Envelope `07392aa7-74a0-8aa4-8198-19b33cb30bba`. Return URL includes `event=signing_complete`.
16. **You're all set.** "We've sent you a confirmation email with a link to download and save your plan documents." A feedback dialog can be closed without submitting.

The adoption agreement on the DocuSign screen showed plan `QA Muffin Shop IK Plan`, sequence `001`, client number `536668`, startup, effective date `01/01/2026`, LLC, age 21, and 12 months of service.

## Mails after the sponsor signs (5:23 PM)

Three messages arrived together. Only the Welcome message is story 867081.

| Mail | Subject | What it is |
| --- | --- | --- |
| Sponsor Complete | `[EXTERNAL] Welcome to your Individual(k) plan` | Template B for Ameriprise. This is the mail to review. |
| Confirmation | `[EXTERNAL] Confirmation: QA Muffin Shop Individual(k) onboarding complete` | Plan-document download notice. Not the story mail. |
| DocuSign | `[EXTERNAL] Completed: Your documents are ready for download.` | Signed-document copy from DocuSign Test. Not the story mail. |

### Welcome mail vs template B (Ameriprise, plan 536668)

Checked in Outlook on the web, desktop browser, 2026-11-11 5:23 PM. From Ascensus. To and Cc are Swapnil Patil, because advisor and sponsor used the same address.

| Check | Result |
| --- | --- |
| Subject | `Welcome to your Individual(k) plan` |
| Greeting | `QA Muffin Shop IK Plan: 536668` and `Dear Swapnil Patil,` |
| Partner sentence | Contribution dollars with deposit instructions go to **Ameriprise**. The form itself goes to Ascensus. It does not say JP Morgan or "your investment provider". |
| Absent on template B | No Next Steps block. No Regular or Overnight delivery addresses. |
| Shared body | Congratulations line, Resources heading, Balance Forward sentence, transactions, FAQ, Form 5500-EZ, Beneficiary, Salary Deferral, Contribution, Billtrust invoice, Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, Basic Plan Document, client number `536668`, "Scan the QR code to access the Balance Forward web page." |
| Contact | Phone `877-221-0238`, fax `218-855-6010`, `individual_k@ascensus.com` |
| Footer | "Everyone deserves to feel financially secure.", `www.ascensus.com`, Copyright ©2025 |
| Images | Logo, green peak, `BalFwdQR.png` (alt "Scan for balance forward information", shown at 140×140), gray pinnacle. All four loaded. Download images was not needed. |
| Balance Forward link | Opens `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/` — "Understanding your Balance Forward Individual(k) Plan." |
| Other links | Present, Mimecast-wrapped, same hosts as the sample (`ascensus.com` and `exd.unqork.io`). The Contribution Form link reached a Mimecast "Download available" page. The other form and guide files were not each opened. The QR image file is the same `BalFwdQR.png` as the sample. The code itself was not scanned. |
