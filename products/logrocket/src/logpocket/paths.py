"""Resolve project root so resources work in editable and installed layouts."""

from __future__ import annotations

import os
from pathlib import Path


def project_root() -> Path:
    """Directory containing `config/` and `resources/`."""
    env = os.getenv("LOGPOCKET_PROJECT_ROOT", "").strip()
    if env:
        return Path(env).resolve()
    here = Path(__file__).resolve()
    for p in (here.parent, *here.parents):
        if (p / "resources").is_dir() and (p / "config").is_dir():
            return p
    # Fallback: src/logpocket/ -> parents[2] = repo root in src layout
    return here.parents[2]
