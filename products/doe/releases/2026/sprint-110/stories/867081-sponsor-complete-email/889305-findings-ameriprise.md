# 889305 — Ameriprise Welcome email findings

QA only. Plan `536668`. Onboarding `1aa868dc-ce1c-495e-8da1-2e346abb46d0`. Signed 2026-11-11. Welcome mail 5:23 PM.

**Result for this product: Pass.** The Welcome mail is the Sponsor Complete mail. It matches template B with Ameriprise in the contribution sentence. J.P. Morgan and Pershing also passed. Do not close task 889305 until Ascensus Balance Forward is checked the same way.

Screenshots for the work item:

![Greeting, plan name, client number, logo](assets/889305-ameriprise-welcome-top.png)

![Contribution dollars go to Ameriprise](assets/889305-ameriprise-welcome-ameriprise.png)

![Client number, QR code, phone, and fax](assets/889305-ameriprise-welcome-footer.png)

## What this email is supposed to prove

- The business name and the 6-digit client number from this run.
- `Dear` plus the sponsor name.
- The congratulations line and the shared resource list.
- Phone `877-221-0238`, fax `218-855-6010`, and `individual_k@ascensus.com`.
- Four images: logo, green peak, Balance Forward QR code, gray pinnacle.
- The Balance Forward link and the sentence that names this partner.

## What matched

| Check | Seen |
| --- | --- |
| Subject | `Welcome to your Individual(k) plan` |
| From / To | Ascensus to Swapnil Patil. Cc is the same address because advisor and sponsor were the same person. |
| Identity | `QA Muffin Shop IK Plan: 536668` and `Dear Swapnil Patil,` |
| Body | Congratulations line, Resources heading, Balance Forward page, transactions, FAQ, Form 5500-EZ, Beneficiary, Salary Deferral, Contribution, Billtrust invoice, Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, Basic Plan Document. |
| Partner | "contribution dollars with deposit instructions to Ameriprise." |
| Absent, as required | No Next Steps. No Regular or Overnight delivery addresses. Does not say JP Morgan or "your investment provider." |
| Contact | Phone `877-221-0238`. Fax `218-855-6010`. Email `individual_k@ascensus.com`. Footer Copyright ©2025. |
| Images | All four loaded in Outlook on the web. QR shown at 140×140. Download images was not needed. |
| Balance Forward link | Opens `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/` |

## Not a failure of this email

- The QR image is the approved `BalFwdQR.png` and it renders. It was not scanned with a phone.
- Form and guide links are present. The Contribution Form link reached a checked download page. The other files were not each opened.
- Two other messages arrived at the same minute: the onboarding-complete confirmation, and DocuSign "documents are ready." Those are not this test. Two DocuSign completion messages were in the inbox with the same visible subject. The attachments were not compared.
- On the adoption agreement inside DocuSign, the plan effective date showed `01/01/2026` for a signature on `11/11/2026`. Worth a question if a November startup should be dated January 1. It is not part of the email acceptance criteria.
- DocuSign said the PDF page images could not be displayed. The fields were filled and every required signature completed. That is a QA DocuSign display note, not a Welcome-mail defect.
- EIN `98-7654321` is already in QA and stops on "Is this the right EIN?" The run used `53-6668110` instead.

## Paste into the task

**Summary**  
Ameriprise QA plan 536668 finished sponsor sign. The Welcome mail matches the partner template: business name, client number 536668, Ameriprise in the contribution sentence, fax 218-855-6010, and all four images including the Balance Forward QR code.

**Steps performed**  
1. Finished the Ameriprise advisor flow for a new plan and opened the sponsor link from the setup mail.  
2. Completed the sponsor screens and signed on the QA DocuSign site.  
3. Opened the Welcome message in Outlook on the web and compared it to the approved partner sample.  
4. Opened the Balance Forward Plan web page link.

**Results**  
- Ameriprise Welcome mail: **Pass** — template B, client number 536668, contribution sentence names Ameriprise, QR code displays.  
- J.P. Morgan later passed on plan 536669. Pershing later passed on plan 536670. Ascensus Balance Forward (536671, 536869) passes Group 1, approved by Erik Youdal 2026-11-12.  
- Defects: **None** on this mail.  
- **Verdict: Pass for Ameriprise only.** Do not close the task until the other Group 1 products are checked.
