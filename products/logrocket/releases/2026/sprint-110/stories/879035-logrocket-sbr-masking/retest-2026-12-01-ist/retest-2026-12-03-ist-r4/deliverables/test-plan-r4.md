# Test plan - IST masking retest r4 (2026-12-03)

Scope: task 889913, QA only, LR project smallbusinessonboarding-qa.
Shapes: C23, M7, M8, H189, M2, S1, B1 (criteria and links in the r4 HTML, sections C and D).

| # | Check | Expected | Result |
|---|-------|----------|--------|
| 1 | First page "Welcome <advisor name>" in LogRocket | masked | Masked, 7 of 7 |
| 2 | Review page bodies in LogRocket (accordions expanded, footer) | masked | Masked, 7 of 7 |
| 3 | LIVE product shows values in clear | clear | Yes, 7 of 7 |
| 4 | Network request body for landingpage (advisor name, email, business name) | not in clear | Not verifiable: Network tab empty |
| 5 | Download a copy | PDF generated | B1, C23, M7, M8 |
| 6 | Submit | not clicked | Not clicked on any shape |
