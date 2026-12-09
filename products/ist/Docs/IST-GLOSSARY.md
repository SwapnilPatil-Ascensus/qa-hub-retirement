# IST glossary (one name for each thing)

Short on purpose. One line per word. **Source** says where the word came from. **Ask Julie** means we use the word but we did not find a written definition. Julie created the requirement, so she is the one to confirm those.

## The three experiences

| Word | Means | Source |
| --- | --- | --- |
| **Fixed** | The product decides. The advisor reads the screen and presses continue. | Command center values, Figma section "Fixed" |
| **Pick One** (Figma: "Limited / Pick One") | The advisor chooses from a short list the product offers. | Command center value `PickOne`, Figma section |
| **Custom** (screens and routes say **Open Architecture**) | The advisor builds it. Any eligible fund, own model grid, own target date series. | Command center value `Custom`, Figma frame names, route `istfundlineupopenarc` |
| **NotAllowed** | The screen or card is not available for this product. Example: no model question. | Command center `modelExperience` |
| **NotApplicable** | The question does not apply. Example: no AFCA election. | Command center AFCA, FFR columns |

Each of four decisions can be one of these: **fund list**, **models**, **plan default**, **forfeiture and AFCA**. The combination is what makes a "shape".

## The plan

| Word | Means | Source |
| --- | --- | --- |
| **IST** | Investment Selection Tool. The advisor app (in Unqork) where the fund lineup and the defaults are chosen | KB `08-ist-workflow.md` |
| **Investment** | The record for one plan's IST. Has an investment id, a proposal id and a portal link | Onboarding API |
| **Portal link** | One link with a token. No login. Reopening it resumes the saved step | `COMMAND-CENTER-GUIDE.md` |
| **Proposal id** | A 12 digit id for the sales proposal (`yyMMddHHmmss` in QA). Never reuse it | `STORY-WORKFLOW.md` |
| **Command center** (CC) | The rule table. 314 rows. One row says which screens an investment gets. The row id is the **command center code** | `COMMAND-CENTER-GUIDE.md`, Russ Holm KT |
| **Shape** | A distinct set of screen-driving options. The 314 rows collapse to 65 shapes (R01 to R65) | `REVIEW-COMBOS.md` |
| **Pairwise set** | The 28 shapes that show every pair of options at least once | `PAIRWISE-SET.md` |
| **Startup** | A new plan. `installationType` Startup | Payload |
| **Takeover** (= **Transfer**) | A plan moving from another recordkeeper. `installationType` Transfer. Adds the Transfer screens | Story 893804 |
| **Channel** | How the plan is sold: Advisor Sold, Direct Sold, Institutional, Pooled Plan | Command center |
| **Compensation model** | Fee Based (280 rows) or Level Compensation (33 rows, needs a BPS value) | Command center |
| **Product** | The offering, for example Ascensus, Vanguard, Goldman, ML, a Pooled Employer Plan | Command center |
| **Partner / fiduciary provider** | The firm that gives the investment service, for example Merrill Lynch, Mesirow, Cetera, Focus Partners | Command center |
| **3(21) / 3(38)** | Fiduciary service types in ERISA. In general: 3(21) advises and the plan decides; 3(38) is an investment manager who decides. `None` means no fiduciary service. Counts: 3(38) 258 rows, None 26, 3(21) 22 | Command center, general ERISA meaning. **Ask Julie** how Ascensus words it |
| **Pooled Plan / PEP** | A pooled employer plan. Channel value and a product family | Command center |
| **Managed account provider** | The firm that runs a managed account for participants, for example Newport, Goldman Sachs Managed Advice, NGC | Command center |
| **Merrill Lynch (ML) plans** | Product ML with fiduciary 3(21) or 3(38). CC 160 is ML 3(21). CC 161 to 172 are ML 3(38). Story 893804 hides Edit on Models for some of these | `SCENARIO-LIBRARY.md` |

## The screens

| Word | Means | Source |
| --- | --- | --- |
| **Fund lineup** | The list of funds a plan offers. Minimum 3. Built by ticker, name search, browse, or file upload | Russ Holm KT, `STATE-OF-WORK.md` |
| **Favorite** | A saved lineup and defaults for one advisor and one command center code. Reused later. Russ believes up to 10 per code. **Ask Julie** | Russ Holm KT |
| **Use a favorite: as-is or make edits** | The screen after picking a favorite | KB `08-ist-workflow.md` |
| **Replace favorite / Save favorite** | The last question: save this as a favorite, or replace the one you started from | `STATE-OF-WORK.md` |
| **Model portfolios** | Named mixes of the lineup's funds, for example Conservative, Moderate, Aggressive. Each model's percentages must total 100 | Russ Holm KT |
| **Models (Custom)** | Yes or No question, then a grid. Up to 7 model columns on CC 23 | `COMMAND-CENTER-GUIDE.md` |
| **Models (Fixed)** | Predefined models. Nothing to build | Command center |
| **Models (Pick One)** | The advisor chooses one predefined set (for example Global Market, Global Tilt, Global Tilt Plus, five models each) | Finding on CC 42 |
| **Rebalance** | How often the models rebalance (for example quarterly). Shown on Review | Russ Holm KT |
| **Plan default** (the **investment default**) | Where money goes for participants who do not choose. Options: target date series, model portfolio, individual fund, managed account, Hybrid QDIA | Figma, KB `08-ist-workflow.md` |
| **QDIA** | Qualified Default Investment Alternative. The legal name for a default investment | General retirement term |
| **Hybrid QDIA** | A default that changes at a trigger age. Figma shows "Default State" and "Trigger Age Selected" | Figma. **Ask Julie** for the plain explanation |
| **Target date series** | A set of target date funds by age band. Basis is Birth Year or Retirement Year, a first end year, and an increment (3, 5, 10 or 15). One fund per band. A default if the date of birth is unknown | `STATE-OF-WORK.md` |
| **Universal model default** vs **Age-based model default** | One model for everyone, or the model varies by age (`modelDefaultType`) | Figma, command center |
| **Forfeiture account** | The investment where forfeited money is held | KB `08-ist-workflow.md` |
| **AFCA** | Administrative Fee Credit Account. The second account that needs a designated investment | KB `08-ist-workflow.md` |
| **FFR** | The column name for the forfeiture election (`planElectionExperienceFFR`). The long form is not written down. **Ask Julie** | Command center |
| **Designated Investment Account(s)** | The Review card that shows the forfeiture and AFCA investments | Review screen |
| **Satellite funds** | A command center option (`satelliteFundExperience`, Yes on 143 rows). What it adds to the screens is not written down. **Ask Julie** | Command center |
| **Mapping** | `mappingAllowed`. On a Takeover, previous funds are mapped to the new lineup | Command center, Figma "Transfer Plan Investment Mapping" |
| **Non-liquid assets** | A Takeover question about assets that cannot be sold. Has an "Other" choice | Figma |
| **Plan asset conversion** | A Takeover choice: Investment mapping, or Liquidate and re-enroll. Previous fund lineup is entered by hand or by file | Figma, `STATE-OF-WORK.md` |
| **Review the plan** | The last screen. Cards: Fund Lineup, Model Portfolios, Plan Default, Designated Investment Account(s), Transfer Plan Details. Each card has Edit | `REGRESSION-SCREENS.md` |
| **Download a copy** | A PDF of the Review. Must match the screen | `EVIDENCE-HOW-TO.md` |
| **Submit** | Finishes the investment. Never click it in QA unless told | `STATE-OF-WORK.md` |
| **Skip models flag** (`skipModelsCustomML`) | A rule for CC 160 that hides the Models steps and the Edit on Review for small plans | Story 893804 |

## The systems around it

| Word | Means | Source |
| --- | --- | --- |
| **Unqork** | The low-code platform the IST and DOE screens run on. QA host `retsupport-qax.unqork.io` | KB `unqork` |
| **Onboarding API** | `internal-api-qa.ascensus.com/onboarding/api`. Creates and reads investments. Swagger is the same API | `STATE-OF-WORK.md` |
| **Spider** | The tool Russ Holm uses to post the investment JSON | KB `08-ist-workflow.md` |
| **Partner dashboard** (Group 2 Dashboard) | Where a sponsor or partner creates a Digital IST plan and copies the IST link. Has states: In progress, Complete, Write to ARK, documents sent to CLIFF | Figma "Group 2 Dashboard IST Updates", Russ Holm KT |
| **ARK** | The recordkeeping system the plan is written to | Figma dashboard frames, KB |
| **CLIFF** | The document system IST documents are sent to (Cliff EDMS) | Figma dashboard frames, KB |
| **Trakit** | The release request number. Trakit 29415 was the 2026-11-20 release | DOE prod checkout |
| **LogRocket** | Session replay. Used for masking checks and, here, to see real user paths | `logPocket_Automation` |

## Test words (our own)

| Word | Means |
| --- | --- |
| **Smoke** | 15 minutes. Does the build work at all |
| **Sanity** | One story and what it touches |
| **Regression** | Did we break something that used to work |
| **Pairwise** | Test set that shows every pair of options once |
| **Navigation moves** (the "monkey" tests) | Back, change an earlier answer, Forward. Reload. Reopen. Two tabs. See `REGRESSION-NAV-MATRIX.md` |
| **Baseline** | Our saved screenshots of a signed-off build. Compared to every later build |
| **Charter** | A one-paragraph aim for an Exploratory session |

## To ask Julie (one sitting, 30 minutes)

1. FFR, spelled out. What does each of Custom, Fixed, NotApplicable look like on the screen.
2. Satellite funds. What changes on the screens.
3. Hybrid QDIA in plain words, and which plans use it.
4. The names she uses for the combinations she tested (focus group, custom, startup, and so on). Map each to a shape key (R01 to R65) or a CC id.
5. Favorites: the limit per command center code and per advisor.
6. When Models is No, or Edit is hidden, should the Model Portfolios card on Review be removed?
7. For each upstream decision in `REGRESSION-NAV-MATRIX.md`: after Back and a change, what should happen to the old data.
