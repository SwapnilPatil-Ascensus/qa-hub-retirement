# 08 - Cleanup email for the production test plans

Found 2026-11-20 in your inbox: Russ Holm forwarded you (Thu 11/19 5:03 PM) "an email example of the info we send out to Clean up after we create onboarding records in Pro". It is the thread **"Test Plans created in PRODUCTION on <date> for Cleanup"**. Anitha Moturi has sent one after every Team White and Team Ravens deployment since September.

## How the process works (from that thread)

1. After the release, whoever created test plans in PRO emails the plan list. Anitha does it for Team White. She also listed Team Ravens plans from the 10/20 deployment.
2. Operations inactivates the plans in PRO. Rebecca Wichner, Manager, Transition Services - Operations, replies "IK plans have been inactivated" (examples: 9/30, 10/13). The thread shows her asking about extra test plans that reached Chorus, so Ops watches for test plans downstream.
3. Each line is: **plan id, offering key, and type (IK or Group)**. PRO plan ids are six digits starting `3` (for example 311427). The QA plan ids you have seen (541xxx) are different.
4. The sentence is: "Please inactivate the following plans in PRO that were created to test Team <name> deployment on <date>."

This answers question A4 in `06-questions.md` (who cleans up and how) and part of D3 (Russ Holm is on the cleanup thread's Cc line).

## Draft for today

Send it yourself after the runs, as a reply on the existing thread if you can, so the history stays together. Recipients copied from the Oct 29 mail. Check them before you send.

**To:** Rebecca Wichner `Rebecca.Wichner@retsupport.com`; Pankaj Dubey; Sherry Neal; Kathleen Jackson

**Cc:** Megan Lair; Jodi Morrison; Nic Kopetsky; Ian Macphail; Franklin Zabala; Max Shakirov; Kelly Strong; Lori Jordan; Russ Holm

**Subject:** `Test Plans created in PRODUCTION on Nov20th for Cleanup`

Body:

> Please inactivate the following plans in PRO that were created to test Team Ravens deployment on Nov20th (Trakit 29415). All are IK plans created from DOE for QA SWP 1120.
>
> | Plan | Offering | Type |
> | --- | --- | --- |
> | `<P1 client number>` | AmeripriseBalFwdIk | IK |
> | `<P2 client number>` | Dynamic:Ascensus | IK |
> | `<P3 client number, if run>` | JPMorganBalFwdIk | IK |
> | `<P4 client number, if run>` | PershingBalFwdIk | IK |
>
> Business names start `QA SWP 1120`.
>
> Thanks,
> Swapnil

I fill the plan numbers from the Welcome mails when you say the runs are done. You press send.

## Notes

- Do not send before the plan is signed. A plan that stopped part way may have no client number, and Ops should not be asked to chase it.
- The DocuSign envelope, Salesforce record, and ARK plan are not in the thread. Ask Rebecca whether inactivating the plan covers them.
- Milind (ARK check) and Rebecca (inactivate) both need the client number of P1. Give Milind the number first. Rebecca should inactivate only after Milind has looked.
