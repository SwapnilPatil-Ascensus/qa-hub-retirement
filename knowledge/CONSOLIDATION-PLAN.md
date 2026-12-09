# One repo for Team Ravens QA: plan (nothing moved yet)

Written 2026-11-20. **Nothing has been moved or deleted.** This is a proposal for Swapnil to decide.

## Where things are today

```mermaid
flowchart LR
  KB["qa-automation-kb<br>the map: how to, links,<br>Confluence mirror"]
  IST["ISTAppAutomation<br>IST stories, scripts,<br>Figma, regression"]
  DOE["doe-qa-automation<br>DOE stories, SQL scripts,<br>prod checkout"]
  LR["logPocket_Automation<br>LogRocket checks"]
  HUB["qa-hub<br>local app over all four"]
  HUB --> KB
  HUB --> IST
  HUB --> DOE
  HUB --> LR
```

The hub already reads all four. That is the part that works, so it stays.

## Proposal

```mermaid
flowchart TD
  R["ravens-qa (one repo)"]
  R --> A["products/ist"]
  R --> B["products/doe"]
  R --> C["products/logrocket"]
  R --> D["knowledge/ (this KB)"]
  R --> E["links/ (master links)"]
  R --> F["mirror/confluence-MTP"]
  R --> G["tools/qa-hub"]
  R --> H["tests/ (C# Playwright, later)"]
```

| Choice | Recommended | Why |
| --- | --- | --- |
| Keep git history of each repo | Yes. Use `git subtree add` or `git filter-repo` into folders | Story records have dates and decisions |
| Where it lives | A Cursor or TFS git repo, not GitHub public | Contains internal URLs |
| Big files | Do **not** commit Confluence attachments, mermaid.min.js copies, screenshots over a size limit. Keep them in SharePoint or Git LFS | The Confluence mirror is large |
| Secrets | Scan before the first push. No passwords, tokens, OTPs, or real SSNs | Standing rule |
| Hub | Same app. Change `hub.config.json` roots to the new folders | Fewer moving parts |
| Order | 1. Decide. 2. Back up all four folders. 3. Move IST. 4. Move DOE. 5. Move LogRocket. 6. Fix hub and rules. 7. Check every link | One piece at a time |

## What I need from you

1. Do you want it as a new repo with folders as drawn (recommended), or keep four repos and only add a top-level index?
2. Where should the repo live (Cursor-hosted, TFS git, or local only for now)?
3. Do other Ravens members need to use it? That decides if the folder names and README should be written for them.
4. Is SharePoint the long-term home for the Confluence mirror, or just a local copy?

Until you answer, the four repos stay as they are, and all new work follows `retirement/WHERE-WORK-GOES.md`.
