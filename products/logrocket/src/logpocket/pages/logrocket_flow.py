"""High-level LogRocket navigation for sessions list + replay."""

from __future__ import annotations

from typing import Any

from playwright.sync_api import Locator, Page, TimeoutError as PlaywrightTimeoutError

from logpocket.selectors_loader import load_selectors


class LogRocketFlow:
    def __init__(self, page: Page, default_timeout_ms: int = 45_000) -> None:
        self.page = page
        self.default_timeout_ms = default_timeout_ms
        self._sel = load_selectors("logrocket")

    def goto_sessions(self, url: str) -> None:
        self.page.goto(url, wait_until="domcontentloaded", timeout=90_000)

    def is_login_screen(self) -> bool:
        email = self.page.locator(self._sel.get("login", {}).get("email_input", 'input[type="email"]'))
        password = self.page.locator(
            self._sel.get("login", {}).get("password_input", 'input[type="password"]')
        )
        try:
            return email.is_visible(timeout=3_000) and password.is_visible(timeout=3_000)
        except PlaywrightTimeoutError:
            return False

    def ensure_authenticated(self) -> None:
        if self.is_login_screen():
            raise RuntimeError(
                "LogRocket login page detected. Export storage_state after SSO login — see docs/SSO-AUTH.md"
            )

    def _session_rows(self) -> Locator:
        css = self._sel.get("sessions_list", {}).get(
            "session_row",
            "table tbody tr, [data-testid*=session], a[href*='/sessions/']",
        )
        return self.page.locator(css)

    def open_session_at_index(self, index: int = 0) -> None:
        """Open a session from the list by index (best-effort across UI variants)."""
        self.ensure_authenticated()
        # Prefer links that look like session detail routes
        links = self.page.locator("a[href*='/sessions/']")
        count = links.count()
        if count > index:
            links.nth(index).click(timeout=self.default_timeout_ms)
            self.page.wait_for_load_state("networkidle", timeout=self.default_timeout_ms)
            return

        rows = self._session_rows()
        if rows.count() > index:
            rows.nth(index).click(timeout=self.default_timeout_ms)
            self.page.wait_for_load_state("networkidle", timeout=self.default_timeout_ms)
            return

        raise RuntimeError(
            "Could not find a clickable session row/link. Update config/selectors/logrocket.yaml"
        )

    def collect_visible_text_for_audit(self, include_iframes: bool = True) -> str:
        """Aggregate text from main page and optional iframes (replay embed)."""
        chunks: list[str] = []
        try:
            chunks.append(self.page.inner_text("body"))
        except PlaywrightTimeoutError:
            chunks.append("")
        if not include_iframes:
            return "\n".join(chunks)
        for frame in self.page.frames:
            if frame == self.page.main_frame:
                continue
            try:
                chunks.append(frame.locator("body").inner_text(timeout=5_000))
            except PlaywrightTimeoutError:
                continue
            except Exception:
                continue
        return "\n".join(chunks)
