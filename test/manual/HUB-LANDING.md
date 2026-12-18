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

Team members **do not** have this repository. Use **Export for TFS** (hub button) or `test\scripts\Export-TfsManualCase.ps1` to produce paste-ready steps with **no git paths**.

## Combination coverage (2.2)

The Sales Portal cascade multiplies plan type × valuation × channel × compensation × installation × partner product. See **G22 Sales Portal matrix** tab for the tracked combinations; add cases as QA proves each path.