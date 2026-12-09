# logpocket — LogRocket QA

Story records for a LogRocket check live in `releases/2026/sprint-<n>/stories/<story-id>/`. The current one is [879035](releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/README.md): Group 1 and Group 2 masking. Open the DOE app from `C:\Development\workspace\doe-qa-automation` first. The knowledge base only points here.

The rest of this repo is the Python replay checker. It does not submit an application.

# logpocket — LogRocket QA automation

Python + Playwright framework for **LogRocket Session Replay** checks, starting with **PII masking audits** on Unqork-backed apps.

## Prerequisites

- **Python 3.11+**
- **Playwright** Chromium (installed via CLI below)
- **LogRocket access** (SSO) — automation uses a **saved browser session** (`storage_state.json`), not your password in code

If `python` is not on your PATH on Windows, see **[docs/SETUP-WINDOWS.md](docs/SETUP-WINDOWS.md)**.

## Quick start

```powershell
cd C:\Development\workspace\logPocket_Automation
# Or: .\scripts\bootstrap.ps1
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -e ".[dev]"
playwright install chromium
```

### One-time SSO setup

See **[docs/SSO-AUTH.md](docs/SSO-AUTH.md)**. You export `resources/auth/storage_state.json` after logging in with your corporate account.

### Configure `.env`

```powershell
copy .env.example .env
# Edit .env: LOGROCKET_SESSIONS_URL, LOGROCKET_STORAGE_STATE
```

### Run masking audit

```powershell
python -m logpocket.cli.run_masking_audit
# Or: .\scripts\run_masking_audit.ps1
```

Report path: `reports/json/masking_audit_<timestamp>.json`

### Run unit tests (no LogRocket / no VPN)

```powershell
pytest
```

## Project layout

| Path | Purpose |
|------|---------|
| `src/logpocket/` | Core library (pages, masking, reporting, CLI) |
| `config/` | Settings + **selectors** (YAML, tune when LogRocket UI changes) |
| `resources/patterns/` | Regex rules for “should not appear cleartext” |
| `resources/scenarios/` | Human-readable scenario docs (YAML) |
| `resources/auth/` | **Local only** — `storage_state.json` (ignored by git) |
| `docs/` | Runbooks, troubleshooting, playbooks |
| `tests/` | Pytest |

## Documentation index

- [Architecture](docs/ARCHITECTURE.md)
- [Setup (Windows)](docs/SETUP-WINDOWS.md)
- [Verification (what to run)](docs/VERIFICATION.md)
- [SSO / auth export](docs/SSO-AUTH.md)
- [Run — masking audit](docs/RUN-MASKING-AUDIT.md)
- [Playbook — masking](docs/playbooks/PLAYBOOK-MASKING-SESSION-REPLAY.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## Relationship to “logpocket”

The repo name **logpocket** is a convenient folder label; this framework automates **[LogRocket](https://app.logrocket.com/)**.
