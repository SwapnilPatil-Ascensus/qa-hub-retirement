# IST QA entry links (2026-12-21)

Canonical workflow (create + deep link + registry): **`products/ist/Docs/QA-DEEP-LINK-WORKFLOW.md`** and **`products/ist/Docs/qa-investment-registry.json`**.

Story **907423**. QA only. **No portal tokens in this file.**

## Why the deep fund-lineup link still works

During a QA outage on the normal partner path, **`retsupport-qax.unqork.io` deep links that jump straight to Build a fund lineup** still load. They skip `secure-qa.ascensus.com` and the Unqork **onboarding-portal-sso** hop that a fresh **portal** link uses.

| Entry style | Typical URL shape | What we saw (2026-12-21) |
| --- | --- | --- |
| **Fund lineup deep arc** (recommended for lineup QA when landing is flaky) | `retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/istfundlineupopenarc/submission/6b1b1c5104a2a1493d35942c?investmentId={guid}&userRole=Advisor` | **Works** — opens **Build a fund lineup** directly. Tested on `77e8ec9b-65bb-41a3-b67c-c8fcb124060a` and `c193c07d-dfa5-43e0-b71f-00c3cd42672a`. |
| **Loadingpage** (normal IST start) | Same host, `#/workflow/ist/loadingpage?investmentId={guid}&userRole=Advisor` | **Works** — **Let's get started**, then normal workflow. |
| **Portal link** from `GET investments/{id}` → `data.portalLink` | `secure-qa.ascensus.com/onboarding/portal/investments?token=…` | Redirects to Unqork **OIDC** (`/auth/oidc/onboarding-portal-sso?destination=…loadingpage…`). In automation the page stayed blank until interactive SSO; use when **secure-qa** and your browser session are healthy. |
| **Saved portal bookmarks** (Dec 2025 list) | Same portal host + old token | **GET API still returns `portalLink`** for investments `8cfbcbd4-…`, `ccf874e7-…`, `dc78b095-…`, `9f331ad0-…`, `312f9860-…`, `0a842aa4-…`, `77e8ec9b-…`. Failure is usually **SSO / token session**, not missing investment data. |
| **Wrong Unqork path** | `retsupport-qax.unqork.io/display/loadingpage` | **404** — module not in the app (do not use). |

## Investments used for 907423

| Role | CC | Proposal | Investment | Business name |
| --- | --- | --- | --- | --- |
| Primary search walk | 23 | (existing) | `77e8ec9b-65bb-41a3-b67c-c8fcb124060a` | Swapnil Review Models Test 654503 |
| Confirm on fresh C23 | 23 | `261221150514` | `c193c07d-dfa5-43e0-b71f-00c3cd42672a` | QA 893804 C23 261221150514 |

Open without a token: use **loadingpage** or **istfundlineupopenarc** with `investmentId` and `userRole=Advisor` on `retsupport-qax.unqork.io`.