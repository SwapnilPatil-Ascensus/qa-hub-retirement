# Release Process, Story Lifecycle & Prompts

## 1. Story Lifecycle & Homepage Standard

1. **Create / Pull Story:**
   - DOE / LogRocket / IST stories live under `products/<product>/releases/<year>/sprint-<n>/stories/<id>-<slug>/`.
   - Read TFS read-only (`Get-MyIstStories.ps1` / `Get-Story.ps1` or REST GET), never write to TFS.
2. **Pre-Test -> Test Review -> Execute:**
   - Write `pre-test-plan.md`, `test-plan.md`, `test-cases.md` BEFORE testing; review expected results with business (Julie/Erik) & dev.
   - Follow `products/doe/Docs/PROD-TEST-DATA-STANDARD.md` on release-day PRO checkouts (`QA SWP <MMDD>`, `009211`, `999-<PP>-<MMDD>`). Never use 999 SSNs in QA or real/PRO values in reports!
3. **Build Unified Report (`.html` + `.docx` + TFS draft):**
   - Start from `templates/StoryReport.template.ps1` (`templates/QaReport.ps1` + `templates/REPORT-STANDARD.md`).
   - Every `.docx` automatically includes `0.5 in` margins, embedded images, running page header (pages 2+), and footer with `Page X of Y` (pages 1..N).
   - Mask all PROD comparison screenshots in light blue (`templates/QaImageTools.cs.txt`); delete unmasked PROD renders.
   - Save paste-ready ADO HTML comment as `<taskId>-tfs-comment.html`.
4. **Update Root Stories Homepage & Archive When Implemented:**
   - Run `.\templates\Build-StoriesHome.ps1` so the story shows under **Current** in `stories-home.html` and QA Hub **Home / Stories** with Sprint, Created date, Last Tested date, Verdict, and direct links to HTML + `.docx`.
   - Once a story is implemented & released to PROD, click **Archive** in QA Hub (or update `hub-data/story-status.json`) so it moves cleanly into the **Archived** tab!

---

## 2. Copy-Paste Agent Prompts (Unified QA Hub)

### Resume Session
```text
Resume QA work in C:\Development\workspace\qa-hub. Read AGENTS.md, the product STATE-OF-WORK.md (and products/doe/Docs/PLAN-LEDGER.md for DOE), and docs/ACCESS-AND-LOGINS.md. Tell me what works, what needs sign-in, and where the active Current stories stand. QA only. Never open PRO or modify TFS.
```

### Start a New Story (Any Product)
```text
New <DOE | IST | LogRocket> story <id> (Sprint <n>). Follow C:\Development\workspace\qa-hub\.cursor\skills\<skill>\SKILL.md. Pull TFS read-only, analyse, write test-plan.md and test-cases.md, refresh templates\Build-StoriesHome.ps1, and stop for review before running anything.
```

### Build Final Story Report (HTML + Word with Headers/Page Numbers)
```text
Build the final report for story <id> in C:\Development\workspace\qa-hub following templates\REPORT-STANDARD.md and templates\QaReport.ps1. Include story header, one tab per form/app, click-to-copy IDs first in each tab, per-plan execution verdicts, before/after/PROD masked comparisons, captions under images, Word .docx with running header & Page X of Y footer, and TFS draft HTML. Then refresh templates\Build-StoriesHome.ps1.
```

### Archive Completed Story
```text
Story <id> is implemented in PROD. Mark it archived in hub-data/story-status.json and run templates\Build-StoriesHome.ps1 so it moves to the Archived tab on the Stories Homepage.
```

### Production Release Checkout (Swapnil Runs PRO, Agent Reads Mail Only)
```text
Run DOE Production Checkout Agent (.cursor/skills/doe-prod-checkout/SKILL.md). Check Outlook on the web is signed in. Do NOT open PRO. Wait for me to say "Group 1 done" or "Group 2.2 done", compare Welcome mails against Template B / A, extract the client number for Milind, and prepare the Operations cleanup email.
```
