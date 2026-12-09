# 889305 — Pershing Welcome email findings

QA only. Plan `536670`. Onboarding `58a017da-d97a-451a-942a-546e64db4193`. Envelope `a8bf2799-d842-84e2-803b-2e64dcb80bee`. Signed 2026-11-11. Welcome mail 6:50 PM.

**Result for this product: Pass.** The Welcome mail matches template B with Pershing in the contribution sentence. Do not close task 889305 until Ascensus Balance Forward is checked the same way.

Screenshots for the work item:

![Greeting, plan name, client number](assets/889305-pershing-welcome-top.png)

![Contribution dollars go to Pershing](assets/889305-pershing-welcome-pershing.png)

![Client number, QR code, phone, fax, and email](assets/889305-pershing-welcome-footer.png)

## What matched

| Check | Seen |
| --- | --- |
| Subject | `Welcome to your Individual(k) plan` |
| From / To | Ascensus to Swapnil Patil. Cc is the same address because advisor and sponsor were the same person. |
| Identity | `QA Lake Bakery IK Plan: 536670` and `Dear Swapnil Patil,` |
| Body | Congratulations line, Resources heading, Balance Forward page, transactions, FAQ, Form 5500-EZ, Beneficiary, Salary Deferral, Contribution, Billtrust invoice, Annual Guide, Plan Sponsor Guide, IRS Opinion Letter, Basic Plan Document. |
| Partner | "contribution dollars with deposit instructions to Pershing." |
| Absent, as required | No Next Steps. No Regular or Overnight delivery addresses. Does not say Ameriprise, JP Morgan, or "your investment provider." |
| Contact | Phone `877-221-0238`. Fax `218-855-6010`. Email `individual_k@ascensus.com`. Footer Copyright ©2025. |
| Images | All four loaded in Outlook on the web. QR shown at 140×140. Download images was not needed. |
| Balance Forward link | Present. Mimecast-wrapped, domain `ascensus.com`. |

## Not a failure of this email

- The QR image is `BalFwdQR.png` and it renders at 140×140. It was not scanned with a phone.
- Form and guide links are present. They were not each opened on this run. The Ameriprise Contribution Form link already reached a checked download page.
- The Balance Forward link was not opened again. On Ameriprise it opened `https://www.ascensus.com/assets/ascensus-balance-forward-individualk/`.
- A confirmation mail, `Confirmation: QA Lake Bakery Individual(k) onboarding complete`, arrived at 6:50 PM with the Welcome. That notice is not the story mail.
- DocuSign said the PDF page images could not be displayed. The fields were filled and all four required signatures completed. Documents on the envelope: 3101 Adoption Agreement, 10532-RPS Trust-Custodial Agreement, Recordkeeping Service Agreement - Pershing. The trust-agreement title does not include the partner name. J.P. Morgan's copy of that file did.
- Signature dates on the forms were `11/11/2026`. Startup was checked. The page images did not render, so the plan effective date was not read on this envelope. Ameriprise and J.P. Morgan both showed `01/01/2026`. Same question for Erik if a November startup should be dated January 1. It is not part of the email acceptance criteria.
- The advisor firm was typed (QA Lake Advisors). Dealer CRD was a required field on this product and was entered. Ameriprise's firm was locked and did not ask for a dealer CRD the same way.
- The participant screen required at least one account number. A synthetic traditional account was entered. Ameriprise and J.P. Morgan left both account numbers blank.
- Landing fees were $125 setup, $375 first participant, $150 each extra, and 0% asset fee. Same first-participant fee as Ameriprise. J.P. Morgan's first-participant fee was $345.

## Paste into the task

**Summary**
Pershing QA plan 536670 finished sponsor sign. The Welcome mail matches the partner template: business name, client number 536670, Pershing in the contribution sentence, fax 218-855-6010, and all four images including the Balance Forward QR code.

**Steps performed**
1. Finished the Pershing advisor flow for a new plan and opened the sponsor link from the setup mail.
2. Completed the sponsor screens and signed on the QA DocuSign site.
3. Opened the Welcome message in Outlook on the web and compared it to the approved partner sample.

**Results**
- Pershing Welcome mail: **Pass** — template B, client number 536670, contribution sentence names Pershing, QR code displays.
- Ascensus Balance Forward (536671, 536869) passes Group 1, approved by Erik Youdal 2026-11-12.
- Defects: **None** on this mail.
- **Verdict: Pass for Pershing.** Do not close the task until Ascensus Balance Forward is checked.
