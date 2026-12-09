# 889305 findings — Ascensus Balance Forward

**Result: Pass for Group 1.** Erik Youdal approved the Group 1 Ascensus Welcome mail on 2026-11-12. The mail matches Erik's Group 1 sample layout. The earlier template A check was a mapping error in the test case, not a mail defect. Group 2.2 passed separately: plan 536878, [889305-findings-ascensus-ik-direct.md](889305-findings-ascensus-ik-direct.md).

Story 867081 / task 889305. QA only. Group 1 product `AscensusBalFwdIk`.

## Two runs

| Run | Plan | Business | What happened |
| --- | --- | --- | --- |
| First, 2026-11-11 | `536671` | QA Market Press | Sponsor signed. Welcome arrived Wed 11/11 at 7:14 PM, subject `Welcome to your Individual(k) plan`. Found 2026-11-12 in the inbox during the retry check. |
| Retry, 2026-11-12 | `536869` | QA Pine Studio | Sponsor signed. Welcome arrived at 9:12 AM, about a minute after DocuSign. Same subject and layout as plan 536671. |

Retry ids: submission `6af5c6ab468a2286c9290d55`, onboarding `4055d504-a16b-4e88-885e-5f2a8ddeb68b`, envelope `0cef2403-2bd8-8c65-81ba-14e90bb80c80`.

## What the Group 1 mail shows, against Erik's Group 1 sample

Erik's Group 1 sample (`[EXTERNAL] Welcome to your Individual(k) plan`) is the layout for Group 1 Balance Forward. The Ascensus mail uses the same subject and layout.

| Check | Erik's Group 1 sample | Plan 536869 (and 536671) |
| --- | --- | --- |
| Subject | `Welcome to your Individual(k) plan` | Same |
| Business and client number | Business name and a 6-digit client number | QA Pine Studio IK Plan: 536869 (QA Market Press IK Plan: 536671) |
| Contribution sentence | Names the partner | Says “your investment provider”. Erik accepted this for Ascensus. |
| Next Steps | Not in the sample | Not in the mail |
| Delivery addresses | Not in the sample | Not in the mail |
| Phone and email | Present | Present: 877-221-0238, individual_k@ascensus.com |
| Fax | `218-855-6010` in the footer | Present |
| Images | Logo, green divider, QR, gray mark | All four present. QR alt “Scan for balance forward information”, 140×140 |

## Test-case mapping issue

Story 867081 maps Ascensus Balance Forward (Group 1) to the Group 2 template A in the sprint test case. Erik's sample says otherwise. Template A (Next Steps, both addresses, no fax, subject `Welcome to your Ascensus Individual(k) Plan`) belongs to Group 2.2 Ascensus IK Direct. The test case steps 4 and 6 for `889305-04` should be corrected so the next tester does not mark this plan Fail.

## Screenshots

![Greeting and client number](assets/889305-ascensus-welcome-top.png)

![Contribution sentence says your investment provider](assets/889305-ascensus-welcome-provider.png)

![Footer has the fax line and no delivery addresses](assets/889305-ascensus-welcome-footer.png)

Plan 536671 top section: `assets/889305-ascensus-welcome-536671-top.png`.

## Notes

- QR code was not scanned with a phone.
- DocuSign page images said they could not be displayed. The four signature tabs still applied.
- The adoption agreement shows an effective date of 01/01/2026 on a signature date of 11/12/2026. Same question as the other Group 1 plans. Not an email criterion.
- Landing fees are $125 setup, $425 first participant, $150 each extra, 0% asset fee.
- Dealer CRD is required. At least one retirement account number is required.

## Paste into the task

```
Summary
Group 1 Welcome mail. Ameriprise 536668, J.P. Morgan 536669, Pershing 536670, and Ascensus Balance Forward 536671 pass Erik Youdal's Group 1 sample. Group 2.2 Ascensus IK Direct plan 536878 passes template A. See the Group 2.2 findings.

Steps performed
Signed Ascensus Balance Forward plan 536671 (QA Market Press) on 2026-11-11. Welcome arrived 7:14 PM. Signed retry plan 536869 (QA Pine Studio) on 2026-11-12. Both Welcome mails were compared to Erik's Group 1 sample.

Results
- Ameriprise 536668, J.P. Morgan 536669, Pershing 536670: Pass.
- Ascensus Balance Forward 536671 and 536869: Pass for Group 1, approved by Erik Youdal on 2026-11-12. Subject, fax, and layout match the Group 1 sample. The contribution sentence says "your investment provider", which Erik accepted.
- Test case note: `889305-04` expects Ascensus template A for Group 1. Template A belongs to Group 2.2. The test case needs correcting.
- Group 2.2 (Ascensus IK Direct Balance Forward) plan 536878 passes template A. Findings are in 889305-findings-ascensus-ik-direct.md.
```
