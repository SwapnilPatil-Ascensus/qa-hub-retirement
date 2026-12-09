# Observations — 902978

Story created 2026-12-08. Development not started in this folder. Discovery evidence is already attached locally.

## OBS-1 — Excess decimals are accepted, then chopped

On Create model portfolios, typing `20.12999999` is allowed while the cell is focused. After blur the display is `20.12%`. That is truncate / chop, not a hard stop at entry and not an explicit round from a longer fraction.

## OBS-2 — Separate from Fixed Review rounding (901542)

Fixed Mercer Review model portfolios is read-only and was covered by 901542 / 901663. This story is only for the Custom Create grid where advisors type percentages.

## OBS-3 — Product rule from Jodi Morris

Hard stop at two decimal places while typing. After `20.12`, further digit keypresses must not change the value.
