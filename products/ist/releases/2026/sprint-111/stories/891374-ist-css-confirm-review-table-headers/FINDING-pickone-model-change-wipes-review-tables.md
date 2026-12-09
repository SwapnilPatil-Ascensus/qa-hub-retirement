# Finding: PickOne model screen, changing the model set wipes the Review tables (CC 42)

Found by Swapnil Patil on 2026-11-20, QA, link M7 (CC 42, proposal 261120150948).
Related to 891374 (tables on Review). Not a TFS update. The comment text below is a draft for him to post.

## Where

| | |
| --- | --- |
| Command Center row | 42 (Ascensus, Advisor Sold, Fee Based, 3(38) Focus Partners). Same screen shape: 249. Also PickOne: 107, 112 |
| Flow screen | "Select your model portfolios" (dropdown with three sets: Global Market, Global Tilt, Global Tilt Plus, each 5 models) |
| Review card | Model Portfolios |
| Payload | `Docs\scenarios\payloads\M7.json` (Ascensus, `3(38)`, Focus Partners, Startup, 500,000) |

## What happens

| Step | Result | Evidence |
| --- | --- | --- |
| First pass: pick a set (Global Market), Save and continue, Review | Tables are filled. Each shows Ticker, Fund Name, Percentage and values (for example VTSAX 12%, VTMGX 6%) | 01, 03 |
| Back, then Save and continue again without changing the set | Tickers and percentages still show | reported by Swapnil |
| Back, change the set (for example to Global Tilt Plus), Save and continue, Review | The tables are empty. Each shows "Dynamic Grid is not configured as editable". The Ticker, Fund Name and Percentage headers stay. Values are gone | 02, 04 |
| Model names | Every table is labelled **None** instead of the model name (Defensive, Conservative, Moderate, Aggressive, Highly Aggressive). This is also true in the first-pass screen | 01, 02, 04 |

## Expected

- The Review tables show the tickers and percentages of the set that was picked, every time.
- Each table shows its model name.
- Changing the set and going back and forward gives the same result as the first pass.

## Notes for the record

- The first pass works. The break is after the set is changed.
- The set picked on Review shows as the right name ("Global Market", "Global Tilt Plus"), so the choice is saved. The table data is not.
- This was not seen on CC 23 (Custom models). It is the PickOne model path.
- It is separate from the header-row and clipping work in 891374. Raise it as its own item or ask Erik which story it belongs to.
- Not yet checked: CC 249, 107, 112 (other PickOne rows), the "Download a copy" PDF after a model change, and Prod.

## Draft comment (for Swapnil to post)

> QA retest, CC 42 (PickOne, Focus Partners). First pass works: Review shows the model tables with Ticker, Fund Name and Percentage. If I go Back and change the model set (for example Global Market to Global Tilt Plus) and continue to Review, the model tables are empty ("Dynamic Grid is not configured as editable"). Back and Save and continue without changing the set keeps the data. Model names show as "None" on every table, also in the first pass. Screenshots attached. Can you check whether this belongs to 891374 or needs a new item?

## Questions

1. Does the PickOne Review table read the model name and funds from the first pick only, so a second pick leaves it empty?
2. Should the model name label show the model (Defensive, Conservative, and so on) instead of "None"?
3. Is the same true on CC 249, 107 and 112?
