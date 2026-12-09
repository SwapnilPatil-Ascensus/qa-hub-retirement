# Run — masking audit

## What it does

1. Opens `LOGROCKET_SESSIONS_URL` using `LOGROCKET_STORAGE_STATE`.
2. Verifies you are **not** on the email/password login screen (SSO session valid).
3. Opens a session from the list (`--index`, default `0`).
4. Aggregates **visible text** from the page and **embedded frames** (replay).
5. Runs regex rules from `resources/patterns/sensitive_patterns.yaml`.
6. Writes `reports/json/masking_audit_<timestamp>.json`.
7. Exits **non-zero** if any **high**-severity finding exists (for CI).

## Commands

```powershell
cd C:\Development\workspace\logPocket_Automation
.\.venv\Scripts\Activate.ps1
python -m logpocket.cli.run_masking_audit
python -m logpocket.cli.run_masking_audit --index 1
python -m logpocket.cli.run_masking_audit --no-iframes
```

## Environment

| Variable | Meaning |
|----------|---------|
| `LOGROCKET_SESSIONS_URL` | Sessions list URL for your LogRocket project |
| `LOGROCKET_STORAGE_STATE` | Path to Playwright storage JSON |
| `LOGPOCKET_SKIP_BROWSER` | Set `true` to skip real browser (CI without auth) |
| `LOGPOCKET_HEADED` | Set `true` to watch the browser |
| `LOGPOCKET_SLOW_MO` | Milliseconds slow-mo (debug) |

## Output interpretation

- **findings**: each hit has `rule`, `severity`, `match`, `line_snippet`.
- Review snippets — they may be **false positives** (URLs, build numbers). Tune YAML patterns accordingly.
