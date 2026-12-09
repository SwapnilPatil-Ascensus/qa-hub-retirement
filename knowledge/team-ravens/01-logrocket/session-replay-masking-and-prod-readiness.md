# LogRocket Session Replay — masking, environments, and QA workflow

This document captures how **Team Ravens** uses **LogRocket** on the **Small Business Onboarding** Unqork application, aligned with the **2026-11-05** discussion (Emanuel, Aashay, Swapnil). It is written for **QA and future automation** planning; it does not change any product behavior.

## Quick links

| What | Link |
|------|------|
| LogRocket app | [https://app.logrocket.com/](https://app.logrocket.com/) |
| **smallbusinessonboarding-qa** — sessions (example) | [https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions](https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/sessions) |
| LogRocket — sanitize DOM (fields, private data) | [https://docs.logrocket.com/reference/dom](https://docs.logrocket.com/reference/dom) |
| LogRocket — sanitize network | [https://docs.logrocket.com/reference/network](https://docs.logrocket.com/reference/network) |
| Meeting recording & transcript (Teams recap) | [Ema + Aashay about Testing LogRocket (2026-11-05)](https://teams.microsoft.com/l/meetingrecap?driveId=b%21zFIgiSK86UyXYOvr-VBeXn9OlEbFLA5KrBpdOn2kYzPSxcBdQhSkRJrptucHS1Dd&driveItemId=01DUICRDRARMVLRPET3FALRZUP3NXKS5GR&sitePath=https%3A%2F%2Fascensus0-my.sharepoint.com%2F%3Av%3A%2Fg%2Fpersonal%2Femanuel_pedraza_ascensus_com%2FIQAgiyq4vJPZQLjmj9tuqXTRARwenDEDnThCJlcn9XNdChA&fileUrl=https%3A%2F%2Fascensus0-my.sharepoint.com%2Fpersonal%2Femanuel_pedraza_ascensus_com%2FDocuments%2FRecordings%2FEma+%2B+Aashay+about+Testing+LogRocket-20261105_141113-Meeting+Recording.mp4%3Fweb%3D1&iCalUid=040000008200E00074C5B7101A82E0080000000091178922326DDD01000000000000000010000000A8450C1195A77A498DB7CFF37F2C31F0&threadId=19%3Ameeting_NmI2MmJmNjAtYTJhZS00ODZiLWEyYTgtZGE5ZDY0ZjQyMWMy%40thread.v2&organizerId=a4cddb8c-1088-4ffe-8fa8-0035a671d6a3&tenantId=1d3bed01-6d09-498e-ab05-f1e2fdb1b138&callId=a7b0d69a-f366-4d2c-9be2-3660e783a850&threadType=Meeting&meetingType=Scheduled&subType=RecapSharingLink_RecapCore&recapType=RecordingAndTranscript) |

**Access:** LogRocket typically requires org login (e.g. SSO) and may require VPN, consistent with other internal tools.

---

## What LogRocket is doing here

- **LogRocket** records **end-user sessions** in the browser for applications built on **Unqork**.
- **Enabled environments (today):** Unqork **DEV** and **QA** — user sessions in those apps are reported to LogRocket and stored as **session replays**.
- **Retention:** Recordings are kept for a **limited window** (discussed as on the order of **~30 days**; confirm the exact tenant setting in LogRocket).
- **Business value:** When users (or testers) hit defects or confusing behavior, the team opens a **recording** to **see what happened** and **reproduce** the issue without guessing from screenshots alone.

---

## How integration works (conceptually)

- Implementation is **not** copied into every screen individually. **Common / shared flow code** wires LogRocket once so behavior is **consistent across flows** — there is no strong reason for masking to work on one screen and fail on another unless a screen uses **different controls** or **bypasses** sanitization.
- **Sanitization / masking** is configured so that **sensitive field values** do not appear as plain text in the replay. The intended behavior described in session: values are **masked** (e.g. replaced with **placeholder-style text** such as **“Lauren Ibsen”**-style dummy data) often when the field **loses focus** — so viewers of the recording should **not** see real participant PII.
- **Production goal:** The team wants LogRocket **available in production** as well (not only dev/QA), so **real user** sessions can be replayed when issues are hard to reproduce in lower environments. **Main constraint:** **data sensitivity** — production replays must be safe, which **depends on correct and complete masking** (and network sanitization where applicable).

---

## What QA should verify (manual baseline)

Until automation is defined, the **manual bar** for QA:

1. Open LogRocket for the relevant **project/environment** (e.g. **smallbusinessonboarding-qa** sessions list).
2. Pick **recent session(s)** — ideally **varied flows** and **different times**, not always the same path (per discussion: spot-check randomly).
3. For each session replay, confirm **every sensitive field** shows **masked / placeholder** values in the recording **after typical user actions** (e.g. after moving focus away from inputs), not cleartext PII.
4. If **any** field shows **real or unmasked** data in the replay, **report** it as a defect or follow the team’s standard channel (ticket / bug / engineering), with enough context to fix sanitization (screen, field type, steps) **without** pasting real PII into public tickets.

**Privacy rule:** Do not copy **participant data**, tokens, or full session IDs into unsecured notes. Use internal-safe identifiers and descriptions.

---

## Production readiness checklist (draft)

Use this when PROD enablement is on the roadmap:

| Topic | Question |
|------|-----------|
| Masking coverage | Are **all** PII-bearing inputs and custom components covered by DOM sanitization? |
| Network | Are sensitive **request/response** bodies and headers redacted per [network sanitization](https://docs.logrocket.com/reference/network)? |
| Consent / policy | Does **Ascensus** policy require **notice or consent** for session recording in PROD? Who approves? |
| Retention | What is the **exact** retention for PROD vs QA (confirm in LogRocket settings)? |
| Access | Who may view PROD sessions (role model, audit)? |

---

## Meeting notes summary (2026-11-05)

**Participants (from transcript):** Aashay Bhargava, Emanuel Pedraza, Swapnil Patil.

**Technical / process points:**

- LogRocket is wired for **Unqork** apps; **QA and DEV** currently send sessions to LogRocket; recordings are retained for a **limited period** (~30 days discussed).
- **Common codebase** drives integration across flows; **random spot checks** across sessions/flows are reasonable to build confidence.
- **Swapnil** to **learn the product and LogRocket** first, then explore **automation** (e.g. broader checks across many sessions vs. only manual sampling).
- **Exploratory testing on QA links** was encouraged — **low risk** of damaging the environment; use that to see **what each screen captures** and **which options** LogRocket exposes.
- **Recording / consent:** There was a brief exchange about **recording consent** and a reminder to **stop recording** when discussing sensitive topics — keep that in mind for future calls.

**Out of scope for that call:** No expectation of immediate deliverables from Swapnil on LogRocket beyond orientation and learning.

---

## Future work — automation (placeholder)

**Possible directions** (to be refined with engineering and tool access):

- Programmatic or semi-automated checks against **LogRocket APIs** or **exports** (if licensed and allowed) to flag sessions where **sanitization rules** may have failed.
- **Scheduled smoke:** scripted flows in QA that exercise known fields, then a **human or API-assisted** pass on the latest replay to assert masking.
- Coordinate with **Unqork** and **LogRocket** `dom` / `network` config owners so **new fields** get sanitization **before** PROD.

Record concrete designs in this folder or under [`../02-doe-product/`](../02-doe-product/README.md) once the approach is chosen.

---

## Related docs in this repo

- [LogRocket — Team Ravens (index)](README.md)
- [Access request draft](access-request-justification.md)
- DOE product context: [`../02-doe-product/README.md`](../02-doe-product/README.md)

---

## Document history

| Date | Change |
|------|--------|
| 2026-11-06 | Initial doc from meeting recap and team alignment (masking, envs, QA workflow, PROD intent). |
