# Team Ravens QA + Application pages — SharePoint URLs

**Site:** https://ascensus0.sharepoint.com/sites/TeamRavens

## Front doors (`00 - Start Here` only)

| Page | URL |
| --- | --- |
| **QA Home** | https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/00%20-%20Start%20Here/QA-Home.html |
| **Application Home** | https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/00%20-%20Start%20Here/Application-Home.html |

## Child folders

| Folder | Contents |
| --- | --- |
| `01 - QA Guides` | All `QA-*.html` except QA Home |
| `02 - Application Guides` | `DOE-*.html`, `IST-Overview.html` |

See `FOLDER-STRUCTURE.md` for the full map.

**Re-publish:**

```powershell
cd C:\Development\workspace\qa-hub
.\knowledge\team-ravens\07-sharepoint-site\scripts\Publish-TeamRavensPages.ps1
```

**Author:** Swapnil Patil · Team Ravens · Last updated 21 Dec 2026