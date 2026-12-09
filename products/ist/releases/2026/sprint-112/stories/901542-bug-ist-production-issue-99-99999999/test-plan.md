# Test plan — 901542 / 901617

## What the story asks

Acceptance criteria are empty. The discussion (Paul Peca, quoting Max and Aashay, 2026-12-04) is the expected result:

- The model percentages in the command center already add to 100.
- The IST screen adds the column in the browser. Decimals such as 38.4, 4.8, and 20.8 produce `99.99999999999999`.
- The displayed total must be rounded so the advisor sees **100%**.
- The long total also made the last column too wide and hid the horizontal scroll. Rounding should let the column fit. A scrollbar is still needed when there are more model columns. That scroll work was split to task **901663**, which is still To Do.

QA task **901617** is “QA Testing 99,99999999%”. QA Promotion **901616** is Done. This pass tests the rounding in QA.

## Scope

- In: first open of command center 288, Fixed model screen, then Review model tables, then Download a copy. Stop before Submit.
- Out: production, custom model grids, PickOne model sets, task 901663 sign-off.

## Level

Sanity on the reported product shape (R62 / CC 288). One fresh investment. Not a full model-experience matrix.

## Entry

- GET `commandCenterCode` is 288 and `modelExperience` is Fixed.
- The five model columns are Conservative, Moderately-Conservative, Moderate, Growth, Aggressive.

## Exit

- Growth total text is `100%` and green, on the first paint of Review model portfolios.
- Page text does not contain `99.999`.
- Review lists the same Growth percentages.
- Submit is not clicked.
