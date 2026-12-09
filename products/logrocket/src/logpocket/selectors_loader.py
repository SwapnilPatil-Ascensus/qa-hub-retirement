"""Load selector maps from config/selectors/*.yaml."""

from __future__ import annotations

from typing import Any

import yaml

from logpocket.paths import project_root


def load_selectors(name: str = "logrocket") -> dict[str, Any]:
    path = project_root() / "config" / "selectors" / f"{name}.yaml"
    if not path.exists():
        return {}
    with path.open(encoding="utf-8") as f:
        return yaml.safe_load(f) or {}
