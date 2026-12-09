# 05 — Security and data handling

> **Purpose:** rules that keep the automation from becoming a security or compliance problem — QA-only execution, secrets hygiene, PII in artifacts, safe third-party handling and supply-chain basics. DOE handles retirement-plan and financial data, so treat the *pattern* of the data as sensitive even when the values are synthetic.

## 1. Non-negotiables

| # | Rule | Enforced by |
|---|------|-------------|
| S1 | **QA only. Never PRO.** | `EnvironmentGuard` allow-list; PRs touching `Allowlist` need framework-owner approval |
| S2 | **No secrets in git** — passwords, tokens, OTP codes, client secrets, connection strings | Secret scan in CI (e.g. gitleaks pre-commit + CI), code review |
| S3 | **No real personal data** in tests, fixtures, screenshots or traces | Synthetic builders; review; artifact retention |
| S4 | **No copying of shared credentials** from wiki/KB pages | Request personal/service accounts (Q8) |
| S5 | **Read-only against backends** — the framework only calls `GET` on Team White APIs; writes happen through the UI (the system under test) | Facades expose reads only |
| S6 | **No DB access by default** | Adapter off; explicit config + approval to enable |

## 2. Secrets management

| Environment | Mechanism |
|-------------|-----------|
| Developer machine | `dotnet user-secrets` (per project) or environment variables; never committed |
| CI | TeamCity secure/password parameters (masked in logs) |
| Rotation | On personnel change and at least quarterly; document owner |
| Detection | Secret scanner on every PR + a one-time history scan before first push |
| Logs | Auth headers/cookies stripped by `ApiCallLogHandler`; OTP never logged |

If a secret is ever committed: **rotate first**, then remove from history, then file an incident note — deleting the file is not enough.

## 3. Test data and PII

| Topic | Rule |
|-------|------|
| Names/emails | Bogus + `QA-AUTO` prefix; emails on a non-routable/test domain unless an email test requires a real mailbox |
| SSN/TIN | Reserved/invalid ranges only; masked in all outputs |
| Bank info | Documented test routing/account numbers from reference data; never real accounts |
| Screenshots/traces | Contain whatever was typed → synthetic only; stored on restricted share; 30-day retention |
| Run exports | `created-onboardings.json` lists IDs only (no values) |
| Prod data | Never copied into QA fixtures — including "just one blob to replay" |

## 4. Network and access

| Topic | Rule |
|-------|------|
| API reach | CI agents reach QA hosts only; no outbound internet beyond NuGet/Playwright CDN (or an internal mirror) |
| Browser downloads | Playwright browsers installed from an approved mirror/cache if the agent is locked down `[NEED_INPUT]` |
| Public viewers | Never upload traces/reports to public sites (trace viewers, paste sites, AI web tools) |
| VPN | Local runs need VPN; framework error message must say so when DNS fails |

## 5. Third-party systems

| System | Policy |
|--------|--------|
| ShareBuilder, Merrill Edge, Vanguard Sales Bridge | Use QA simulators/demo pages provided by the team; no scripted traffic to real partner production sites |
| DocuSign/Sertifi | Sandbox/demo accounts only; limit automated envelopes (cost, rate limits); no real signer addresses |
| Mail providers | Dedicated QA mailbox; app-registration with least privilege (read one mailbox) |
| LogRocket | No integration that sends test data anywhere; read-only session URL link at most |

## 6. Secure coding for the framework itself

| Topic | Rule |
|-------|------|
| SQL (if the fallback adapter is ever enabled) | **Parameterised queries only** — the existing suite had string-concatenated SQL flagged by Fortify `[Doc]` |
| Deserialisation | `System.Text.Json` with explicit types; no `BinaryFormatter`, no `TypeNameHandling` |
| Logging | No sensitive values; sanitise user-controlled strings before writing to logs (log-forging) |
| Dependencies | Central package versions; `dotnet list package --vulnerable --include-transitive` in the PR/nightly pipeline; licence check |
| Static analysis | .NET analyzers (security rules) + Fortify scan if the org requires it for test repos `[NEED_INPUT]` |
| Build agents | No admin rights needed except browser dependencies; document any required elevation |

## 7. Security-oriented test cases (in scope for the suites)

Light, non-intrusive checks that fit a UI/API automation framework (a full pen test is out of scope):

- Input fields render `<script>` and HTML payloads inertly (no execution, escaped output) — `TC-XC-009`.
- URL tampering (changing `onboardingId` or partner parameters) never exposes another onboarding — `TC-XC-020`.
- Partner dashboard users see only their partner's plans — `TC-DSH-017`.
- OTP lock-out works (5 failures ⇒ 30-minute block) — `TC-SPN-007`.
- Debug/preview UI elements absent in non-QA configuration — verified manually in a controlled release check (cannot be automated here because PRO is forbidden).
- Sensitive values masked on the screen and in saved data — `TC-INT-004`.

## 8. Incident handling

| Event | Action |
|-------|--------|
| Secret committed | Rotate; purge history; note in the security channel/ticket |
| Test run hits a non-QA host | Stop; verify guard; document root cause; add test for the config path |
| Real PII found in artifacts | Delete artifacts; identify source; fix builder/reference data; inform data owner |
| Dependency vulnerability | Upgrade or mitigate within the SLA agreed with security |

## 9. Compliance-minded notes `[Guess — confirm with Compliance]`

- Automated test evidence may be requested for release audits → keep run records (build, SHA, flags, results) for the retention period decided in Q12.
- Accessibility (WCAG 2.1 AA) is typically expected for customer-facing financial forms → keep the weekly axe scan even if not a hard gate (Q9).
