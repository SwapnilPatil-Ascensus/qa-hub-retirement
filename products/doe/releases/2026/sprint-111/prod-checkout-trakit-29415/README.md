# Production checkout plan - Trakit 29415 (release 2026-11-20)

Owner: Swapnil Patil. Scope: **DOE Group 1 and Group 2.2 only**. Stories **867081** (Welcome email) and **875477** (recordkeepingEffectiveDate). IST screens (888043, 889482, 891374, 890148) belong to Jodi Morrison.

This is a plan. Nothing here was run in production. No PRO page was opened to write it. Do not post anything to TFS from this folder.

## The short version

| | Plan | What it proves |
| --- | --- | --- |
| **P1** | Group 1, **Ameriprise** Balance Forward, **Transfer** | Story 867081 (Welcome mail is template B and names Ameriprise) **and** story 875477 (recordkeepingEffectiveDate is filled). One plan covers both. |
| **P2** | Group 2.2, Sales Portal, Ascensus Balance Forward, Startup | Story 867081 (Welcome mail is template A) |
| P3, P4 | Optional: J.P. Morgan Transfer, Pershing Transfer | Story 875477 names all three products. Run only if time allows and Ops can clean up |

Two plans minimum. About 75 to 90 minutes each, DocuSign included.

## Files

| File | Use it for |
| --- | --- |
| [01-plan.md](01-plan.md) | What changes, who owns what, timeline, risks, **questions to settle before the run** |
| [02-test-data.md](02-test-data.md) | Every value you type. Your email and phone are in every place a mail can go |
| [03-run-sheets.md](03-run-sheets.md) | Screen by screen: what to click, what to type, what you should see |
| [04-email-check-and-results-log.md](04-email-check-and-results-log.md) | What to screenshot, how to tell template A from B, and the log to fill in |
| [05-video-plan.md](05-video-plan.md) | Recording plan and what must not appear on screen |
| [06-questions.md](06-questions.md) | Questions for Anitha, Nic, Erik, Paul, Emanuel, Himanshu, Aashay, Milind, Palak, Jodi. Includes the "which Group 1 plan" confirmation and short Teams messages |
| [07-research-and-data-convention.md](07-research-and-data-convention.md) | What SharePoint already has (Team White, Team Ravens), and the `QA SWP 1120` naming rule for business names, EINs, and SSNs |
| [08-cleanup-email.md](08-cleanup-email.md) | How Ops cleans up production test plans (found in Russ Holm's forwarded thread) and the draft email for today |
| `prod-checkout-day-of.html` | The page you work from. Tabs: Today, Group 1 (P1), Group 2.2 (P2), Optional P3 and P4, Results and cleanup, Full docs. Each group tab has its **PRO link**, the values to type, the **expected Welcome mail** (template B or A) with today's values filled in, and QA screenshots of how it looked in Outlook. Click any value to copy it. Checkboxes and results remember where you are |
| `reference/` | Outlook screenshots from the QA runs (plans 536668 and 536878) used on the template tabs |

Rebuild the HTML after any edit: `.\Build-DayOfHtml.ps1`.

## Who does what today (updated 2026-11-20 10:36 AM)

| Group | Runs in PRO | Checks the mail | Plan |
| --- | --- | --- | --- |
| Group 1 (P1, Ameriprise Transfer, template B) | **Anita Moturi** (Team White) | Agent, in Swapnil's Outlook | Her run must use `swapnil.patil@ascensus.com` for every email so the Welcome mail lands in Swapnil's inbox |
| Group 2.2 (P2, Sales Portal, template A) | **Swapnil Patil** | Agent, in Swapnil's Outlook | As in `02-test-data.md` |
| Optional P3, P4 | Only if time allows | Agent | As in `02-test-data.md` |

Anita knows the system well, so she runs Group 1 and Swapnil runs Group 2. Swapnil can take over Group 1 if needed.

This folder belongs to the **DOE Production Checkout Agent** (`.cursor/skills/doe-prod-checkout/SKILL.md`). It is separate from the QA story agents. The runner says `Group 1 done` or `Group 2.2 done` when DocuSign is finished. The agent reads Outlook, compares the Welcome mail with template B or A, and gives Swapnil the client number for Milind. It never opens PRO and never updates TFS.

## Five things to settle first (details in 01-plan.md)

1. **Cleanup of production test plans.** Answered: after the release you email the plan list to Operations (Rebecca Wichner) who inactivates the plans in PRO. Draft in `08-cleanup-email.md`. Still unknown: whether the DocuSign envelope, Salesforce record, and ARK plan are covered.
2. **How to read recordkeepingEffectiveDate in PRO.** It is a hidden field in the Unqork submission, not on any screen. You said you have no access. Aashay or Milind has to read it, or you need access.
3. **The release window.** Swapnil confirmed it is **today, Friday 2026-11-20, 11:00 AM EST**. The Trakit task table still shows 10:02 PM implement and 11:00 PM test, which looks stale.
4. **Which timezone is "today".** After 7 PM Eastern it is already the next day in UTC. QA showed that rollover on 2026-11-12. A run at 11 AM EST is not affected.
5. **Test advisor CRD and test SSN for PRO.** Swapnil chose CRD `009211` and SSNs starting `999`. Not yet tried in PRO. See `Docs/PROD-TEST-DATA-STANDARD.md` in the DOE repo.

## Where the facts came from

- Trakit page `[20-11-2026] - IST Changes- Trakit [29415]` on Team Ravens SharePoint, read in your signed-in browser on 2026-11-19.
- TFS read-only: 867081, 875477, 890361, 892395, 892397 and its tasks.
- The QA records in this repo: `sprint-110/stories/867081-sponsor-complete-email/` and `sprint-111/stories/875477-recordkeeping-effective-date/`.
- Not verified: anything about PRO. Every PRO link, screen, and rule below is an assumption copied from QA unless it says otherwise.
