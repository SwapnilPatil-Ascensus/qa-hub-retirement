# Verification log

## Automated environment note

The CI/agent shell used while scaffolding this repo did **not** have `python` / `py` on **PATH**, so **pytest and Playwright were not executed in that environment**.

## What you should run locally

From the repo root (after [SETUP-WINDOWS.md](SETUP-WINDOWS.md)):

```powershell
pytest -v
playwright install chromium
python -m logpocket.cli.run_masking_audit
```

Expect: `pytest` passes unit tests; masking CLI writes a report **only if** `resources/auth/storage_state.json` exists and SSO is valid.

## Checklist

| Step | Command / action |
|------|------------------|
| Unit tests | `pytest` |
| Browsers | `playwright install chromium` |
| SSO file | Export `storage_state.json` per [SSO-AUTH.md](SSO-AUTH.md) |
| Smoke audit | `python -m logpocket.cli.run_masking_audit` |

When all pass on your machine, the framework is **verified** for your environment.
