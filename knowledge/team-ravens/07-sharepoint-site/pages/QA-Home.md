# QA Home (draft for Team Ravens Site Page)

> Publish target: `Team Ravens` → Site Pages → **QA Home**  
> Source of truth for edits: this file. Do not paste passwords.

## Start here

1. New to Retirement QA? → [Access & FreshService](Access-and-FreshService.md) then day-1 checklist in QA Hub.
2. Need app links? → [QA Product Links](QA-Product-Links.md) (QA-first). Full matrix still on Team White.
3. Need architecture? → Team White [Architecture](https://ascensus0.sharepoint.com/sites/TeamWhiteCF/SitePages/MTP-Architecture-294981599.aspx) (Miro).

## Environments (short)

| Env | Unqork | Onboarding API | Rule |
| --- | --- | --- | --- |
| DEV | `retsupport-devx` | `internal-api-dev` | Dev testing |
| QA | `retsupport-qax` / `secure-qa` | `internal-api-qa` | **Default for QA** |
| PRO | `retsupport` / `secure` | — | Manual only; never automate from agents |

## Hard QA rules (always)

- QA hosts only for automation / agent walks.
- IST: stop before **Submit** on Review unless Swapnil says finish.
- No secrets in SharePoint pages or git (no `token=`, OTP, `.env`, shared passwords).
- TFS/ADO: read-only from agents; paste comments yourself.

## Today’s known blockers

| Issue | Impact | Status |
| --- | --- | --- |
| SecureAuth QA unavailable | BAML (`secure-qa`), Sales Portal / 2.2, some IST portal sign-ins → errors such as `Error processing request` | Environmental — wait for SecureAuth restore; not bad test data |

## People & sites

| Item | Link |
| --- | --- |
| Team Ravens home | https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/CollabHome.aspx |
| Team White | https://ascensus0.sharepoint.com/sites/TeamWhiteCF |
| FreshService tickets | https://servicedesk.ascensus.com/support/tickets |
| Local QA Hub knowledge | `knowledge/team-ravens/` in qa-hub |
