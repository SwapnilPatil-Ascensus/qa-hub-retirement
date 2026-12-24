# DigitalOnboarding@ascensus.com — access research (2026-12-24)

**Story:** 887568 alert recipient. **No passwords stored in QA Hub** (hub rule).

## What we searched

- QA Hub `knowledge/` mirrors (Team White **Useful Links**, **DOE Product Links**, **Access and Application Testing**, Team Ravens QA pages).
- TFS **887568** / **897109** / dev `.msg` samples.
- Repo grep for `DigitalOnboarding@`, `digitalOnboarding@`, shared mailbox docs.

## Result: no documented QA password in Hub

There is **no exported SharePoint page** in this workspace that lists **username/password** for **DigitalOnboarding@ascensus.com** for QA testers.

That does **not** prove it is nowhere on SharePoint — only that it is **not** in the local mirrors we have (passwords on live pages are often **REDACTED** in exports, e.g. `teamwhitedevelopers@ascensus.com` on DOE Product Links).

## Related addresses (do not confuse)

| Address | Where seen | Role |
| --- | --- | --- |
| **DigitalOnboarding@ascensus.com** | TFS 887568 AC | UDLC alert **recipient** (distribution / shared mailbox) |
| **digitalOnboarding@ascensus.com** | DocuSign completion PDFs (882650 evidence) | DocuSign **routing** identity; “Account Authentication (None)” — not alert mail |
| **digitalOnboardingTest@ascensus.com** | Onboarding API automation JSON | Test data, not the alert distro |
| **Test.Environment@ascensus.com** | Octopus PEK settings (Team Archers mirror) | PEK / ops mail target, not 887568 |
| **unqork-alerts@unqork.io** | Himanshu 897109 `.msg` | **Sender** of UDLC-style alerts in dev sample |
| **himanshu.mishra@ascensus.com** | 897109 `.msg` **To:** | Dev alerts delivered to **Himanshu**, not the distro in that sample |

## How dev tested mail (897109)

Samples in `evidence/dev-testing-reference/` are **DocuSign** alert examples (out of scope) but show the **email shape**: `[EXTERNAL] [P2] [Triggered|Recovered] …` from Unqork alerts. For onboarding API alerts, expect similar **Triggered / Recovered** subjects once QA triggers 4xx/5xx.

## Practical ways to read alert mail in QA

1. **Outlook Web — open another mailbox** (if IT already granted access):  
   https://outlook.cloud.microsoft/mail/inbox → profile → **Open another mailbox** → `DigitalOnboarding@ascensus.com`

2. **Your own inbox** — if you are on the **distribution list** or mail is **forwarded** to Ravens QA (ask Himanshu / Paul).

3. **Freshservice** — request **Full Access** or **Read** permission to the **Digital Onboarding** shared mailbox / DL membership (mirror a teammate who receives ops mail). Same pattern as `docs/ACCESS-AND-LOGINS.md` (never paste passwords in tickets).

4. **Live SharePoint search** (signed in): search tenant for `DigitalOnboarding@ascensus.com`, `shared mailbox`, `UDLC`, `monitoring`. Start points:
   - [Team White Useful Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Useful-Links-294991068.aspx)
   - [DOE Product Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx) (has **other** shared QA logins, not this distro)
   - [Team Ravens site](https://ascensus0.sharepoint.com/sites/TeamRavens)
   - Ask **Himanshu Mishra** (tasks **897109**, **897110**) what mailbox he used for QA alert verification.

5. **AC fallback** — if mail is blocked in QA, story AC allows documenting **IT allowlisting** instead of inbox proof.

## Documented shared QA logins (different accounts)

These **are** on mirrored SharePoint (passwords **not** copied here — open live page):

| Account | Document |
| --- | --- |
| `teamwhitedevelopers@ascensus.com` | [DOE Product Links](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-_-DOE---Product-Links-310464363.aspx), [Onboarding API Test Harness](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Onboarding-API-Test-Harness-(Unqork)-305959989.aspx) |

Use your **own** Unqork user when possible; harness shared login is for designers, not a substitute for **DigitalOnboarding@** alert inbox.