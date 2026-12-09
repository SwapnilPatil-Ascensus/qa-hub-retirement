# Handoff for Emanuel Pedraza — QA recheck of your 890142 scan

**From:** Swapnil Patil (QA validation of [893180](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/893180))  
**Your task:** [890142 — Scan TFS for any non pro release story assigned to SLK](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890142)  
**Parent:** [890140 — Identify IST modules yet to be promoted to Pro](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890140)  
**Date:** 2026-11-23  
**TFS:** nothing was changed by QA. Please update your comment / links if you agree.

This note is only the **deltas** vs your scan. Your method and your seven candidates are still good. Screenshots are under `evidence\`.

---

## 0. What you asked the team (Teams)

You posted in **Swapnil intro to Ravens and Onboarding Platform** that you finished the scan, Aashay asked for QA to verify modules, and you needed someone to check whether the list is accurate (DEV/QA evidence, no PRO evidence).

Task you linked: http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/890142

Screenshots of that thread:

![Emma Teams request](evidence/teams-emma-2026-11/01-emma-teams-request-and-task-890142.png)

![Emma seven candidates](evidence/teams-emma-2026-11/02-emma-teams-seven-candidates-and-exclusions.png)

![Aashay workbook + Russ on 882324](evidence/teams-emma-2026-11/03-teams-reply-aashay-workbook-russ-882324-889482.png)

**Team context already settled:**

- Russ confirmed **882324** can be excluded (known PRO issue). Related: [889482](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/889482) (now Done).
- Aashay was building **Module Comparision by Environment.xlsx**. Task [890141](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890141) is now **Done** (2026-11-20). Open follow-up: [895586](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/895586) — Compare modified dates Dev vs QA vs Prod.

---

## 1. What we agree with (no change needed to your logic)

| Your point | QA recheck |
| --- | --- |
| Done + QA evidence + no PRO comment = **candidate**, not a confirmed gap | Agree |
| Seven candidates for workbook crosswalk | Agree — still keep all seven |
| Exclude Target Date / Favorites | Agree (not re-audited item-by-item) |
| Exclude [882324](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/882324) | Agree — comment says “Changes promoted on PROD.” Russ also confirmed |
| Treat [852741](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/852741) as a deployment record | Agree |

Your seven (links for one-click):

1. [843857](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/843857)  
2. [836837](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/836837)  
3. [823562](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/823562)  
4. [811562](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/811562)  
5. [805265](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/805265)  
6. [863519](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/863519)  
7. [876945](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/876945)

---

## 2. Ask #1 — Fix the wrong related work item (525592 → 825592)

### What happened

In **Teams** your exclusion text correctly named **825592** as an IST production deployment record.

On **TFS task 890142**, the Related link that was created is **525592**, not 825592. Related Work on 525592 shows it linked back to 890142.

### Proof

**525592 is not IST.** Title: “Post Review Changes”. Area: `Portfolio\Satellite Teams\Team Blue - Spartans`. Updated Dec 2023. Parent is a CAP email item.

Link: http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/525592

![525592 not IST](evidence/tfs-proof-2026-11-23/04-tfs-525592-post-review-changes-not-ist.png)

**825592 is the IST production deployment PBI.** Title: “IST - Production Deployment - Fixed and PickOne”. Area: `Portfolio\IST`. Sprint 101. Done. Acceptance shows IST Promotion to Production.

Link: http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/825592

![825592 IST PRO deploy](evidence/tfs-proof-2026-11-23/05-tfs-825592-ist-production-deployment.png)

### What we need from you

1. On [890142](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890142), remove Related **525592** and add Related **825592** (or leave a short comment correcting the id).  
2. If your Discussion text still says 525592 anywhere, change it to 825592.

---

## 3. Ask #2 — Soften / correct the 876945 wording (QA evidence is on the parent story)

### What your comment says

For [876945](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/876945) (CSS Changes / Open Arc File Upload): “No clear QA or PRO deployment evidence was found in the task.”

### Why that understates QA

876945 is a **child task**. The QA promote + test trail is on the **parent PBI** and the QA documentation child:

| Item | Role | Link | What it shows |
| --- | --- | --- | --- |
| [876945](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/876945) | Dev CSS task | task | Matheus fixed it; corrected module name to **IST Fund Lineup Open Arc File Upload - DEV** |
| [876397](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/876397) | Parent PBI | story | Tags **QA** + **tested**. Discussion: “Changes promoted on QA and Dev2, Kindly validate.” Module named in comments |
| [879441](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/879441) | QA doc child | task | Done — “Test execution and results documentation” (attachment on the item) |

### Proof (parent 876397)

![876397 QA tested tags](evidence/tfs-proof-2026-11-23/06-tfs-876397-upload-modal-qa-tested-tags.png)

![876397 promote comment + children 876945 / 879441](evidence/tfs-proof-2026-11-23/07-tfs-876397-promoted-qa-dev2-and-children.png)

### Why this one matters more than the others

This is the closest TFS trail to the **known 11/11 miss** (Open Arc / File Upload) on [885173](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/885173). Keep 876945 on the candidate list, but describe it as **strong QA via parent/child**, not “no clear QA.”

### What we need from you

Update the 876945 bullet on 890142 to say QA evidence lives on **876397 / 879441**, and that PRO is still unproven from comments (workbook / 895586 still required).

---

## 4. Ask #3 — Reconcile two different Open Arc module ids on 885173

This is the “why did we miss a module once” thread. Unqork keeps a module id; each save can create a new **version**. Promotion is by module (and version). If the release list names one id and the miss comment names another, people can promote the wrong thing or think they are done when they are not.

### Same PBI, two ids

| Where on [885173](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/885173) | Module name | Module id |
| --- | --- | --- |
| Description rollout table | IST Fund Lineup Open Arc File Upload | `6a61e8afb7483b6fda76d112` |
| Discussion comment (the miss) | IST Fund Lineup Open Arc | `68f1df1553e6a685d9443efc` |

### Proof

Rollout table (6a61…):

![885173 table 6a61](evidence/tfs-proof-2026-11-23/08-tfs-885173-rollout-table-module-6a61.png)

Discussion miss (68f1…):

![885173 comment 68f1](evidence/tfs-proof-2026-11-23/09-tfs-885173-discussion-missed-module-68f1.png)

Release page also linked from the PBI:  
https://ascensus0.sharepoint.com/sites/TeamRavens/SitePages/[11-09-2026]---IST-Changes--Trakit-[29342].aspx

### What we need from you (or Aashay / Designer)

1. In Unqork Designer or the module Excel: are `68f1…` and `6a61…` the **same** module over time (rename / new id), or **two** modules?  
2. Which id is currently in **QA** vs **PRO**?  
3. Drop a one-line answer on 890140 or 895586 so the team stops guessing.

---

## 5. Ask #4 — Optional extras (not on your seven)

Same pattern you used (Done, QA evidence, no PRO comment found on the item). **Not** claiming these are PRO gaps. Please mark each **Keep for workbook** / **Drop** / **Already covered by a release**.

Highest signal vs Fund Lineup / Open Arc / Review / Submitted (modules on the 11/11 roll):

| Id | Title | Link | Note |
| --- | --- | --- | --- |
| 880425 | CSS - did not replace, instead saving as new | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/880425) | QA tested; save/replace behavior |
| 880234 | Model page funds in random order | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/880234) | Promoted DEV2 & QA; Retested |
| 873988 | CSS Review — data crossing table border | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/873988) | Mid-thread QA said issue still present; **later** comments say fixed and closed. Still worth a workbook glance |
| 878340 | CSS Build fund lineup upload warning spacing | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/878340) | QA pass; upload family |
| 873023 | Available funds — table headers missing | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/873023) | QA pass |
| 863505 | Fund Lineup — upload file issue | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/863505) | Promoted DEV2 & QA |
| 866607 | Update language on Submitted Screen | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/866607) | Ties to “Already Submitted” module on 885173 |
| 860049 | Redirection from Designated Investment Account | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/860049) | QA / DEV2 retested |
| 853553 | PickOne — Review screen missing data | [open](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/853553) | QA pass; PickOne Review family |

A raw tag search under `Portfolio\IST` returns many more Done+QA items. Ignore the long list unless the workbook or release notes name the module.

---

## 6. What “done” looks like for you

Please reply on Teams or on [890142](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/890142) with:

1. **525592 → 825592** fixed (or you disagree, with why).  
2. **876945** wording updated (or you disagree).  
3. **68f1 vs 6a61** answer (same module / different / unknown — and who owns the answer if unknown).  
4. For each optional extra: Keep / Drop / Already covered.  
5. After Aashay’s workbook / [895586](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/895586): for each of the original seven, final label = **promoted / intentionally excluded / still pending / confirmed gap**.

Swapnil’s validation task [893180](https://tfs.ascensus.com/tfs/PSG/Portfolio/_workitems/edit/893180) can close once (1)–(3) are acknowledged and the workbook path is clearly owned by 895586 / Aashay.

---

## 7. File pack (same folder)

| File | Use |
| --- | --- |
| This `comments-for-emma.md` | Detailed asks + links + screenshots |
| `893180-module-promotion-revalidation.docx` | Shareable Word (standup + Emma notes + images) |
| `findings.md` | Full QA evidence matrix |
| `evidence\teams-emma-2026-11\` | Your Teams messages |
| `evidence\tfs-proof-2026-11-23\` | TFS screenshots for the four asks |
