# Architecture

## Goals

- **Reusable** automation for LogRocket (navigation + assertions + reports).
- **Configurable** selectors and sensitive-data rules **without** code changes where possible.
- **SSO-safe**: credentials live only in **Playwright storage state** on your machine, not in the repo.

## Layers

```mermaid
flowchart TB
  subgraph runnable [Runnable]
    CLI[cli/run_masking_audit.py]
    Pytest[tests/]
  end
  subgraph lib [src/logpocket]
    Pages[pages/logrocket_flow.py]
    Mask[masking/patterns.py]
    Rep[reporting/json_report.py]
    Cfg[config.py + selectors_loader.py]
  end
  subgraph config [config / resources]
    Sel[config/selectors/logrocket.yaml]
    Pat[resources/patterns/sensitive_patterns.yaml]
    Scn[resources/scenarios/*.yaml]
  end
  CLI --> Pages
  CLI --> Mask
  CLI --> Rep
  CLI --> Cfg
  Pages --> Sel
  Mask --> Pat
  Scn -.-> CLI
```

## Design choices

| Topic | Choice | Rationale |
|-------|--------|-----------|
| Language | Python 3.11+ | Simple CLI, YAML, good Playwright support |
| Browser | Playwright (Chromium) | Stable automation, storage_state for SSO |
| Locators | Role/locator first, YAML CSS fallback | LogRocket UI changes — centralize tuning |
| Masking check | Regex over visible text (+ iframes) | v1 heuristic; extend later with structured DOM/network |

## Limits (v1)

- **False positives / negatives** are possible: visible text scan ≠ pixel-perfect field audit.
- **Cross-origin iframes** may block frame access; reduce noise with `--no-iframes` or deepen selectors later.

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
