# Team Ravens SharePoint — folder structure (published)

**Rule:** Only **two HTML files** live in `00 - Start Here`. Everything else is in child folders.

| Folder | What you open |
| --- | --- |
| **00 - Start Here** | `QA-Home.html` · `Application-Home.html` |
| **01 - QA Guides** | Access, product links, regression, test data, production readiness, … |
| **02 - Application Guides** | DOE overview, Group 1, Group 2 & 2.2, IST overview |
| **03 - Sprint QA Evidence** | Per sprint index + story proof (screenshots). See `QA-Sprint-Release-Evidence.html` |

**Navigation**

- From **QA Home** → gold **Application Home** button in the navy header + amber pill in the hub bar.
- From **Application Home** → link to **QA Home** in the intro.

**Publish** (bakes Mermaid → SVG, fixes cross-folder links):

```powershell
.\knowledge\team-ravens\07-sharepoint-site\scripts\Publish-TeamRavensPages.ps1
```

**Authoring** stays flat under `pages/` in QA Hub; publish script organizes into `00` / `01` / `02` automatically.