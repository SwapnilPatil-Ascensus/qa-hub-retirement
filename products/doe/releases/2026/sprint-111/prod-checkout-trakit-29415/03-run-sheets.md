# 03 - Run sheets

Values are in `02-test-data.md`. Screens and wording come from the QA runs of 2026-11-11 and 2026-11-12. PRO screens should match. **If a screen differs, stop, take a screenshot, and write it in the results log.** Do not guess.

## 0. Before every run

- [ ] Aashay confirmed the release is deployed and verified.
- [ ] Recorder is on (see `05-video-plan.md`). One clip per plan.
- [ ] The address bar host is `retsupport.unqork.io` or `secure.ascensus.com`. No `-qa` and no `-qax`. This is PRO on purpose.
- [ ] Browser zoom 100 percent. Other tabs closed. Your Outlook inbox is open in a separate window.
- [ ] Phone is next to you for the sponsor code.
- [ ] You have the plan's section from `02-test-data.md` open.
- [ ] Say the date and time on the recording.

## P1 - Group 1, Ameriprise, Transfer

Covers 867081 (template B) and 875477 (recordkeepingEffectiveDate).

### Advisor part (about 10 minutes)

| # | Screen | Do | Type or pick | You should see |
| --- | --- | --- | --- | --- |
| A1 | Landing: "Get started with an Ameriprise Individual(k)" | Open the PRO Ameriprise link. Check the title and logo. Leave the CRD box empty. Fill the three boxes. Click **Get started** | First `Swapnil`, last `Patil`, email `swapnil.patil@ascensus.com` | Ameriprise name and logo. Fees $125 setup, $375 first participant, $150 each extra participant (QA numbers, PRO may differ, write down what shows) |
| A2 | "Review your business information" | Firm name is already filled and locked. Fill the rest. Click **Continue** | CRD `009211`. Address `1 Test Drive`. City `Harrisburg`. State `Pennsylvania`. Zip `17110`. Email `swapnil.patil@ascensus.com`. Phone `(714) 307-4266` | Firm `Ameriprise Financial Svcs, LLC` cannot be edited. CRD is required here even though optional on the landing page |
| A3 | "Provide your client's business information" | Fill every box. Click **Continue** | First `Swapnil`, last `Patil`. Business `QA SWP 1120 Ameriprise Transfer`. Street `1 Fake Drive`. City `Raleigh`. State `North Carolina`. Zip `27601`. Email `swapnil.patil@ascensus.com`. Phone `(714) 307-4266` | A P.O. Box would be rejected |
| A4 | "Does your client already have an Individual(k) plan they are transferring?" | Click **Yes**. Two boxes appear. Fill both. Click **Finish** | Date `01/01/2026`. Sequence `001` | An error "Plan effective date cannot be today." means the date is wrong. Use `11/13/2026` |
| A5 | "You're all set!" | Take a screenshot. Note the time. Do not close the window yet | | Advisor gets a confirmation. Client gets a link |

### Two mails arrive now. Neither is the story mail.

| Mail | Subject | Do |
| --- | --- | --- |
| Sponsor setup | `Set-up your Individual(k) plan` | **Open this one. Click Get started.** It starts the sponsor part. Names Ameriprise. Logo, green peak, gray pinnacle. No QR code. No Balance Forward page |
| Advisor notice | `Individual(k) onboarding link sent to QA SWP 1120 Ameriprise Transfer` | Screenshot only. Do not click anything |

Write down the time both mails arrived.

### Sponsor part (about 20 minutes plus DocuSign)

The Get started link opens in a new tab. Sign-in may ask for an **email code** and then a **phone code** to `(714) 307-4266`. **You** enter both. Do not paste them in chat or a file.

| # | Screen | Do | Type or pick | You should see |
| --- | --- | --- | --- | --- |
| S1 | "Set up your Individual(k) in just a few minutes" | Click **I'm ready to get started** | | Ameriprise still named |
| S2 | "Before you start" (a modal) | Tick the box if it is not ticked. Scroll inside the modal if needed. Click **Continue** | | Owner-only rules. EIN, NAICS, establishment date are listed |
| S3 | "Review your business information" | Check the values the advisor typed. Click **Continue** | | `Swapnil Patil`, `QA SWP 1120 Ameriprise Transfer`, `1 Fake Drive`, your email and phone |
| S4 | "Tell us more about your business" | Fill. Click **Continue** | Establishment date `01/01/2018`. Tax year end `12/31`. EIN `27-9991120`. NAICS `541511`. Business type `LLC` | EIN mask `XX-XXXXXXX` |
| S5 | "Is this the right EIN?" (only if it appears) | Click **Go Back**. Use spare EIN 1 `38-9991120`. **Never submit the call or email follow-up** | | Appears only if the EIN is already in PRO |
| S6 | "Has the business ever had a non-IRA based retirement plan?" | If the advisor's Yes carried over, leave it and the sequence `001` as shown. Otherwise pick **Yes** and type `001`. Click **Continue** | | QA recorded **No** for a new plan. This is a Transfer, which QA never recorded here. Write down what the screen does |
| S7 | "Have the business taxes been filed for the prior tax year?" | Click **Yes**. **Continue** | | |
| S8 | "Great, we're happy to have you join us" | **Continue** | | |
| S9 | "Will anyone else participate in the plan?" | Click **No** | | |
| S10 | "Review the participation eligibility rules" | Leave as shown. **Continue** | | 21 years and 12 months preselected |
| S11 | "Tell us more about yourself" | Tick **It is the same as my business address**. Fill SSN and birth date. Leave account numbers blank. **Continue** | SSN `999-01-1120`. Birth date `01/01/1980` | Address locks. Your email is already there. Type the SSN yourself on screen |
| S12 | "Designate a successor plan administrator (optional)" | Click **Skip** | | |
| S13 | "Almost done" | Read it. **Continue** | | DocuSign must be finished in this session. **Never** click Finish Later or Decline |
| S14 | "Employer Acknowledgment" | Tick "I acknowledge that I am an authorized representative of the employer". **Continue** | | **This is the module story 875477 changed.** Note the time here |
| S15 | DocuSign | See rules below | | Documents: 3101 Adoption Agreement, 10532-RPS Trust-Custodial Agreement, Recordkeeping Service Agreement (Ameriprise) |
| S16 | "You're all set!" | A feedback dialog may show. Close it with **Close** or **Cancel**, not Submit. Screenshot | | Confirmation mail promised |

### DocuSign rules (production DocuSign is real)

1. Agree to electronic records. Adopt the signature (`Swapnil Patil`, initials `SP`).
2. Click **every** yellow "Required - Sign Here" tag. Then **Finish**.
3. A "Ready to Finish?" box appears. Click **Finish** again.
4. **Never** click Finish Later or Decline to Sign. Either forces a restart and leaves a half-finished envelope.
5. In QA the page images said "could not be displayed". The tags still worked. Production may differ.
6. The return URL ends with `event=signing_complete`. Do not copy the DocuSign URL into chat (it carries a token).

On a Transfer, **look at the Adoption Agreement** on the DocuSign page and note the **amend or reinstate date** and the plan effective date. Screenshot it. This is the visible effect of 875477 (see story). QA showed effective date `01/01/2026` on Startup plans. The Transfer layout was not recorded.

### Mails after the sponsor signs

Three to four mails. Note arrival times.

| Mail | Subject | Story mail |
| --- | --- | --- |
| Welcome | `Welcome to your Individual(k) plan` | **Yes. Template B. Screenshot per `04-...`** |
| Confirmation | `Confirmation: QA SWP 1120 Ameriprise Transfer Individual(k) onboarding complete` | No |
| DocuSign copy | `Completed: Your documents are ready for download.` | No |
| Prior plan info (Transfer only) | `Ascensus Request for Prior Plan Information - <plan>` | No. Note who it was sent to |

### recordkeepingEffectiveDate (875477)

You cannot see the field on any screen. That is correct. Someone with PRO Unqork access reads it.

Send Aashay or Milind: the client number, the sponsor start time, the submission id if your Get started link carried one (QA mails did not show it), and say **Ameriprise Transfer, ask for `data.rawData.recordkeepingEffectiveDate` and `installationType`**.

Expected: `"recordkeepingEffectiveDate": "11/20/2026"` and `"installationType": "Transfer"`. The date format in QA was `MM/DD/YYYY`. If the answer is `11/21/2026` and it was after 7:00 PM Eastern, that is the UTC rollover: log it as a question, not a fail.

## P2 - Group 2.2, Sales Portal, Ascensus Balance Forward, Startup

Covers 867081 (template A).

| # | Screen | Do | Type or pick | You should see |
| --- | --- | --- | --- | --- |
| G1 | Sales Portal (PRO) | Open the PRO Sales Portal link. Sign in with your Ascensus account if asked. **You** do the sign-in and any approval | | A Sales Portal page |
| G2 | Sales Portal form | Pick each option. Do not click Generate yet | Plan type **Individual(k) Plan**. Partner **Ascensus**. Valuation **Balance Forward** (not Daily). Installation **Startup**. Sponsor first `Swapnil`, last `Patil`. Email `swapnil.patil@ascensus.com`. Referral source: Google / web search | There is no menu item named "Ascensus IK Direct Balance Forward". The combination above is the product |
| G3 | Sales Portal | Click **Generate welcome email**. **Click once.** If the tab reloads, do not click again. Check your inbox first | | Mail `Set up your Individual(k) plan` arrives. QA took about a minute |
| G4 | The mail | Open it. Click the start link | | Not the Welcome mail. Screenshot it |
| G5 | Sponsor sign-in | Enter the six-digit email code (type all six in the first box). Then the phone code that comes to `(714) 307-4266` by text or call | | **You** enter both |
| G6 | Business screens | Same shape as the sponsor part of P1, but this sponsor **types** the business info. Use P2 values | Business `QA SWP 1120 Ascensus G22 Startup`. `2 Fake Drive`, `Portland`, `Oregon`, `97201`. EIN `36-9991120`. NAICS `541810`. Establishment `01/01/2018`. Tax year end `12/31`. `LLC` | If "Is this the right EIN?" shows, **Go Back**, spare EIN 2 `62-9991120` |
| G7 | Eligibility, participants | Prior non-IRA plan **No**. Taxes filed **Yes**. Other participants **No**. Leave eligibility as shown | | |
| G8 | "Tell us more about yourself" | Tick same as business address. SSN `999-02-1120`. Birth date `01/01/1980` | | Type the SSN yourself |
| G9 | Successor, "Almost done", Employer Acknowledgment | **Skip**. **Continue**. Tick the acknowledgment. **Continue** | | |
| G10 | DocuSign | Same rules as P1 | | Documents are the Ascensus set (no partner Recordkeeping Service Agreement). Write down what the list shows |
| G11 | "You're all set!" | Close feedback with Cancel. Screenshot | | |
| G12 | Mails | Welcome `Welcome to your Ascensus Individual(k) Plan`. Also Confirmation and DocuSign copy | | **Template A.** Screenshot per `04-...` |

## P3 and P4 (optional)

Repeat the P1 advisor and sponsor tables with the P3 or P4 data. Differences:

- Landing title names J.P. Morgan or Pershing.
- J.P. Morgan: firm is typed (not locked). Account numbers blank.
- Pershing: dealer CRD is required. Traditional account number `99911204` is required.
- The Welcome mail is template B. The sentence names J.P. Morgan or Pershing.
- Each product needs its own `recordkeepingEffectiveDate` read.

## If something goes wrong

| What | Do |
| --- | --- |
| Screen is not what this sheet says | Stop. Screenshot. Results log. Ask Erik |
| An error you cannot get past after two tries | Stop. Do not create a second plan for the same check. Ask |
| Mail late | Reload. Check Junk. Wait 5 minutes. Log the arrival time |
| Browser crash mid-run | Do not restart the plan. Reopen the Get started mail link. If the plan is gone, log it and ask Aashay before starting again |
| Anything that looks like it hit a real customer | Stop and call Palak and Aashay |
