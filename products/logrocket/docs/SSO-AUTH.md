# SSO authentication (Playwright storage state)

LogRocket uses **corporate SSO**. This framework does **not** store usernames/passwords. You export a **Playwright storage state** file after a normal interactive login.

## Steps (Chromium)

1. Install deps (see [README.md](../README.md)).
2. Run the official Playwright codegen **or** use a small script to save state.

### Option A — Minimal Python script (recommended)

Create a one-off script locally (do not commit):

```python
# save_login.py — run once
from pathlib import Path
from playwright.sync_api import sync_playwright

OUT = Path("resources/auth/storage_state.json")
OUT.parent.mkdir(parents=True, exist_ok=True)

with sync_playwright() as p:
    browser = p.chromium.launch(headless=False)
    context = browser.new_context()
    page = context.new_page()
    page.goto("https://app.logrocket.com/")
    input("Log in with SSO in the opened window, then press Enter here…")
    context.storage_state(path=str(OUT))
    browser.close()

print("Saved:", OUT.resolve())
```

Run:

```powershell
.\.venv\Scripts\python.exe save_login.py
```

3. Point `.env` at the file:

```env
LOGROCKET_STORAGE_STATE=resources/auth/storage_state.json
```

## Rotation

When SSO sessions expire, re-run the save script. Old `storage_state.json` can be deleted.

## Security

- Treat `storage_state.json` like a **session cookie bundle**.
- **Do not** email it or check it into git.
