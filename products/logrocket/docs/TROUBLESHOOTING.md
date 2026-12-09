# Troubleshooting

## `Missing LOGROCKET_STORAGE_STATE or file not found`

Export storage state per [SSO-AUTH.md](SSO-AUTH.md) and set `.env`.

## `LogRocket login page detected`

Your session expired or storage state was from a different profile. Re-export `storage_state.json`.

## `Could not find a clickable session row/link`

The sessions list UI changed. Update `config/selectors/logrocket.yaml` — try:

- Broaden `sessions_list.session_row`
- Add a data-testid you see in DevTools

## Too many false positives

Edit `resources/patterns/sensitive_patterns.yaml`:

- Add **allow_substrings** for known placeholder text (e.g. mask labels).
- Tighten regex for `long_digit_run` or remove it.

## Too many false negatives

Masking might be visual-only or inside a **canvas** — text scan cannot see pixels. Next steps:

- Add targeted checks per screen with explicit selectors.
- Use LogRocket’s own DOM/network sanitization APIs in app code (engineering), not only test heuristics.

## Iframe / cross-origin errors

Some replay frames may be inaccessible. Run with `--no-iframes` to confirm main-page noise level; then improve frame-specific logic with engineering help.

## VPN / SSO

Run on a machine where **VPN + SSO** work the same as your manual browser session.
