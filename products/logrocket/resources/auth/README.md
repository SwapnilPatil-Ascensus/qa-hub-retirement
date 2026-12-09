# Auth artifacts (local only)

Place exported Playwright **`storage_state.json`** here after you complete SSO in a browser (see [docs/SSO-AUTH.md](../../docs/SSO-AUTH.md)).

- Recommended filename: `storage_state.json` (matches `.env.example`)
- **Never commit** this file. It is listed in `.gitignore` via pattern if you name it `storage_state.json` at project root — the example path is `resources/auth/storage_state.json`; add to `.gitignore` explicitly.
