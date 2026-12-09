"""Unit tests for masking pattern matching (no browser)."""

from __future__ import annotations

from logpocket.masking.patterns import find_matches, load_pattern_config


def test_find_matches_email() -> None:
    cfg = load_pattern_config()
    text = "Contact us at person@example.com today"
    hits = find_matches(text, cfg)
    assert any(h["rule"] == "email" for h in hits)


def test_allow_substring_reduces_noise() -> None:
    cfg = load_pattern_config()
    text = "Name field shows Lauren Ibsen placeholder after blur"
    hits = find_matches(text, cfg)
    # Should not flag long_digit_run or email; Lauren is allowed
    assert hits == []
