# Onboarding Knowledge Base — Weekend Reading Home

Picture-first guide for Swapnil. Read top to bottom, or jump by product. Everything here is **QA only**.

> Prefer Edge Read Aloud (`Ctrl+Shift+U`) for the smoothest voice. The hub Listen button also works; Edge Neural voices sound more natural.

## Start here — guided path (recommended)

**[Open the Learn path →](LEARN.md)** — one page at a time with Next links, mermaid maps, and hub deep-links. No hunting through random folders.

```mermaid
flowchart TB
  Start[New teammate or weekend review] --> Why[Why these apps exist]
  Why --> IST[IST — Investment Selection]
  Why --> DOE[DOE — Digital Onboarding]
  IST --> I1[Create a reusable QA link]
  IST --> I2[Walk the advisor screens]
  IST --> I3[Command center shapes]
  DOE --> D1[Group 1 partner landings]
  DOE --> D2[Group 2 BAML / ShareBuilder]
  DOE --> D3[Group 2.2 Sales Portal]
  I2 --> Words[Glossary and partner language]
  D1 --> Words
  Words --> Release[How releases and TrakIT work]
  Release --> Data[Sample QA test data]
```

## Start here (15 minutes)

1. **[Learn path (step-by-step)](LEARN.md)** ← begin here
2. [Why onboarding exists](00-why-onboarding.md)
3. [Words partners and teams use](01-glossary-and-language.md)
4. [Where to click in QA Hub](02-how-to-use-qa-hub.md)

## IST (Investment Selection Tool)

| Guide | What you get |
| --- | --- |
| [IST overview](ist/00-overview.md) | Why IST exists, Partner Dashboard vs Studio/Swagger |
| [Reusable link bank](ist/REUSABLE-LINK-BANK.md) | Proposal ids for top command-center rows (open links in hub) |
| [Screen atlas](ist/screens/README.md) | Every advisor screen with fields and screenshots |
| [Flows](ist/flows/README.md) | Happy path, Transfer/Takeover, models skip rules |
| [Command center baseline](../products/ist/Docs/COMMAND-CENTER-GUIDE.md) | Workbook columns and payload mapping |
| [Partner dashboard](../products/ist/Docs/PARTNER-DASHBOARD.md) | Business create form and QA export profile |

## DOE (Digital Onboarding Experience)

| Guide | What you get |
| --- | --- |
| [DOE overview](doe/00-overview.md) | Group 1 vs 2 vs 2.2 in one picture |
| [Group 1](doe/group1/README.md) | Partner landings · **550728** BF · **550734** Daily FB · **550735** Daily LC (Final) · [Victory](doe/group1/FIELDS-VICTORY.md) advisor · [Other partners](doe/group1/OTHER-PARTNERS.md) |
| [Group 2](doe/group2/README.md) | BAML IK atlas complete · ShareBuilder simulator notes |
| [Group 2 BAML fields](doe/group2/FIELDS-BAML-IK.md) | Screen-by-screen field atlas for Merrill IK |
| [Group 2 ShareBuilder fields](doe/group2/FIELDS-SHAREBUILDER.md) | Purchase simulator fields + redirect quirk |
| [Group 2.2](doe/group2.2/README.md) | Sales Portal Dynamic:Ascensus, Template A · plan **550730** atlas + [`FIELDS`](doe/group2.2/FIELDS-IK-DAILY-FEE.md) + [`WALKTHROUGH`](doe/group2.2/WALKTHROUGH.md) |
| [Sample test data](test-data/doe-sample-pack.md) | Synthetic people, unique EIN rules |
| [**OneNote test-data pack**](test-data/ONENOTE-TEST-DATA-PACK.md) | Copy-paste tabs: banks, SSN, EIN, CRD, NAICS, addresses, IST |
| [**Road to PRO test data (DOE)**](../../products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md) | Click-to-copy G1 / G2 / G2.2 release pack + team paste block |
| [**Road to PRO test data (IST)**](../../products/ist/Docs/ROAD-TO-PRO-TEST-DATA.md) | Click-to-copy IST naming, funds, CC cases + team paste block |
| [Plan ledger habit](../products/doe/Docs/PLAN-LEDGER.md) | How we prove a plan finished |
| [Ravens DOE deep dive](../team-ravens/02-doe-product/01-what-is-doe.md) | Product narrative 01–10 + 17 screenshots |
| [White / Ravens harvest](sharepoint/team-ravens-doe.md) | SharePoint-style notes (local mirrors only) |

## Releases, standards, and joining the team

| Guide | What you get |
| --- | --- |
| [Release & TrakIT habits](releases/README.md) | What SharePoint/Team White say we do each release |
| [Team White harvest](sharepoint/team-white-onboarding.md) | Platform access, IST release pointers, new-QA reading order |
| [Day-one onboarding](../00-getting-started/day-one-onboarding-checklist.md) | Access checklist |
| [Access verification page](/onboarding-access) | Live QA Hub access matrix |

## Career portfolio

- [Retirement QA portfolio](../../docs/RETIREMENT-QA-PORTFOLIO.md) — applications, technologies, participation, story list, resume bullets
- [Agent portfolio brief](../../docs/AGENT-PORTFOLIO-BRIEF.md) — paste-ready handoff for the next agent

## Session notes

- [Overnight build log](SESSION-LOG.md)

## Hard rules (read aloud)

- QA hosts only. Never open PRO from automation.
- Never update TFS from the agent. Draft comments for Swapnil to paste.
- Never store passwords, OTPs, portal tokens, or real SSNs in files.
- IST: stop before **Submit** on Review unless the case says finish.
- DOE: unique EIN in QA; OTP from SQL, shown in chat only.
