"""Load framework config from .env and YAML."""

from __future__ import annotations

import os
from dataclasses import dataclass
from pathlib import Path

import yaml
from dotenv import load_dotenv

from logpocket.paths import project_root as repo_root


@dataclass(frozen=True)
class Settings:
    sessions_url: str
    storage_state_path: Path | None
    skip_browser: bool
    headed: bool
    slow_mo_ms: int
    project_root: Path


def project_root() -> Path:
    return repo_root()


def load_dotenv_file() -> None:
    root = project_root()
    load_dotenv(root / ".env", override=False)
    load_dotenv(root / ".env.local", override=False)


def load_yaml_settings() -> dict:
    path = project_root() / "config" / "settings.yaml"
    if not path.exists():
        return {}
    with path.open(encoding="utf-8") as f:
        return yaml.safe_load(f) or {}


def get_settings() -> Settings:
    load_dotenv_file()
    root = project_root()
    sessions_url = os.getenv(
        "LOGROCKET_SESSIONS_URL",
        "https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions",
    )
    storage_raw = os.getenv("LOGROCKET_STORAGE_STATE", "").strip()
    storage_path = Path(storage_raw) if storage_raw else None
    if storage_path is not None and not storage_path.is_absolute():
        storage_path = root / storage_path
    skip_browser = os.getenv("LOGPOCKET_SKIP_BROWSER", "false").lower() in (
        "1",
        "true",
        "yes",
    )
    headed = os.getenv("LOGPOCKET_HEADED", "false").lower() in ("1", "true", "yes")
    slow_mo = int(os.getenv("LOGPOCKET_SLOW_MO", "0") or "0")
    return Settings(
        sessions_url=sessions_url,
        storage_state_path=storage_path if storage_path and storage_path.exists() else None,
        skip_browser=skip_browser,
        headed=headed,
        slow_mo_ms=slow_mo,
        project_root=root,
    )
