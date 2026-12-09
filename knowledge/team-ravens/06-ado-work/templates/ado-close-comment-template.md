# Template — ADO discussion comment (clipboard)

Use for TFS/ADO **Discussion** when closing a QA task.  
ADO already stores **who** commented and **when** — do not repeat tester, date, environment, story, or dev name unless the task explicitly asks.

Optional sections (**Evidence**, **Recommendation**) — add only when needed; omit from the paste block by default.

---

## Clipboard — paste into ADO Discussion

Select from **Summary** through **Results** (inclusive) and paste. Do not paste this heading.

**Summary**  
{What you validated and outcome in plain language.}

**Steps performed**  
1. {step}  
2. {step}  
3. {step}  

**Results**  
- {Scenario / path}: **Pass** or **Fail** — {one line}  
- {Scenario / path}: **Pass** or **Fail** — {one line}  
- Defects: **None** or #{work-item-id} — {title}  
- **Verdict: Pass** — ready to close. *(or **Verdict: Fail** — defect logged.)*

---

## Optional — only when needed (do not paste unless useful)

**Evidence**  
- {screenshot name, build id, etc. already on the work item — skip if duplicated from story}

**Recommendation**  
- {e.g. close parent story when children complete}

---

## Optional — state-change reason (short text field)

`{One line — only if the Close dialog asks for a reason}`
