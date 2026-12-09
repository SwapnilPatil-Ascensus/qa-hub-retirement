"""CLI: open LogRocket sessions, open first session, run masking audit, write JSON report."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

# Allow running as `python -m logpocket.cli.run_masking_audit` before editable install
_SRC_ROOT = Path(__file__).resolve().parents[2]  # .../src
if str(_SRC_ROOT) not in sys.path:
    sys.path.insert(0, str(_SRC_ROOT))


def main() -> int:
    from playwright.sync_api import sync_playwright

    from logpocket.config import get_settings
    from logpocket.masking.patterns import find_matches, load_pattern_config
    from logpocket.pages.logrocket_flow import LogRocketFlow
    from logpocket.reporting.json_report import write_json_report

    parser = argparse.ArgumentParser(description="LogRocket masking audit (session replay)")
    parser.add_argument(
        "--index",
        type=int,
        default=0,
        help="Index of session to open from the list (default: 0 = latest/first)",
    )
    parser.add_argument(
        "--no-iframes",
        action="store_true",
        help="Do not scan iframe bodies (faster, less coverage)",
    )
    args = parser.parse_args()

    settings = get_settings()
    if settings.skip_browser:
        print("LOGPOCKET_SKIP_BROWSER is set; aborting.", file=sys.stderr)
        return 2
    if not settings.storage_state_path:
        print(
            "Missing LOGROCKET_STORAGE_STATE or file not found. See docs/SSO-AUTH.md",
            file=sys.stderr,
        )
        return 2

    config = load_pattern_config()
    findings: list[dict] = []

    with sync_playwright() as p:
        browser = p.chromium.launch(headless=not settings.headed, slow_mo=settings.slow_mo_ms)
        context = browser.new_context(storage_state=str(settings.storage_state_path))
        page = context.new_page()
        flow = LogRocketFlow(page)
        try:
            flow.goto_sessions(settings.sessions_url)
            flow.ensure_authenticated()
            flow.open_session_at_index(args.index)
            text = flow.collect_visible_text_for_audit(include_iframes=not args.no_iframes)
            findings = find_matches(text, config)
        finally:
            context.close()
            browser.close()

    payload = {
        "scenario": "masking-session-replay-v1",
        "sessions_url": settings.sessions_url,
        "session_index": args.index,
        "include_iframes": not args.no_iframes,
        "findings_count": len(findings),
        "findings": findings,
    }
    out = write_json_report(settings.project_root, "masking_audit", payload)
    print(f"Report written: {out}")
    # Non-zero if high-severity findings (for CI)
    high = sum(1 for f in findings if f.get("severity") == "high")
    return 1 if high else 0


if __name__ == "__main__":
    raise SystemExit(main())
