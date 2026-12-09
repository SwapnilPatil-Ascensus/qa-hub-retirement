# LogRocket runbook

Folder inside QA Hub: `C:\Development\workspace\qa-hub\products\logrocket`. Python and Playwright replay checker, plus story records in `products\logrocket\releases\`.

A LogRocket task starts in DOE (`products\doe\`) or IST (`products\ist\`) to generate the session. Note the time, partner, and business name, then review in LogRocket QA (`zid8eq/smallbusinessonboarding-qa`).

## Python Audit Setup (Optional)

```powershell
cd C:\Development\workspace\qa-hub\products\logrocket
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -e ".[dev]"
playwright install chromium
copy .env.example .env
```

Details: `products\logrocket\docs\SETUP-WINDOWS.md`, `products\logrocket\docs\SSO-AUTH.md`, and `products\logrocket\docs\RUN-MASKING-AUDIT.md`.

## Manual QA Review & Report Standard

- Project: `smallbusinessonboarding-qa` (`https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions`).
- Judge every typed field: **Masked (███)** = PASS, **Empty/Blank** = Observation, **Cleartext PII** = FAIL.
- Build deliverables in `products\logrocket\releases\<year>\sprint-<n>\stories\<id>-<slug>\` using `templates\QaReport.ps1` (`HTML + Word .docx` with running header & `Page X of Y` footer) and refresh `.\templates\Build-StoriesHome.ps1`.
