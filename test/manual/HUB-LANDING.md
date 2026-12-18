# Team Ravens — manual Unqork regression

This workspace lives inside **QA Hub** (private). Use it to browse cases, open QA URLs, and attach evidence before pasting **self-contained** copies into TFS.

| Section | What |
| --- | --- |
| **Group 1** | Eight partner landings + shared advisor / sponsor / dashboard |
| **Group 2** | BAML IK & Group portals, ShareBuilder simulator (**secure-qa** may block login) |
| **Group 2.2** | Sales Portal **combination matrix** + welcome email + advisor entry |
| **IST** | Command center **23** Custom — lineup, target date, favorites, Review (no Submit) |

## QA only

Never open production Unqork or production secure hosts. OTPs and portal tokens stay in chat or vault — not in case files.

## TFS filing

The agent **cannot** create work items in TFS — **you** create the plan in ADO, then paste cases.

| Action | Where |
| --- | --- |
| **Filing pack (30 cases)** | [#/manual/tfs-pack](http://localhost:5090/#/manual/tfs-pack) |
| TFS create plan | https://tfs.ascensus.com/tfs/PSG/Portfolio/_testManagement?_a=plans |
| Guide | Open **File in TFS** tab in hub |

Re-export after edits: `.\test\scripts\Export-AllTfsManualCases.ps1`

## Combination coverage (2.2)

The Sales Portal cascade multiplies plan type × valuation × channel × compensation × installation × partner product. See **G22 Sales Portal matrix** tab for the tracked combinations; add cases as QA proves each path.