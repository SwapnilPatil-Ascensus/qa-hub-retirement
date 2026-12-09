# IST — Road to PRO / release test data

**Click any value in backticks to copy.** IST release checkouts usually create **fresh investments** (QA Studio / Partner Dashboard). Do not reuse a spent portal link. **Stop before Submit** on Review unless the release lead says finish.

> **Release code example `1207`.** Replace with the release day’s `MMDD` everywhere.

```mermaid
flowchart LR
  R[Pick MMDD + story id] --> CC[Pick command center row]
  CC --> Create[Create investment / QA link]
  Create --> Walk[Walk screens]
  Walk --> Review[Review · Download a copy]
  Review --> Stop[Stop before Submit unless told]
```

## Shared person

| Field | Value |
| --- | --- |
| First name | `Swapnil` |
| Last name | `Patil` |
| Full name | `Swapnil Patil` |
| Email | `swapnil.patil@ascensus.com` |
| Phone (form) | `(714) 307-4266` |
| Phone (digits) | `7143074266` |

## Naming template

| Data | Pattern | Example |
| --- | --- | --- |
| Business / plan label | `QA SWP <MMDD> IST C<cc> <case>` | `QA SWP 1207 IST C23 Startup` |
| Dashboard search habit | `QA <storyId> C<cc> <proposalId>` | `QA 901542 C288 261207084105` |
| Proposal id | New every run (`yyMMddHHmmss` in QA) | Never reuse |
| Sales proposal on create | Unique · Studio generates | Do not reuse `31100` strays |

## Default funds (lineup needs ≥ 3)

| Role | Ticker |
| --- | --- |
| Fund 1 | `VFIAX` |
| Fund 2 | `VTSAX` |
| Fund 3 | `VBTLX` |
| Optional 4 | `VBILX` |

Type ticker → **Enter** or click the suggestion row (typing alone often does not commit).

## Baseline command-center smoke (Ascensus fee-based)

| Field | Value |
| --- | --- |
| Command center (common smoke) | `23` |
| Plan type in create payload | `401(k)` |
| Managed account | `None` |
| Installation Startup | Startup path |
| Installation Transfer / Takeover | Needs `planType` set · watch Non-Liquid Assets |
| Estimated assets (Takeover bands) | Number from the story / CC row — do not invent |

Row 23 flags (QA verified): fund list Custom · models Custom · plan default Custom · forfeiture Custom · AFCA Custom · satellite No · mapping Yes. Eligible funds large. Confirm PRO/QA sheet for the release before claiming a defect.

## Release pack — copy per case

### Case A — Happy path Startup (CC 23)

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 IST C23 Startup` |
| Command center | `23` |
| Installation | `Startup` |
| Funds | `VFIAX` · `VTSAX` · `VBTLX` |
| Models | Per flag / story |
| Favorite | Prefer existing test favorite only if story needs it · do not replace shared favorites casually |
| Submit | **Do not click** unless release lead says so |

### Case B — Transfer / Takeover

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 IST C23 Transfer` |
| Command center | `23` (or story CC) |
| Installation | `Transfer` |
| Plan type | `401(k)` |
| Estimated assets | Per story band |
| After Non-Liquid Assets | Plan Asset Conversion · Liquidate and re-enroll is the fast path to Review when allowed |

### Case C — Models / ML / hide-Edit stories

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 IST C160 Models` |
| Command center | Use story CC (e.g. `160` for ML -FAS) |
| Assets bands | Follow story matrix (500k / 1M / 2M) |
| Expect | Edit on Models may hide when `skipModelsCustomML` = yes |

### Case D — Hybrid QDIA / Review header stories

| Field | Value |
| --- | --- |
| Business name | `QA SWP 1207 IST C189 Hybrid` |
| Command center | Story CC (e.g. `189`) |
| Check | Review column headers · Target date defaults · Fund Lineup labels |

## What to record (never store tokens)

| Record | Example |
| --- | --- |
| Investment id | GUID from Studio / GET |
| Proposal id | 12-digit |
| Command center | Number |
| First open vs second open | Note which |
| Download a copy PDF | In story `evidence/` |

Portal URL with `token=` → **never** paste into committed files or screenshots of the address bar.

## Paste to the team (whole block)

```
IST Road-to-PRO / release test data — MMDD = 1207 (Swapnil Patil)

Shared: Swapnil Patil | swapnil.patil@ascensus.com | (714) 307-4266

Naming: QA SWP 1207 IST C<cc> <Startup|Transfer|case>
Dashboard: QA <storyId> C<cc> <proposalId>

Default funds: VFIAX, VTSAX, VBTLX (min 3)
Smoke CC: 23 · planType 401(k) · managed account None

Cases:
- A Startup C23 | QA SWP 1207 IST C23 Startup | stop before Submit
- B Transfer C23 | QA SWP 1207 IST C23 Transfer | planType 401(k)
- C Models (story CC) | QA SWP 1207 IST C160 Models | follow asset bands
- D Hybrid/headers (story CC) | QA SWP 1207 IST C189 Hybrid

Rules: fresh proposal every run · one IST tab only · trust commandCenterCode flags · no portal tokens in chat files.
```

## Related

- [`STATE-OF-WORK.md`](STATE-OF-WORK.md) — what is already verified
- [`COMMAND-CENTER-GUIDE.md`](COMMAND-CENTER-GUIDE.md)
- [`PARTNER-DASHBOARD.md`](PARTNER-DASHBOARD.md)
- Screen atlas: `knowledge/onboarding-kb/ist/`
- Studio: http://localhost:5088
