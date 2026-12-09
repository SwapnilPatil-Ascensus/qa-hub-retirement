"""Load and apply sensitive-data regex patterns for masking audits."""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import yaml

from logpocket.paths import project_root

_DEFAULT_PATTERNS = (
    project_root() / "resources" / "patterns" / "sensitive_patterns.yaml"
)


@dataclass(frozen=True)
class PatternRule:
    name: str
    regex: re.Pattern[str]
    severity: str


@dataclass(frozen=True)
class PatternConfig:
    rules: tuple[PatternRule, ...]
    allow_substrings: tuple[str, ...]


def load_pattern_config(path: Path | None = None) -> PatternConfig:
    p = path or _DEFAULT_PATTERNS
    with Path(p).open(encoding="utf-8") as f:
        raw: dict[str, Any] = yaml.safe_load(f) or {}
    rules: list[PatternRule] = []
    for entry in raw.get("patterns", []):
        name = str(entry["name"])
        regex = re.compile(str(entry["regex"]))
        severity = str(entry.get("severity", "medium"))
        rules.append(PatternRule(name=name, regex=regex, severity=severity))
    allows = tuple(str(x) for x in raw.get("allow_substrings", []))
    return PatternConfig(rules=tuple(rules), allow_substrings=allows)


def line_allowed(line: str, allow_substrings: tuple[str, ...]) -> bool:
    stripped = line.strip()
    if not stripped:
        return True
    lower = stripped.lower()
    return any(a.lower() in lower for a in allow_substrings if a)


def find_matches(text: str, config: PatternConfig) -> list[dict[str, Any]]:
    """Return list of findings with rule name, severity, match, and line context."""
    findings: list[dict[str, Any]] = []
    lines = text.splitlines()
    for i, line in enumerate(lines):
        if line_allowed(line, config.allow_substrings):
            continue
        for rule in config.rules:
            for m in rule.regex.finditer(line):
                findings.append(
                    {
                        "rule": rule.name,
                        "severity": rule.severity,
                        "match": m.group(0),
                        "line_number": i + 1,
                        "line_snippet": line.strip()[:500],
                    }
                )
    return findings
