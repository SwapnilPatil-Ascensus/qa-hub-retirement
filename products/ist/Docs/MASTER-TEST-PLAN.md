# IST master test plan — QA

Version: 2026-11-13. Owner of the run: Swapnil Patil. Tool: IST Studio at `C:\Development\workspace\ISTAppAutomation`.

This is the plan for stories that land on the Investment Selection Tool. It is not a plan for sponsor onboarding, and it is not a plan for production.

## Scope

In scope:

- Creating a QA investment from a real Command Center row
- The portal link, resume, and first-open versus second-open
- The advisor screens for the shape that row actually is
- Fund search, add, remove, and template upload
- Favorites that exist for that advisor and that command center
- Models, plan default, target date series, forfeiture, AFCA, review
- The known first-open miss on a deleted target-date fund (story 888041)

Out of scope until a story says otherwise:

- Any environment except QA
- Submit, except a case that is allowed to finish the investment
- Unqork Designer edits
- `writefundstoark`, `senddocumentstocliff`, disable, reset
- Rebuilding the team’s Excel-to-JSON generator
- Downloading the full eligible fund list
- Posting results into TFS. Draft the note. Swapnil pastes it.

## Entry

- Corporate network. Studio health says the QA API is reachable.
- The story names a behavior. If it does not name a product shape, start from command center 23 and say that you did.
- A new investment for anything that depends on first open.

## Exit

- The command center code on the GET matches the row you meant to test, or you have written that it did not.
- Each step says what the screen showed.
- Expected versus actual is specific. “Didn’t work” is not an actual.
- Submit state is explicit: not clicked, or clicked because the story said to finish.
- The note is drafted and handed over. The work item was not edited by the tool.

## Data

| Item | Rule |
| --- | --- |
| Proposal id | New 12-digit id per run |
| Business name | Contains that id |
| Advisor | Swapnil Patil, swapnil.patil@ascensus.com, unless the story needs a different advisor |
| Installation | Startup unless the story says Transfer |
| Default shape | Command center 23, plan type 401(k), managed account None |
| Fund known-good on that shape | VFIAX |
| Favorites on that shape, 2026-11-13 | invt12, invt123. Reload before you quote them. |
| Template | `Docs/Fund lineup template.xlsx`, column Ticker |

Asset-band rows are not entry data yet. The sheet stores a label and the API wants a number. Do not invent the number to force a 201.

## Suites

| Suite | Cases | When |
| --- | --- | --- |
| Link | TC-IST-001 to 004 | Every story, at least 001 |
| Portal and lineup | TC-IST-010 to 016 | Custom fund list |
| Models and default | TC-IST-020 to 023 | Custom models and custom default, or 888041 |
| Accounts and review | TC-IST-030, 031, 040, 041 | As the flags and the story require |
| Other shapes | TC-IST-050 to 052 | When the story is not the Ascensus custom path |

The steps and the pass lines are in `IstStudio/wwwroot/catalog.json` and on the Test plan page in the studio. That file is the case list. This document is the plan around it.

## Risks

| Risk | What we do |
| --- | --- |
| First open gets spent by exploring | Create a second link before the defect steps |
| Wrong shape filed as a bug | Read the flags before writing the actual |
| Submit closes the investment | Default is not to click it |
| Proposal id length rejected later | Keep the id. If POST returns 400 about the id, shorten and record the limit |
| Options endpoint mistaken for the matrix | Pick a row |
| Portal token pasted into a ticket | The note carries ids. The token stays in the local run file unless Swapnil asks for the link |
| Unqork module drift | Screens are what QA shows today. A Designer change can move a label. Re-read the screen. Do not defend an old label against the live page |

## Automation later

Studio covers link creation, history, favorite load, and ticker lookup. It does not click the Unqork wizard. That wizard is the next automation target, and only after the screen contracts above stay true on two shapes: command center 23, and one Fixed or NotAllowed row. Automating nine screens against one product and calling it the suite would hide the flags.

## Traceability

Stories come in as TFS product backlog items. The story note template is `templates/story-note.md`. Story 888041 is the reference defect for TC-IST-023. New stories get a case id only when the behavior is not already in the catalog. Do not clone the catalog into the work item.
