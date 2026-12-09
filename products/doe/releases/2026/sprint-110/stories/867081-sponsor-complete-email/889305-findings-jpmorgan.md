# 889305 — J.P. Morgan Welcome email findings

QA only. Plan `536669`. Onboarding `57d756ad-1640-4dee-bc6a-5483a37f4342`. Envelope `5805215e-9663-85d7-8198-28ab6cb60b39`. Signed 2026-11-11. Welcome mail 6:31 PM.

**Result for this product: Pass.** The Welcome mail matches template B with JP Morgan in the contribution sentence. Pershing also passed. Do not close task 889305 until Ascensus Balance Forward is checked the same way.

Screenshots for the work item:

![Greeting, plan name, client number](assets/889305-jpm-welcome-top.png)

![Contribution dollars go to JP Morgan](assets/889305-jpm-welcome-jpmorgan.png)

![Client number, QR code, phone, fax, and email](assets/889305-jpm-welcome-footer.png)

## What matched

| Check | Seen |
| --- | --- |
| Subject | `Welcome to your Individual(k) plan` |
| From / To | Ascensus to Swapnil Patil. Cc is the same address because advisor and sponsor were the same person. |
| Identity | `QA Harbor Books IK Plan: 536669` and `Dear Swapnil Patil,` |
| Body | Congratulations line, Resources heading, Balance Forward page, transactions, FAQ, Form 5500-EZ, Beneficiary, Salary Deferral, Contribution, Billtrust invoice, Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, Basic Plan Document. |
| Partner | "contribution dollars with deposit instructions to JP Morgan." |
| Absent, as required | No Next Steps. No Regular or Overnight delivery addresses. Does not say Ameriprise or "your investment provider." |
| Contact | Phone `877-221-0238`. Fax `218-855-6010`. Email `individual_k@ascensus.com`. Footer Copyright ©2025. |
| Images | All four loaded in Outlook on the web. QR shown at 140×140. Download images was not needed. |
| Balance Forward link | Present. Mimecast-wrapped, domain `ascensus.com`. |

## Not a failure of this email

- The QR image is `BalFwdQR.png` and it renders at 140×140. It was not scanned with a phone.
- Form and guide links are present. They were not each opened on this run. The Ameriprise Contribution Form link already reached a checked download page.
- The Balance Forward link was not opened again. On Ameriprise it opened `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/`.
- A DocuSign completion notice arrived with this mail. Attachments were not compared.
- On the adoption agreement, the plan effective date showed `01/01/2026` for a signature on `11/11/2026`. Same pattern as Ameriprise plan 536668. Worth one question to Erik if a November startup should be dated January 1. It is not part of the email acceptance criteria.
- DocuSign said the PDF page images could not be displayed. The fields were filled and every required signature completed. Documents on the envelope: 3101 Adoption Agreement, 10532-RPS Trust-Custodial Agreement - JP Morgan, Recordkeeping Service Agreement - JPMorgan BalFwd IK.
- The advisor firm was typed (QA Harbor Advisors). Ameriprise's firm was locked. Landing fees were $125 setup, $345 first participant, $150 each extra, and 0% asset fee. Ameriprise's first-participant fee was $375.

## Paste into the task

**Summary**
J.P. Morgan QA plan 536669 finished sponsor sign. The Welcome mail matches the partner template: business name, client number 536669, JP Morgan in the contribution sentence, fax 218-855-6010, and all four images including the Balance Forward QR code.

**Steps performed**
1. Finished the J.P. Morgan advisor flow for a new plan and opened the sponsor link from the setup mail.
2. Completed the sponsor screens and signed on the QA DocuSign site.
3. Opened the Welcome message in Outlook on the web and compared it to the approved partner sample.

**Results**
- J.P. Morgan Welcome mail: **Pass** — template B, client number 536669, contribution sentence names JP Morgan, QR code displays.
- Pershing later passed on plan 536670. Ascensus Balance Forward (536671, 536869) passes Group 1, approved by Erik Youdal 2026-11-12.
- Defects: **None** on this mail.
- **Verdict: Pass for J.P. Morgan.** Do not close the task until the other Group 1 products are checked.
