# Playbook — LogRocket session replay masking audit

**Objective:** Confirm sensitive user-entered values do **not** appear as cleartext in **LogRocket Session Replay** for Unqork flows.

## Scope (current)

- **In scope:** Visible text heuristics (page + iframes) using configurable regex rules.
- **Out of scope (later):** Pixel-level review, full network body inspection, every field-by-field matrix per screen.

## Preconditions

- Access to the LogRocket project (e.g. `smallbusinessonboarding-qa`) and VPN if required.
- `storage_state.json` per [SSO-AUTH.md](../SSO-AUTH.md).
- `.env` configured per [RUN-MASKING-AUDIT.md](../RUN-MASKING-AUDIT.md).

## Manual procedure (human)

1. Open **Session Replay** → **Sessions** list.
2. Pick **recent** sessions; vary flows and times (spot checks).
3. Open a replay; scrub timeline; pause on screens with **PII fields**.
4. Confirm values show **masked / placeholder** (e.g. after blur), not real data.
5. If unmasked fields appear, record **screen name**, **field type**, **steps** (no PII paste into public tickets).

## Automated procedure (this repo)

1. Run `python -m logpocket.cli.run_masking_audit`.
2. Open the JSON under `reports/json/`.
3. Triage each `findings` entry:
   - **True issue** → file defect to engineering / Unqork sanitization owners.
   - **False positive** → tune `resources/patterns/sensitive_patterns.yaml`.

## Exit criteria

- **Pass (automation):** zero **high**-severity findings after triage tuning for the environment.
- **Pass (manual):** representative sample of flows reviewed with no unmasked PII.

## Reporting template (ticket)

```text
Title: LogRocket replay — unmasked PII on [Screen]
Environment: QA / PROD (when enabled)
Session: [LogRocket internal ID or link — internal only]
Fields: [description, no cleartext values]
Expected: Masked / placeholder after blur
Actual: Cleartext visible in replay
```

## References

- LogRocket DOM sanitization: https://docs.logrocket.com/reference/dom
- LogRocket network sanitization: https://docs.logrocket.com/reference/network
