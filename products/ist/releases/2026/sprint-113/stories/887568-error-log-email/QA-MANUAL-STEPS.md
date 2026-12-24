# QA manual steps — 887568 UDLC error log alerts

**Environment:** QA (`retsupport-qax`). **No PRO** automation. Stop for Unqork / SSO sign-in.

## Prerequisites

- [ ] Unqork QA access (`retsupport-qax.unqork.io`).
- [ ] Permission to open **UDLC toolkit** → **Alerts Dashboard** (same area Himanshu used for **897109** dev testing).
- [ ] Ability to read mail for **DigitalOnboarding@ascensus.com** **or** a forwarded copy (Triggered / Recovered subjects).  
  **Hub research:** no QA password documented locally — see **`MAILBOX-ACCESS-RESEARCH.md`** (Outlook “open another mailbox”, DL/delegate, Freshservice, or ask Himanshu). Dev **897109** samples went to **himanshu.mishra@ascensus.com** from **unqork-alerts@unqork.io**.
- [ ] [Onboarding API Swagger (QA)](https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html) — for controlled **404** / **400** calls.
- [ ] Optional: ask Himanshu for the **safe trigger recipe** he used on dev (module flag / test onboarding id) before inducing **5xx** in shared QA.

## Walk A — Dashboard inventory (no failure injection)

**Goal:** Prove all **six** in-scope QA alert names exist with correct client prefix and recipient.

| Step | Action | Expected | Evidence file |
| --- | --- | --- | --- |
| A1 | Sign in to Unqork QA | `retsupport-qax` tenant | `evidence/walk-a/01-unqork-home.png` |
| A2 | Open UDLC **Alerts Dashboard** (toolkit navigation Himanshu documented in **897106**) | List of Error Log alerts | `02-alerts-dashboard.png` |
| A3 | Filter / search `Onboarding API - Group 1` | **GetOnboarding** and **SaveOnboarding** rows for G1 | `03-g1-alerts.png` |
| A4 | Repeat for **Group 2** and **Group 2.2** | Four more rows (2 per group) | `04-g2-alerts.png`, `05-g22-alerts.png` |
| A5 | Open one alert detail | Recipient **DigitalOnboarding@ascensus.com**; URL Path matches matrix | `06-alert-detail.png` |
| A6 | Record **Status** = OK and **Last Triggered** (baseline) | No false Alert without test | Note in `run-log.md` |

Mark matrix rows 1–6 in `CONFIGURATION-MATRIX.md` when names + paths match.

## Walk B — Trigger 4xx and observe dashboard

**Goal:** One **GetOnboarding** and one **SaveOnboarding** failure (prefer **G1** first — smallest blast radius).

### B1 — GetOnboarding 404 (recommended)

| Step | Action | Expected |
| --- | --- | --- |
| B1.1 | In Swagger (QA), call **GET** onboardings with a **random GUID** (not a real onboarding) | **404** response |
| B1.2 | If Swagger is not wired to Unqork G1 module, use Himanshu’s recipe (invalid id in app / API tester module) | Same 4xx visible in Unqork API log |
| B1.3 | Refresh Alerts Dashboard for `Group 1 - GetOnboarding` | Status → **Alert**; **Last Triggered** updates within threshold window |
| B1.4 | Screenshot dashboard row | `evidence/walk-b/01-g1-get-triggered.png` |

### B2 — SaveOnboarding 4xx or 5xx

| Step | Action | Expected |
| --- | --- | --- |
| B2.1 | Use invalid body / missing required field on **Save** for a test onboarding **or** dev-provided test hook | **4xx** or **5xx** |
| B2.2 | Dashboard: `Group 1 - SaveOnboarding` (or group you used) | **Alert** + timestamp |
| B2.3 | Screenshot | `evidence/walk-b/02-g1-save-triggered.png` |

**Caution:** Do not run destructive saves on someone else’s in-flight onboarding. Prefer net-new test onboarding or Himanshu’s disposable id.

### B3 — Recovery (optional)

After error condition clears (retry with valid id / valid payload):

| Step | Expected | Evidence |
| --- | --- | --- |
| Successful Get or Save | Alert may return **OK** / Recovered semantics | `03-recovered-dashboard.png` |

## Walk C — Email verification

**Goal:** Mail matches **Triggered** / **Recovered** pattern (see dev `.msg` in `evidence/dev-testing-reference/` — **DocuSign** subject lines are **examples only**; yours should say **Onboarding API** / group name).

| Step | Action | Expected | Evidence |
| --- | --- | --- | --- |
| C1 | After Walk B trigger, open mailbox for **DigitalOnboarding@ascensus.com** (or forward) | New mail within few minutes | `evidence/walk-c/01-triggered-mail.png` |
| C2 | Compare sections: environment, alert name, priority, link to dashboard/log | Parity with dev **Triggered** `.msg` structure | Note in `DEV-TESTING-NOTES.md` |
| C3 | After recovery, check for **Recovered** mail | Second mail if configured | `02-recovered-mail.png` |

If mail is blocked: document IT allowlisting per AC — do **not** fail silently.

## Walk D — Spot-check other groups (timeboxed)

Repeat **one** trigger per remaining group (**G2**, **G2.2**) if AC requires full matrix proof — or agree with Paul/Himanshu to sample **G1 + G2** only and mark others **Pass by parity** in TFS comment.

## Done criteria (899962)

- [ ] Configuration matrix complete for QA (`CONFIGURATION-MATRIX.md`).
- [ ] At least **one** 4xx/5xx trigger showed **Alert** + **Last Triggered**.
- [ ] At least **one** **Triggered** email to Digital Onboarding (or documented allowlist gap).
- [ ] `run-log.md` filled; report rebuilt; `899962-tfs-comment.html` drafted (you paste).

## When blocked

| Blocker | Next step |
| --- | --- |
| Cannot find Alerts Dashboard | Ask Himanshu for exact UDLC deep link used in **897109** |
| Cannot trigger 4xx without prod risk | Pair with Himanshu on QA test module from **897110** |
| No mailbox access | Request delegate / forward rule for QA test window |