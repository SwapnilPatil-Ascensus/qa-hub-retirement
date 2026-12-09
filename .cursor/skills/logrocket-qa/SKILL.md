---
name: logrocket-qa
description: >-
  Checks LogRocket session replay in QA (zid8eq/smallbusinessonboarding-qa) inside
  QA Hub (products/logrocket/): judges fields Masked, Cleartext, or Empty and
  builds HTML + Word masking audit reports. QA only. Never update TFS.
---

# LogRocket QA (QA Hub)

Folder: `C:\Development\workspace\qa-hub\products\logrocket`.  
Read `products/logrocket/STATE-OF-WORK.md` and `products/logrocket/releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/README.md`.

## Workflow
1. Check access (`docs/ACCESS-AND-LOGINS.md`). If LogRocket prompts for SSO or Microsoft returns error `53003`, stop and ask Swapnil. Never bypass device policy.
2. Generate the session first in `products/doe/` or `products/ist/`, logging time, partner, plan/onboarding ID, and synthetic business name.
3. Review in `https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions`. Judge typed fields:
   - **Masked (`███`)** -> Pass
   - **Empty / Blank** -> Observation for dev
   - **Cleartext PII** -> Fail (name screenshot `*CLEARTEXT*.png`; NEVER copy cleartext SSN/password/OTP/token into text files)
4. Save deliverables under `products/logrocket/releases/<year>/sprint-<n>/stories/<id>-<slug>/`:
   Build HTML + Word `.docx` reports using `templates/QaReport.ps1` (`templates/REPORT-STANDARD.md`), paste-ready TFS HTML comment, update `products/logrocket/STATE-OF-WORK.md`, and run `.\templates\Build-StoriesHome.ps1`.
