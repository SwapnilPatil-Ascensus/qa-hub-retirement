# Observations — 901461 Dual Document Issue

QA only. Latest retest **2026-12-11** after promotion to QA (tasks 905858 / 905757). Paths: Group 2 BAML Group Startup (demo), Group 2.2 Group Startup (Dec 10), BAML Individual(k) regression (Dec 10), SIMPLE priorSimple (Dec 11 partial).

## Verdict — IN PRODUCTION (2026-12-11)

**Rolled to PRO 2026-12-11 ~3 PM.** PRO testing completed and marked done. BAML Dual Document matrix Pass with known OBS below (not blockers).

| Area | Status |
| --- | --- |
| Safe Harbor No blank / stuck 01/01/2027 | **Fixed** (Group 2 fresh + after Match) |
| Custom-date Save and continue | **Fixed** on Dec 11 demo plan 563325 (Match after-2027, NoSH/NE before-2027 custom) |
| Match 35-day floor + dualDocument No | **Pass** |
| NonElective dualDocument Yes + First day 1/1/2026 | **Pass** on fresh path |
| Enhanced Match 4/5/6 | **Pass** (same as Basic Match) |
| Group 2.2 Dual Document | **Walked Dec 10** — Match floor Pass (visible error); fresh NoSH/NE Pass for defaults; Match→NoSH same-session still OBS |
| BAML Individual(k) | **Pass** regression — group Dual Doc UI stayed off |
| Match before-2027 visible error on Group 2 | **OBS** (blocks without visible text) |
| Reused-plan dualDocument stale after NE→NoSH | **OBS** |
| SIMPLE priorSimple hard-stop / SH required | **OBS** — No still selectable; Effective Date not finished |

## Dec 11 demo plan 563325 (BAML Group)

| Check | Result |
| --- | --- |
| Basic Match 35-day + 1/1/2027 | PASS |
| Match before 2027 | OBS — blocked, no visible error |
| Match custom 01/08/2027 continue | PASS — advances |
| Enhanced 4/5/6 | PASS |
| Safe Harbor No after Match | PASS — Dec 18 default, not stuck, dualDocument No |
| NonElective 3–6 | PASS — Dec 18, dualDocument Yes |
| First day after Match | planEffectiveDateNew 2027-01-01 |
| First day after NoSH (clean) | planEffectiveDateNew 2026-01-01 |
| After NE then NoSH | dualDocument can stay Yes; First day can leave 2027-01-01 |

## Dec 11 SIMPLE plan 563327

priorSimple = *Yes, a SIMPLE IRA is being terminated to be replaced with this safe harbor* stored correctly. On Contribution Elections, Safe Harbor **No** remained selectable (Ian: should be required / cannot opt out). Session died before Effective Date. Off-calendar PYE window not walked.

## Dec 10 carry-forward (still true unless retested)

- Group 2.2 Match→Safe Harbor No same-session can keep January 1, 2027 floor (FAIL/OBS on 562248).
- Group 2.2 before-2027 Match error **is** visible.
- Fresh G2.2 NoSH needs business more-info persisted or dates look blank.
- Individual(k) does not show group Dual Document date UI.

## Plans (do not reuse)

| Plan | Business | Notes |
| --- | --- | --- |
| 563325 | QA SWP 1211 DualDoc… | Dec 11 BAML combinations |
| 563327 | QA SWP 1211 DualDoc Simple | SIMPLE priorSimple partial |
| 562240 / 562244 / 562245 | DualDoc Match2 / NE2 / NoSH2 | Dec 10 G2 retest |
| 562248 / 562249 / 562250 | DualDoc G22 Match / NoSH / NE | Dec 10 G2.2 |
| 562247 | DualDoc IK | Individual(k) regression |

PRO checkout fixtures and steps: `MANUAL-STEPS-PROD-READY.md` and the HTML report **ROLL TO PRO** tab.
