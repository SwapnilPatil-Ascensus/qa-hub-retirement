# Overnight knowledge-base build — session log

Started: 2026-12-04 evening (Swapnil left; agent continues in QA only).

## Mission

Build a picture-first onboarding knowledge base for IST and DOE (Group 1, Group 2, Group 2.2) so Swapnil can read/listen over the weekend.

Hard rules: **QA only**. Never open PRO. Never update TFS. Never store passwords, OTPs, portal tokens, or real SSNs in files. Skip and continue when blocked.

## Progress

| Time | Area | Status | Notes |
| --- | --- | --- | --- |
| start | Structure | Done | `knowledge/onboarding-kb/**` |
| ~18:00 | SharePoint harvest | Done | Local Team White / Ravens → sharepoint/*.md |
| ~18:02 | IST link seed | Done | 8 CC rows seeded |
| ~18:07 | IST CC23 walk | Done | Proposal `261204180227` → Review; **no Submit**; tracker Abandoned |
| ~18:09–18:19 | DOE G1 Ascensus BF | Done | Plan **550728** → **Final / Complete** (4 docs) |
| ~18:20–18:36 | DOE G2 BAML IK | Done | Plan **550729** full atlas through You're all set (screenshots 01–27) |
| evening | Downloads | Partial | Useful PDFs copied to `_downloads-inbox` (no mass delete) |
| evening | Hub UI | Improved | Onboarding KB nav + TTS voice picker (Natural/Neural) |
| evening | Skill | Done | `.cursor/skills/onboarding-kb/SKILL.md` |
| evening | ShareBuilder | Partial | SoloK walk + redirect quirk documented (`FIELDS-SHAREBUILDER.md`) |
| evening | G2.2 Sales Portal | Spine done | Plan **550730** advisor+client atlas + fields; DocuSign loader stalled ~98% — skipped |
| ~00:45–00:56 | DOE G1 Ascensus Daily FB | **Done** | Plan **550734** full advisor→sponsor→DocuSign→Welcome; 7 docs; screenshots 01–30 |
| ~01:00–01:15 | DOE G1 Ascensus Daily LC | **Done** | Plan **550735** Final · 5 docs; envelope `64fe…40404`; fund **AAARX**; ACH + Invoice me; screenshots 01–19 |
| ~01:16–22:03 | DOE G1 Victory IK | **Paused (PC shutdown)** | Plan **550736** advisor complete (`You're all set`); sponsor not started. See resume note below. |

## IST atlas (CC 23)

- Screenshots `01`–`10b` under `ist/screenshots/`
- Field notes under `ist/screens/*.md` + flows README
- Link bank: CC23 Abandoned (spent for first-open)

## DOE G1 atlas (Ascensus BF) — complete

| Field | Value |
| --- | --- |
| Plan | **550728** |
| Onboarding | `3502ba8b-2347-4ead-a77a-8bfe2930768e` |
| Submission | `6b13480d0422a96352e46889` |
| Business | QA KB Atlas Press · EIN `72-8891301` |
| DB | **Final / Complete** · 4 docs |
| Screenshots | `doe/group1/screenshots/01`–`15` |

## DOE G2 atlas (BAML IK) — complete spine

| Field | Value |
| --- | --- |
| Plan | **550729** (`BAMLDailyIKNoAdv`) |
| Onboarding | `3efff8bb-a141-421c-a5cc-3740c47adb05` |
| Submission | `6b134ae0edf0c0f7e50dec85` |
| Business | QA KB Merrill Press · EIN `72-8891302` · ADDR-18 |
| Path | Landing → disclosure → dual OTP → referral → business → plan → funding/banking → review → ack → DocuSign → You're all set |
| DB | Not final · **3 docs** (post-sign lag) |
| Screenshots | `doe/group2/screenshots/01`–`27` |
| Fields | `doe/group2/FIELDS-BAML-IK.md` |

## DOE G2.2 atlas (Sales Portal IK Daily Fee) — spine complete, DocuSign pending

| Field | Value |
| --- | --- |
| Plan | **550730** (`Dynamic:Ascensus`) |
| Onboarding | `229920da-7b0c-4f37-a572-e09f5a9ca817` |
| Submission | `6b134f7cedf0c0f7e50df519` |
| Business | QA KB Sales Portal Press · EIN `72-8891315` · ADDR-17 |
| Path | Portal → dual OTP → advisor/dealer/fund/fees/RIA → client spine → Almost done → doc loader |
| DB | Not final · 0 docs (DocuSign prep hung ~98% twice — skipped) |
| Screenshots | `doe/group2.2/screenshots/01`–`24` (34 files) |
| Fields | `doe/group2.2/FIELDS-IK-DAILY-FEE.md` + `WALKTHROUGH.md` |
| Do not reuse | Onboarding `229920da-…` / EIN `72-8891315` |

## Skip / blockers

- Mimecast TTP enroll done once (code not stored)
- Outlook / Google Drive MCP needsAuth — Outlook web used
- BAML Angular password account fields need `ngModel.$setViewValue`
- DocuSign document pages may show Retry briefly; Sign tabs still work
- G2.2 doc loader can sit at ~98% for minutes; do **not** navigate away mid-prep (wrong workflow hash → “Requested workflow is not part of the application”)
- Dealer ZIP+phone required or advisor Review stays InProgress

## Hub listen voice

Listen bar now has a **Voice** dropdown that prefers Microsoft Natural / Neural voices. Edge Read Aloud (`Ctrl+Shift+U`) remains the smoothest option.

## PAUSED 2026-12-04 ~10:03 PM — PC shutdown

Swapnil asked to stop so the machine can shut down. Browser unlocked / walk stopped.

## RESUMED 2026-12-07 evening — guided KB + Victory docs

| Time | Area | Status | Notes |
| --- | --- | --- | --- |
| evening | Learn path UI | Done | `LEARN.md` + sidebar **Learn path** + Home card · Next footers on steps 1–3 |
| evening | Victory fields | Done (advisor) | `FIELDS-VICTORY.md` + group1 README/INDEX/overview |
| evening | Other G1 partners | Done (cards) | `OTHER-PARTNERS.md` Ameriprise/Pershing/JPM/State Farm |
| evening | Victory sponsor | In progress | Mail 8:22 PM opened · landing + Before you start (no OTP) · business/EIN filled · prior plan No · sticky modal before taxes; shots 09–10 |

### Victory (`550736`) — current

| Field | Value |
| --- | --- |
| Plan | **550736** (`AmundiDailyIk`) |
| Onboarding | `e4016ef0-473a-4401-a0a9-a13d745838d9` |
| Submission | `6b1365a60c394d744321875e` |
| Business name on form | **QA KB Iris Cove Press** |
| Address | ADDR-21 · `980 Victory Way` · Harrisburg PA 17110 |
| EIN reserved | `72-8891320` |
| Fund | **AOBLX** |
| Advisor | Done → You're all set |
| Sponsor | **Not started** — open sponsor mail when Outlook available |
| Docs | `FIELDS-VICTORY.md` · screenshots 01–08 |

**Do not reuse** this onboarding if abandoned; start a new Victory plan instead.

### Guided reading entry

Hub: `#/view/kb/onboarding-kb/LEARN.md` or sidebar **Learn path (step-by-step)**.
