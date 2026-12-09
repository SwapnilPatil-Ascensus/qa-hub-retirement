# IST screen atlas (QA)

Screenshots and field notes from live QA walks. Tokens are never pasted here.

## Capture set — Command center 23 (Ascensus Custom)

| Field | Value |
| --- | --- |
| Proposal | `261204180227` |
| Business | `QA KB-SEED C23 261204180227` |
| Investment id | `9f453fc4-ac24-427d-90c5-d9e988232ff7` |
| Experience | Fund Custom, Models Custom, Plan default Custom, Forfeiture/AFCA Custom |
| Path taken | Start blank → 3 funds (VFIAX, VTSAX, VBTLX) → Models **No** → Plan default **individual fund** → Forfeiture/AFCA → Favorite **No** → Review |
| Stop rule | **Do not click Submit** |

First-open walk completed to Review on 2026-12-04. Link is spent for first-open defects — mark tracker `Abandoned` (Review reached, not submitted).

| # | Screen | File | Fields / choices |
| --- | --- | --- | --- |
| 1 | Let's get started | `../screenshots/01-lets-get-started.png` | Business name shown; **Let's do it** |
| 2 | Favorites or blank | `../screenshots/02-favorites-or-blank.png` | Start with a blank slate / Use a saved favorite |
| 3 | Build fund lineup | `../screenshots/03-fund-lineup.png`, `03-fund-lineup-3funds.png`, `03b-fund-lineup-with-funds.png` | Search ticker (ui-select + Enter), browse, upload; **min 3 funds** |
| 4 | Models yes/no | `../screenshots/04-models-question.png` | Only when `modelExperience = Custom`. **No** skips create-models |
| 5 | Create models | *(skipped this walk — answered No)* | Columns must total 100% when Yes |
| 6 | Plan default | `../screenshots/06-plan-default.png` | Target date series **or** individual fund from lineup |
| 7 | Target date series | *(skipped — chose individual fund)* | Birth/retirement year, bands, no-DOB default |
| 8 | Forfeiture & AFCA | `../screenshots/08-forfeiture-afca.png` | Designated Investment Account(s); pick funds from lineup |
| 9 | Save favorite | `../screenshots/09-favorite-save.png` | Yes (name it) / **No** |
| 10 | Review | `../screenshots/10-review-plan.png`, `10b-review-submit-zone.png` | Section cards + Edit + Download a copy; warning banner possible; **no Submit in QA KB walks** |

```mermaid
flowchart TB
  S1[1 Let's get started] --> S2[2 Favorites or blank]
  S2 -->|Blank| S3[3 Fund lineup min 3]
  S2 -->|Favorite| S2b[Use / edit favorite]
  S2b --> S3
  S3 --> S4[4 Models?]
  S4 -->|Yes| S5[5 Create models 100%]
  S4 -->|No| S6[6 Plan default]
  S5 --> S6
  S6 -->|Target date| S7[7 Target date series]
  S6 -->|Individual fund| S8[8 Forfeiture AFCA]
  S7 --> S8
  S8 --> S9[9 Favorite save]
  S9 --> S10[10 Review]
  S10 -.->|QA stop| X[Do not Submit]
```

## Field-level notes from this walk

### Fund lineup
- Search is Unqork `ui-select`. Typing alone often does not commit — use suggestion click or **Enter**.
- Confirmed tickers on CC 23: `VFIAX`, `VTSAX`, `VBTLX`.
- Continue stays disabled until at least 3 funds are in the grid.

### Models (Custom)
- Question: “Would you like to establish model portfolios in this plan?”
- **No** → Plan Default next (this atlas path).
- **Yes** → Create model portfolios (capture on a later walk; keep for story 893804 / Fixed / PickOne shapes).

### Plan default (Custom)
- Choose target-date series **or** a single default fund from the lineup.
- Individual-fund path jumps past target-date builder.

### Designated accounts
- **Forfeiture account** and **Administrative Fee Credit Account (AFCA)** each need a fund from the lineup.
- Tooltips explain fiduciary purpose (see glossary).

### Save favorite
- After designated accounts. **No** → Review. **Yes** requires a favorite name.

### Review
- Collapsible sections: Fund Lineup, Model Portfolios, Plan Default, Designated Investment Account(s); Transfer Plan Details may appear on Takeover.
- Each section: green **Complete** + **Edit** (Edit can hide when flags say skip — e.g. models on some ML rows).
- Banner seen this walk: one or more funds may require a **minimum investment** — coordinator confirmation before Submit.
- Acknowledgement text above **Submit**. QA KB rule: stop here.

## Unqork step names (preview bar)

Landing → Investment Lineup Setup → IST Fund Lineup Open Arc → Model Portfolios Custom (+ Open Arc) → Plan Default Custom Open Arc → Plan Election FFR Custom → IST Save Favorite → **IST Review** → IST Submission.

## Other shapes to capture next

| Shape | Why | Seed proposal |
| --- | --- | --- |
| CC 160 ML 3(21) | Models skip / Edit hide (893804) | `261204180232` |
| CC 97 Cetera Fixed | Fixed models path | `261204180234` |
| CC 200 / 196 Pooled | PickOne fund lists | `261204180237` / `261204180238` |
| CC 121 / 140 / 240 | High-use Custom variants | seeded 2026-12-04 |
| Transfer / Takeover | Non-liquid assets + conversion | create with `installationType=Transfer` |
