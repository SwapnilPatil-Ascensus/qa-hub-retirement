# Navigation and state matrix (the "monkey" moves, made systematic)

Why this exists. On 2026-11-20 a plan that works when you walk it straight through broke in Production when the user went Back and changed the model on the fly. Nobody wrote a case for "go Back, change an answer, come forward again". The same pattern was found in QA the same day on CC 42 (PickOne): change the model set, go to Review, and the model tables are empty. See `releases\2026\sprint-111\stories\891374-ist-css-confirm-review-table-headers\FINDING-pickone-model-change-wipes-review-tables.md`.

This is not random. A user can only break the wizard in a limited number of ways:

1. They change an **earlier answer** that later screens depend on. (Upstream change.)
2. They use the **wrong kind of Back** (browser Back versus the page's Back button).
3. They **reload, reopen, or double-click**.

So we list every upstream answer, say what depends on it, and test each one on purpose.

## The rule (use it on every story)

> If a screen's answer changes which later screens appear, or what they show, it gets a Back, change, Forward test. At Review, check **every card** and the **PDF** against what the screens last said.

## The move (the same every time)

```mermaid
flowchart LR
  A["Walk straight to Review.<br>Note what each card shows"] --> B["Press Back to the earlier screen"]
  B --> C["Change ONE answer"]
  C --> D["Save and continue<br>through every screen to Review"]
  D --> E{"Do the cards match<br>the NEW answers?"}
  E -->|"yes"| F["Download a copy.<br>PDF matches the screen?"]
  E -->|"no"| G["Defect: record screen,<br>answer changed, card wrong"]
```

Then do it a second time the other way (change it back). Many bugs only show on the second change.

## Upstream decisions and what depends on them

Priority: H = a Production break or a data-loss risk. M = wrong data shown. L = cosmetic.

| ID | Upstream decision (change it after Review) | Must refresh | Check on Review and the PDF | Shapes it applies to | Pri | History |
| --- | --- | --- | --- | --- | --- | --- |
| NAV-01 | **Add a fund** to the fund lineup | Models grid, plan default fund lists, target date band drop-downs, forfeiture and AFCA drop-downs | Fund Lineup card lists it. New fund is selectable on later screens. Model columns still total 100 | Custom or PickOne fund list | M | |
| NAV-02 | **Remove a fund** that a later screen uses (target date band, model, default, forfeiture) | Every screen that used the fund | Error "A fund that was previously selected is no longer available. Please make a different selection." shows **the first time**, not only after a second open. No orphan fund on Review | Custom or PickOne fund list | H | Story 888041, first-open miss |
| NAV-03 | **Models: Yes, build, then Back and answer No** | Plan default (model option must disappear or reset), Review Model Portfolios card | Card shows only the answer **No**. No leftover models, funds, percentages or "None" model names. No model data in the PDF. No leftover "Model Portfolios" default | Custom models | H | Russ Holm KT recording 2026-11-09 (`Docs\IST - APP, Swagger, IST app KT - Russ`): after Yes, Back, No, the card still listed models named "None" with funds and percentages. Russ expected only the "No" line. A fix was in progress |
| NAV-04 | **Models: No, then Back and answer Yes, build** | Models grid, plan default model option | Card appears with the data just built | Custom models | M | |
| NAV-05 | **PickOne: change the model set** (for example Global Market to Global Tilt Plus) | Model tables, model names, plan default model choice | Tickers and percentages of the **new** set. Model names, not "None". No "Dynamic Grid is not configured as editable" | PickOne models (CC 42, 249, 107, 112) | H | **Known bug**, found 2026-11-20 on CC 42 |
| NAV-06 | **Custom models: edit a column** after plan default = model portfolio | Plan default model choice, Review model tables | Totals 100. Default points at a model that still exists | Custom models + Custom plan default | M | |
| NAV-07 | **Plan default type: Target date series to Individual fund** (and back) | Target date series data | Review Plan Default card shows only the chosen type. Series data is dropped or restored as designed. PDF agrees | Custom plan default | H | |
| NAV-08 | **Target date series: change basis (Birth Year to Retirement Year), first end year, or increment** after bands are filled | Band rows | No stale bands. Start year and End year headers and values match | Target date series | M | Stories 890148, 891374 |
| NAV-09 | **Plan default model type**: Universal model versus Age-based models | Plan default sub-screen | Review Plan Default card names the right type | Custom models + model default type | M | |
| NAV-10 | **Forfeiture or AFCA fund**: change the fund | Designated Investment Account(s) card | Card shows the new fund for each account | Custom or Fixed FFR and AFCA | M | |
| NAV-11 | **Start from a favorite, Make edits**, change the lineup, then answer Save favorite Yes (replace) or No | Favorite itself and the investment | Yes replaces the favorite. No leaves the original untouched. Lineup count is right on the first paint (10 rows, "1 - 10 of 12") | Shapes with favorites | M | Story 888043 |
| NAV-12 | **Switch the setup path**: Blank, then Back, then Use a favorite (and back) | Whole lineup and defaults | The earlier path's data does not leak into the other | Shapes with favorites | H | Not yet walked |
| NAV-13 | **Transfer: Investment mapping versus Liquidate and re-enroll** | Mapping rows, Transfer Plan Details card | Review shows only the chosen method. Mapping rows are cleared or kept as designed | Transfer (Takeover) | M | Story 893804 area |
| NAV-14 | **Non-liquid assets**: change the answer, or "Other" text | Transfer Plan Details | Card shows the new answer | Transfer (Takeover) | L | |
| NAV-15 | **Edit button on each Review card** | The owning screen, then back to Review | Edit returns to the right screen and comes back to Review. Edit is **hidden** where the rule says so (for example skipModelsCustomML). A card with no Edit and no data should not be shown at all (question open, see below) | All with a Review card | H | Stories 889482, 893804 |

## The other kinds of "monkey" (not answer changes)

| ID | Move | Check |
| --- | --- | --- |
| NAV-20 | Browser Back and Forward buttons (not the page Back button) at every screen | State kept. No blank page. No jump to an old investment URL in the same tab |
| NAV-21 | Refresh (F5) on every screen, including Review | Same screen, same data |
| NAV-22 | Close the tab, reopen the same portal link | Resumes on the saved step. First-open behavior is spent once you move forward |
| NAV-23 | The same link in two tabs. Change an answer in tab A, save in tab B. Also two **different** investments open in two windows of the same browser | No crash. Last save wins, or a clear message. Russ Holm warns of **caching between windows**: close the previous investment window, or use a different browser or a private window for the second investment |
| NAV-24 | Double-click Save and continue. Click it on a slow connection | One save. No duplicate rows. No skipped screen |
| NAV-25 | Skip the optional answers and press Save and continue with nothing | The right validation message. No server error |
| NAV-26 | Very long fund names, 3 funds (the minimum), 100 funds | Grid does not clip or hang. Minimum of 3 enforced |
| NAV-27 | Narrow window (about 970 px) and wide (1400 px) | No sideways scroll on Review. Headers legible |

## How many to run

| Tier | Navigation moves |
| --- | --- |
| Smoke | None. Straight walk only |
| Sanity (story) | The moves that touch what the story changed, plus NAV-15, NAV-20, NAV-21 |
| Core regression (release) | NAV-02, 03, 05, 07, 12, 15, 20, 21, 22 on the Core shapes that have the feature |
| Full | Every row above, on every shape that has the feature |
| Exploratory session | Free play for 60 to 90 minutes with a charter (see `IST-REGRESSION-STRATEGY.md`). Log the path. Any new break becomes a NAV row |

Every new Production or QA break gets a NAV row with the date and the story number. The matrix grows from real breaks. That is how this list becomes the memory the team did not have on 2026-11-20.

## Open questions for Julie and the team (they decide the expected result)

1. When a user answers **No** to models, or when the product skips models, should the **Model Portfolios card** on Review be hidden completely? On 2026-11-20 a Merrill Lynch fiduciary plan showed the card on Review with **no Edit button**, so the user had no way to add a model. A card that cannot be edited and has nothing in it looks useless. The story did not say to remove it. Needs a decision.
2. After Back and a changed answer, should the data from the **old** answer be wiped, kept, or reused? (For example target date bands after switching to Individual fund.)
3. Should the model name label ever read "None"?
4. Is Transfer (Takeover) allowed on every shape, or only some? (The command center has some rows that differ by installation type.)
