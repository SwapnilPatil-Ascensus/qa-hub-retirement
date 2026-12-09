# Screen 3 — Build fund lineup

![Empty lineup](../screenshots/03-fund-lineup.png)

![Three funds selected](../screenshots/03-fund-lineup-3funds.png)

## Purpose

Select the investment options participants can choose from.

## Fields / actions

- Search by ticker or name (`ui-select`)
- Browse catalog / upload (when enabled)
- Grid of selected funds (ticker, name, status notes)
- Continue — enabled at **≥ 3 funds**

## QA notes

- Suggestion row often needs **Enter** or a click; typing alone may not commit.
- CC 23 verified tickers: VFIAX, VTSAX, VBTLX.
- Transferring / closed-to-new-contribution funds can show status text in the grid.
- Eligible fund count comes from GET flags (CC 23 ≈ 10,559).
