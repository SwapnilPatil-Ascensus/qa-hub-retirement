# Dev testing notes — task 897109

Himanshu marked **[897109 Dev testing](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/897109)** Done (2026-12-22). TFS attachments are **Outlook `.msg`** samples stored locally at:

`evidence/dev-testing-reference/`

| File | Subject (from filename) | QA use |
| --- | --- | --- |
| `_EXTERNAL_ _P2_ _Triggered_  Docusign Alert Fetch (1).msg` | DocuSign alert **Triggered** | **Email layout / priority (P2) reference only** — DocuSign is **out of scope** for 887568 |
| `_EXTERNAL_ _P2_ _Recovered_  Docusign Alert Fetch (1).msg` | DocuSign alert **Recovered** | Same — compare structure when **Onboarding API** mails arrive |

## What to copy from dev samples

When you receive **Onboarding API** alert mail in QA, expect similar structure:

- External / P2 (or configured priority) in subject or body
- **Triggered** when threshold breached; **Recovered** when healthy again
- Link or snippet pointing to UDLC / log context
- Alert name containing `retsupport-{env} - Onboarding API - Group {n} - {Get|Save}Onboarding - 4xx/5xx`

Open `.msg` files in Outlook on your workstation (not committed as extracted HTML — may contain internal URLs).

## Related dev tasks

| Task | Title | Relevance |
| --- | --- | --- |
| [897106](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/897106) | UDLC toolkit analysis | Where alerts live in UI |
| [897108](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/897108) | G1 Get/Save development | G1 paths |
| [900475](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900475) | G2 Get/Save | G2 paths |
| [900476](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900476) | G2.2 Get/Save | G2.2 paths |
| [897110](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/897110) | QA updation | Ask Himanshu for QA dashboard link + trigger steps |
| [900477](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/900477) | IST Get/Save | **Out of US scope** |