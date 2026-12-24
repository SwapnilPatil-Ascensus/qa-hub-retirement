# Team Ravens SharePoint — publish and upload

## What was built

- **Guides:** `00 - Start Here`, `01 - QA Guides`, `02 - Application Guides`
- **Sprint proof:** `03 - Sprint QA Evidence / 2026 /` — indexes for Sprints **110–113**, story pages with **160 PNGs** where `test-cases.md` + `evidence/` exist
- **Author standard:** `SPRINT-RELEASE-TESTING-STANDARD.md`

## Refresh staging (no SSO)

```powershell
cd C:\Development\workspace\qa-hub\knowledge\team-ravens\07-sharepoint-site\scripts
.\Publish-TeamRavensPages.ps1 -SkipUpload
```

Staging folder: `..\_publish-staging` (~197 files).

## Upload (browser SSO — run on your machine)

Complete login when the browser opens.

**Full site including sprint evidence:**

```powershell
.\Push-TeamRavensQaPages-Legacy.ps1 -PagesDir "C:\Development\workspace\qa-hub\knowledge\team-ravens\07-sharepoint-site\_publish-staging"
```

If folder create fails with **Access denied**, create **`Shared Documents / 03 - Sprint QA Evidence`** (and subfolders will be created on retry), or ask a site owner for **Contribute** on the library, then re-run.

**Guides only** (skip sprint PNG/HTML until folder exists):

```powershell
.\Push-TeamRavensQaPages-Legacy.ps1 -PagesDir "C:\Development\workspace\qa-hub\knowledge\team-ravens\07-sharepoint-site\_publish-staging" -SkipSprintEvidence
```

## One-shot publish + upload

```powershell
.\Publish-TeamRavensPages.ps1
```

## After upload — quick links

| Page | Path |
| --- | --- |
| QA Home | `…/00 - Start Here/QA-Home.html` |
| Sprint testing guide | `…/01 - QA Guides/QA-Sprint-Release-Evidence.html` |
| Sprint evidence 2026 | `…/03 - Sprint QA Evidence/2026/Sprint-Evidence-Home.html` |
| Sprint 113 index | `…/03 - Sprint QA Evidence/2026/Sprint-113/Sprint-113-Index.html` |

Base: `https://ascensus0.sharepoint.com/sites/TeamRavens/Shared%20Documents/`

## Each new sprint

1. Finish story `test-cases.md` + `evidence/*.png`.
2. Add sprint number to `Build-SprintEvidencePages.ps1` `-Sprints` default list when active.
3. `Publish-TeamRavensPages.ps1` and upload.

TFS plan **910112** stays the single evergreen manual regression — do not copy it into each sprint folder.