"""Sanity-check project root resolution."""

from __future__ import annotations

from pathlib import Path

from logpocket.paths import project_root


def test_project_root_contains_config_and_resources() -> None:
    root = project_root()
    assert (root / "config").is_dir()
    assert (root / "resources").is_dir()
    assert (root / "src" / "logpocket").is_dir()
