"""Write JSON audit reports under reports/json/."""

from __future__ import annotations

import json
from datetime import datetime, timezone
from pathlib import Path
from typing import Any


def write_json_report(
    project_root: Path,
    report_id: str,
    payload: dict[str, Any],
    subdir: str = "json",
) -> Path:
    out_dir = project_root / "reports" / subdir
    out_dir.mkdir(parents=True, exist_ok=True)
    ts = datetime.now(timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    path = out_dir / f"{report_id}_{ts}.json"
    with path.open("w", encoding="utf-8") as f:
        json.dump(payload, f, indent=2, ensure_ascii=False)
    return path
