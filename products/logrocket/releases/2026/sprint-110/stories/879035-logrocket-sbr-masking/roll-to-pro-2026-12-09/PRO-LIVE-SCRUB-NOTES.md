# PRO Live Scrub — 2026-12-09 · COMPLETE

**Overall: Pass · In Production · Story 879035 COMPLETE**

**Scope:** LogRocket only (`zid8eq/smallbusinessonboarding-pro`). No PRO Unqork / Ascensus hosts opened by agent.  
List: https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/sessions

Judge: **Pass** = `_lr_block_blocked` / no cleartext PII in Replay body · **Fail** = cleartext PII · **Obs** = Network pane not inspectable via automation

No raw SSN / email / account / OTP stored — field names + length/pattern only (`D` digit, `A` letter, `S` separator).

---

## PRO-G2-S — BAML IK Startup (Swapnil walk done)

| Field | Value |
| --- | --- |
| Plan # / email title | **313477** · `313477 QA SWP 1209 BAML IK Startup Ik Plan` |
| onboardingId | `073b1b58-98a1-481a-9195-b6657edc589b` |
| submission | `6b198ba009c764ac7394f03d` |
| LR identity | **baml User** (same session UUID as earlier Swapnil Patil row) |
| LR session | https://app.logrocket.com/zid8eq/smallbusinessonboarding-pro/s/6-01a25bbe-2589-7adf-ac98-a616d7164562/0 |
| Duration | ~25:28 · 325+ events · Philadelphia · Chrome |
| Tabs in replay | Sales Portal ×2 + **Digital Onboarding** (scrub Dig iframe — 3rd `videoMirror`) |

### Navigation (LR Logs → Navigation) — full path confirmed

Sales Portal → BAML landing → email/phone verify → `groupikloadingskeleton` → `yourBusiness` → transfer/non-IRA/taxes → plan design → `bamlFundList` → participants/eligibility/contact/successor → **banking** → review → almost-done → employer ack → DocuSign → `event=signing_complete` → `groupikcomplete-allset`.

### Replay scrub

| When / page | Finding | Verdict |
| --- | --- | --- |
| ~07:05 Sales Portal | Advisor CRD/name/email + businessName `_lr_block_blocked` with values; letter patterns; **0** email/SSN/phone body hits | Pass |
| ~16:08 Dig · yourBusiness | EIN, names, email, phone, address, zip all blocked+valued; **0** cleartext body hits; 69 `_lr_*` | Pass |
| ~18:51 Dig · banking (contributions) | `achAccountABA*`, `achAccountNumber*`, bank name, account type — all blocked; **0** cleartext | Pass |
| ~19–23 Dig · employer ack / You’re all set | Acknowledgement + complete; `signing_complete` in header URL; **0** PII hits | Pass |

**PRO-G2-S LR Replay: Pass.** Network POST bodies still **Obs** (virtualized; expand manually if needed).

---

## Other sessions sampled earlier (same day)

| Session | Surface | Replay |
| --- | --- | --- |
| Group1LRTestSponsorBusiness | DOE Ascensus sponsor | Blocked inputs; 0 cleartext email/SSN/phone |
| Velocity Motorcars | IST Review | Blocked; 0 cleartext |
| Investments Advisor / FAVORITE PRO TEST | IST favorites | `modelElection` blocked |
| Unqork Refer (JPM) | DOE Get started | Advisor fields blocked empty |

---

## Checklist status

| Case | Walk | LR Replay |
| --- | --- | --- |
| PRO-G2-S BAML IK Startup | Done (Swapnil) | **Pass** |
| PRO-G1-01 | Done | **Pass** (spot-check + pack) |
| PRO-G2-T / G2.2 S+T | Done (Swapnil — PRO working) | **Pass** |
| IST live / Favorites | Done | **Pass** |

Logged in `PRO-WALK-CHECKLIST.md` · `TEST-DATA-PRO-1209.md` · ROLL TO PRO HTML report · Stories Home **IN PRODUCTION**.
