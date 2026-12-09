# Teams draft — Jodi — story 902002 / task 902595

Copy below into Teams. Adjust greeting if needed.

---

Hi Jodi — quick update on **902002** / QA task **902595**.

**Part 1 (edit path — already with you / 902307):** Started from a favorite, chose **I’d like to make edits**, continued (no Submit), reopened. Expected: favorite vs blank screens **skipped**, lineup kept. **Working as intended in QA.**

**Part 2 (your exception-fund case — 902595):** New walk — favorite → **Use this favorite with no changes** → continue, no Submit → reopen. Expected: blank vs Use saved favorite **still offered**. Then added an exception / non-eligible fund on the dashboard (API same backend in QA) → reopen again. Expected: favorite selection **skipped / not allowed**, land on fund lineup with the exception fund present. **Both matched expected behaviour in QA.** Story intent looks good from my side — no show-stopper seen.

Before I close **902307** and **902595**, do you see any anomalies on your side, or anything that should block closing?

Thanks.

---

## What to do next (Swapnil)

1. Send the message above to Jodi.
2. If she is OK → paste `902307-tfs-comment.html` / `902595-tfs-comment.html`, close the tasks, then run **ROLL TO PRO** from the HTML report when you are ready for production checkout (manual — you create the PRO link).
3. If she flags something → tell me and we reopen the QA walk / update the report.
