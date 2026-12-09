# Setup on Windows

## Python

This repo targets **Python 3.11+**. If `python --version` fails in PowerShell:

1. Install [Python 3.12 from python.org](https://www.python.org/downloads/) (check **Add python.exe to PATH**), or use your org’s standard installer.
2. Close and reopen PowerShell; confirm:

```powershell
python --version
```

If the Microsoft Store alias interferes, disable **App execution aliases** for `python.exe` under **Settings → Apps → Advanced app settings → App execution aliases**.

### “Python was not found” / exit code 9009

PowerShell uses **9009** when a command (e.g. `python` or `py`) is not on **PATH**. Fix PATH + aliases as above, open a **new** terminal, then run `python --version` again. The automation scaffold was **not** installed in the agent environment because Python was unavailable there; your machine must have Python before `.\scripts\bootstrap.ps1` or `python -m venv .venv` will succeed.

## Project setup

```powershell
cd C:\Development\workspace\logPocket_Automation
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -U pip
pip install -e ".[dev]"
playwright install chromium
```

Run unit tests:

```powershell
pytest
```

Continue with [SSO-AUTH.md](SSO-AUTH.md) and [RUN-MASKING-AUDIT.md](RUN-MASKING-AUDIT.md).
