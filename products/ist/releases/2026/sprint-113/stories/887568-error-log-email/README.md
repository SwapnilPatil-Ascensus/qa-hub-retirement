# 887568 — UDLC error log alerts (Get / Save Onboarding)

**Story:** [887568](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/887568)  
**QA task:** [899962](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/899962) (Swapnil)  
**Dev testing:** [897109](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/897109) (Done — sample **DocuSign** alert `.msg` files are **format reference only**, out of scope per story)

## What this story does

When **GetOnboarding** or **SaveOnboarding** returns **4xx/5xx** for **Group 1, Group 2, or Group 2.2**:

1. Unqork **UDLC Error Log** alert shows **Alert** status and updates **Last Triggered**.
2. Mail goes to **DigitalOnboarding@ascensus.com** (Triggered / Recovered pattern like dev samples).

**Out of scope:** DocuSign API alerts, OTP, PAS document, other endpoints. Task **900477** (IST Get/Save) is dev-complete but **not** in this US acceptance criteria.

## Open first

| File | Purpose |
| --- | --- |
| `887568-UDLC-Error-Log-QA-Report.html` | Report (plan + matrix + how we tested) |
| `QA-MANUAL-STEPS.md` | Step-by-step QA walk |
| `CONFIGURATION-MATRIX.md` | Alert names, paths, recipients |
| `test-cases.md` | TC-887568-* |
| `DEV-TESTING-NOTES.md` | What Himanshu attached on 897109 |
| `MAILBOX-ACCESS-RESEARCH.md` | DigitalOnboarding@ — SharePoint / access findings (no secrets in Hub) |
| `run-log.md` | Your execution log |
| `source/` | TFS read-only exports |

## Re-pull TFS

```powershell
.\products\ist\scripts\Get-Story.ps1 -Id 887568 -OutDir .\products\ist\releases\2026\sprint-113\stories\887568-error-log-email\source\887568
.\products\ist\scripts\Get-Story.ps1 -Id 897109 -OutDir .\products\ist\releases\2026\sprint-113\stories\887568-error-log-email\source\897109 -DownloadAttachments
.\products\ist\scripts\Get-Story.ps1 -Id 899962 -OutDir .\products\ist\releases\2026\sprint-113\stories\887568-error-log-email\source\899962
```

## Rebuild report

```powershell
.\products\ist\releases\2026\sprint-113\stories\887568-error-log-email\build-report.ps1
```