# Findings - IST module promotion review

**Task:** [893180](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/893180)  
**Parent:** [890140](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890140)  
**First review:** 2026-11-17  
**Revalidated:** 2026-11-22  
**Scope:** Read-only TFS investigation. No work items, comments, or deployment records were changed. No production application was opened. The Module Comparison workbook was not readable from this session (link only; no file in the story folder).

## Executive summary (2026-11-22)

Unqork module work creates a new module version when saved. The 11/11 IST roll to PRO ([885173](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/885173), Trakit 29342) found a Fund Lineup Open Arc fix that was in QA but missed in PRO. Story 890140 asks the team to find any similar QA-only modules before the next promotion.

Emma's scan on [890142](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890142) listed seven candidates. **Revalidation confirms those seven are still reasonable cross-check candidates**, not seven confirmed deployment gaps. TFS still shows DEV2/QA evidence and no PRO comment on those seven (except the intentional exclusion 882324, which does have PROD).

What changed since 17 Nov:

| Item | 17 Nov | 22 Nov |
| --- | --- | --- |
| [890141](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890141) Verify QA vs Pro module list | In Progress | **Done** (2026-11-20, Aashay). No conclusion comment. |
| [895586](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/895586) Compare modified dates Dev/QA/Prod | did not exist | **To Do**, unassigned — open follow-up |
| [889482](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/889482) Edit Button PRO issue | Committed | **Done** |
| Parent / tasks sprint | Sprint 110 | Sprint 111 |
| Workbook | blocked on sign-in | Still not in this folder; still required for version proof |

**Conclusion for 893180:** Emma's list is good enough to hand back. Do not classify all seven as confirmed misses. Differences and extra candidates for Emma are in [comments-for-emma.md](comments-for-emma.md). Module/version truth sits with Aashay's workbook and task 895586.

## Task context

- [893180](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/893180) — Swapnil, In Progress, Sprint 111. No description, no discussion comments yet.
- [890140](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890140) — Aashay, Committed. Goal: identify IST modules updated in QA and not yet in PRO, after the 11/11 miss.
- Children of 890140: 890141 (Done), 890142 (Done), 893180 (In Progress), 895586 (To Do).
- [890142](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890142) — Emma. Discussion holds the seven-item candidate list and the exclusions.
- [885173](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/885173) — Done. Comment: fix available in QA, missed in PRO; module `68f1df1553e6a685d9443efc` analyzed before promoting. Rollout table also lists File Upload module `6a61e8afb7483b6fda76d112`.

## Candidate evidence matrix (rechecked 2026-11-22)

“No PRO evidence” means no explicit PRO promotion was found on the item / checked parent in this pass. It does **not** prove the change never shipped.

| Candidate | TFS | DEV / QA | PRO in reviewed trail | Assessment |
| --- | --- | --- | --- | --- |
| [843857](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/843857) Open Arc — proceed without model default | Bug; IST Sprint 104; Done; tags Promoted DEV2 & QA, QA, Retested | QA retest comments present | None on item / parent 843671 | Keep. Crosswalk. |
| [836837](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/836837) Similar tickers mapping | Bug; Sprint 103; Done; DEV2, QA, Retested | QA / DEV2 retest comments | None on item / parent 828073 | Keep. Crosswalk. |
| [823562](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/823562) Model data not fetched after add | Bug; Sprint 102; Done; DEV2, Retested (no QA tag) | Comment: fix deployed to QA; later QA pass | None on item / parent 827970 | Keep. Check July/Sep deploy PBIs. |
| [811562](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/811562) Proceed without "New plan" | Bug; Sprint 99; Done; DEV2, QA, Retested | DEV2 + QA comments | None on item / parent 808170 | Keep. Crosswalk. |
| [805265](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/805265) Progress bar inconsistent | Bug; Sprint 99; Done; DEV2, QA, Retested | DEV2 promote + QA retest | None on item / parent 812788 | Keep. Crosswalk. |
| [863519](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/863519) PDF branding header | Task; Sprint 109; Done; Promoted Dev2, Promoted to QA, tested | Explicit DEV2 look-good; QA tag present; weak QA comment trail | None on item / parent 863090 | Keep, lower risk / visual. |
| [876945](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/876945) CSS / Open Arc File Upload | Task; Sprint 109; Done; no tags | Parent 876397: promoted DEV2 & QA; child 879441 Done with QA proof attachment; task corrects module link | No explicit PRO on task/parent. Closest to 885173 miss | Keep. Strongest link to the known miss. Reconcile module ids. |

## Related release and module evidence

### 11/11 rollout modules (from 885173 description)

| Module | Id |
| --- | --- |
| IST Plan Default: Fixed / Hybrid QDIA | `6915cc7bdfc6b560d00d8d5f` |
| IST Review | `69c242a8728da9dea938f80c` |
| IST Already Submitted Screen | `69ca6f1325f7fcf6ad062e06` |
| IST Fund Lineup Open Arc File Upload | `6a61e8afb7483b6fda76d112` |

Miss called out in the 885173 comment: `68f1df1553e6a685d9443efc` (different id from the table's File Upload row).

Release page: [Team Ravens IST Changes Trakit 29342](https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/[11-09-2026]---IST-Changes--Trakit-[29342].aspx)

Stories named on that roll: 873255, 882644, 889111, 881755.

### Broad IST production deployment records

- [825592](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/825592) — IST Production Deployment Fixed and PickOne (July). Not linked from Emma's comment (he linked 525592 by mistake).
- [852741](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/852741) — IST Production Deployment MVP2 (September). Correctly treated as a deployment record.

## Corrections and exclusions

- **525592 → 825592** in Emma's comment (see comments-for-emma.md).
- **882324** correctly excluded: "Changes promoted on PROD."
- **889482** separate PRO Edit Button story; now Done; not part of the seven.
- Target Date / Favorites exclusions: stated by Emma; not re-audited item-by-item in this pass.

## Limitations

1. Workbook "Module Comparision by Environment.xlsx" is still not stored here. Aashay closed 890141 without writing the outcome on the task.
2. Without Designer or the workbook, QA vs PRO **module version** cannot be proven from TFS comments alone.
3. Missing PRO comment ≠ missing from PRO. Release PBIs may have shipped the change without linking every bug.
4. Prod was not opened.

## Next checks (owned outside 893180 unless Swapnil is asked)

1. Aashay / whoever owns 895586: date and version compare Dev vs QA vs Prod for IST modules.
2. Reconcile `68f1…` vs `6a61…`.
3. Mark each of the seven (and any kept extras) as promoted / excluded / pending / confirmed gap.
4. Swapnil pastes the ADO draft when he is ready to close 893180.

## Sources

Same as the 17 Nov pass, plus live TFS re-read on 2026-11-22 for 890140, 890141, 890142, 893180, 895586, 885173, the seven candidates, 876397, 879441, 882324, 889482, and the extra candidates listed in comments-for-emma.md.
