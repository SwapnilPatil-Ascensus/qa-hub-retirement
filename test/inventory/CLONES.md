# TFS git clones (local)

Updated 2026-12-18. Shallow `master` unless noted.

| Repo | Path | Head (snapshot) | Why Ravens cares |
| --- | --- | --- | --- |
| **Onboarding** | `C:\Development\workspace\retirement-tfs\Onboarding` | `2b0cada` | Group 1 & 2 **Playwright** (C#), Onboarding API/Workflow **automation** |
| **Onboarding.AutomationTest** | `C:\Development\workspace\retirement-tfs\Onboarding.AutomationTest` | `e0fed66` | Older **JS Playwright** (BAML/SB IK & Group, hard stops, DocuSign) |
| **Onboarding.Experience** | `C:\Development\workspace\retirement-tfs\Onboarding.Experience` | `64d5765` | Group 3 / Sales Bridge (White) |
| **DCA** | `C:\Development\workspace\retirement-tfs\DCA` | `4805fc0` | Partner dashboard MFE E2E (not advisor IST Unqork) |

Refresh:

```powershell
cd C:\Development\workspace\qa-hub
.\.local\Clone-TfsRepos.ps1
```

Auth reads `.\.local\tfs-git-credentials.yaml` (PAT, **Code Read**). Git uses `Authorization: Basic` header, not the Windows password dialog.

Do not commit clones or PAT. Revoke the token in [TFS tokens](https://tfs.ascensus.com/tfs/PSG/_usersSettings/tokens) when you rotate it.