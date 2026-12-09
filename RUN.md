# QA Hub: Runbook & Operations

Unified local QA portal for Retirement QA: **DOE** (Group 1, Group 2, Group 2.2), **IST**, **LogRocket**, **Systems Knowledge Base**, and **Story Lifecycle**. Localhost / `qahub.localhost` only. **QA only.** Never modifies TFS and never opens PRO.

Project Root: `C:\Development\workspace\qa-hub`

---

## 1. Start QA Hub

```powershell
cd C:\Development\workspace\qa-hub
.\Start-QaHub.ps1
```

- Opens **`http://qahub.localhost/`** (if configured via `Setup-QaHubDomain.ps1`) or **`http://localhost:5090/`**.
- Flags: `-Port 5091` (alternate localhost port), `-NoBrowser` (start server without opening Edge).
- Stop anytime with `Ctrl+C`. Requires only built-in Windows PowerShell 5.1.

## 2. One-Time `qahub.localhost` Domain Setup (Run As Administrator)

```powershell
# In an elevated (Administrator) PowerShell:
cd C:\Development\workspace\qa-hub
.\Setup-QaHubDomain.ps1
```

No hosts-file edit is needed: Edge and Chrome resolve every `*.localhost` name to this PC themselves. (On the company PC the hosts file is locked to the `RSD\FILE_Modify_HOSTS` group, which is why `qahub.com` / `qahub.test` could not be used. `qahub.com` is also a real public website.) The script only registers `netsh http add urlacl` for port `80`, so normal daily starts via `.\Start-QaHub.ps1` bind `http://qahub.localhost/` without elevation. The admin window stays open and logs to `hub-data\domain-setup.log`; the button launcher logs to `hub-data\launcher.log`.

---

## 3. Standalone Stories Homepage

```powershell
.\templates\Build-StoriesHome.ps1
```

Scans every story under `products/*/releases/`, merges `hub-data/story-status.json`, updates `hub-data/stories-catalog.json`, and generates `stories-home.html` with **Current** vs **Archived** tabs, dates, verdicts, and direct links to HTML + Word `.docx` reports.

---

## 4. Product Execution Roots (All Inside `qa-hub`)

| Product | Folder | Run / Tools | Stories Path |
| --- | --- | --- | --- |
| **DOE** | `products\doe\` | `Open-QaApp.ps1`, `Get-QaPlanStates.ps1`, `Get-QaSql.ps1`, `Get-QaOtp.ps1` | `products\doe\releases\2026\sprint-<n>\stories\<id>-<slug>\` |
| **IST** | `products\ist\` | `Start-IstStudio.ps1` (http://localhost:5088) or Hub `Make QA link` | `products\ist\releases\2026\sprint-<n>\stories\<id>-<slug>\` |
| **LogRocket** | `products\logrocket\` | `python -m logpocket.cli.run_masking_audit` | `products\logrocket\releases\2026\sprint-<n>\stories\<id>-<slug>\` |
| **Knowledge Base** | `knowledge\` | Read-only mirror of Retirement KB + KT MP4 recordings (`knowledge\recordings\`) | N/A |

---

## 5. Strict Guardrails

- **Path & Secret Guard (`Resolve-Safe`):** Serves only files inside `qa-hub` roots; refuses `.git`, `.venv`, `.env`, `runs.json`, `storage_state.json`, `.key`, `.pem`, and names containing `password` or `secret`.
- **QA-Only `Make QA link`:** Requires header `X-QaHub: 1` and targets `https://internal-api-qa.ascensus.com/onboarding/api/investments` only. Portal links are returned in memory to the browser session and never written to disk.
- **PRO Separation:** Bookmarks strictly separate `QA`, `DEV`, `TOOLS`, and `PRO — Swapnil Only`. Agents never navigate to PRO.
