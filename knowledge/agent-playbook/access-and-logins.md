# Access and logins

Check this before a session. It says what works, how to prove it, and what only Swapnil can do. Verified 2026-11-19 on Swapnil's machine after he moved to his personal Cursor account.

## The rule

An agent never types a password, never completes an Authenticator prompt, and never enters a one-time code on its own. When a sign-in is needed, the agent opens the page, says which system and which tab, and waits. Swapnil signs in. Then the agent re-checks.

## Systems

| System | How it signs in | How to prove it works | Status 2026-11-19 |
| --- | --- | --- | --- |
| QA database `Msvc_Onboarding` on `RDRE1-QDBBEC02,5100` | Windows login (`RSD\swpatil`). No password | `C:\Development\workspace\doe-qa-automation\Get-QaSql.ps1 -Action Ping` prints the server and login | **Working.** Read-only use |
| TFS `http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/` | Windows login | `Invoke-RestMethod -UseDefaultCredentials` on `_apis/wit/workitems/<id>?fields=System.Id,System.Title,System.State&api-version=4.1`. Or `ISTAppAutomation\scripts\Get-Story.ps1 -Id <id>` | **Working.** GET only. Never write |
| Outlook on the web `https://outlook.cloud.microsoft/mail/inbox` | Microsoft SSO and an Authenticator number match | Inbox list loads and shows today's mail | **Working after Swapnil approved the Authenticator prompt.** The integrated browser had no session at the start of the day |
| SharePoint `ascensus0.sharepoint.com` (DOE Product Links page) | Same Microsoft SSO | The page `MTP-_-DOE---Product-Links-310464363.aspx` loads with the QA tables | **Working** after the Outlook sign-in |
| Unqork QA `retsupport-qax.unqork.io` | Group 1 landings are public portal pages. The Sales Portal and Designer need an Unqork login. **Unqork Employee Login goes to Google sign-in** | Open the Sales Portal URL. A form means signed in. A "Login" page means not | **Not signed in.** The Sales Portal redirected to a login page. It loaded openly on 2026-11-11. Needs Swapnil |
| Unqork submission API `/fbu/uapi/modules/<module>/submissions/<id>` | Needs the Unqork session above | The JSON for one submission returns | **Not checked** (blocked by the line above) |
| DocuSign demo `apps-d.docusign.com` | None. You arrive from the signing link inside Unqork | The signing page opens from the Unqork redirect | Not checked today. Worked 2026-11-11, 2026-11-12 |
| LogRocket `app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions` | Microsoft SAML SSO, or email and password | The sessions list loads | **Not signed in.** The integrated browser shows the Log In form. On 2026-11-17 SAML sign-in returned Microsoft error 53003 (Conditional Access, device identifier unavailable). Do not try to get around it. Needs Swapnil or IT |
| LogRocket Python checker (`logPocket_Automation`) | Saved browser session `resources/auth/storage_state.json` | The file exists and `pytest` runs | **Not set up.** No `storage_state.json`, no `.env`, no `.venv` |
| IST QA API `internal-api-qa.ascensus.com` | No Authorization header was needed on 2026-11-13 | `GET /onboarding/api/investments/<id>` returns 200 | Not rechecked today. Stop on 401 or 403 |

## What to do when a check fails

1. Say which system and which tab.
2. Leave the sign-in page open and unlocked so Swapnil can use it.
3. Wait. Do not guess a password or open a second sign-in path.
4. Re-run the check. Record the new status in your story folder or `Docs/STATE-OF-WORK.md`.

## Browser notes

- The Cursor integrated browser keeps its own session. It was empty at the start of 2026-11-19. Chrome or Edge on the same machine do not share it.
- `browser_navigate` first, then `browser_lock`. Unlock when you give the browser back.
- Read the Outlook list with `browser_cdp` `Runtime.evaluate` on `[role=option]` aria-labels. Search needs Enter. Reload before you say a mail is missing.
- Cursor's review step can block reading a code from mail, typing the synthetic SSN, or submitting the Sales Portal referral. Swapnil approves the retry. Do not work around it.

## Things that never go in a file

Passwords. Portal and resume tokens (`token=` in a URL). One-time codes. A real SSN. A real routing or account number. If a screenshot shows one, crop it first.

## One-time codes

- Email and text codes are entered by Swapnil, or by the agent only when he says so.
- `Get-QaOtp.ps1` and `Get-QaSql.ps1 -Action Otp` read a code from the QA database. Use them only when he asks. Show the code in chat, and nowhere else.
- Group 2.2 sponsor sign-in has a second, phone code. Swapnil enters it.

## TFS

Read only, through GET or a WIQL query. No PATCH, no comment, no state change. A comment is drafted as HTML in the story folder. Swapnil pastes it and handles every work-item update.
