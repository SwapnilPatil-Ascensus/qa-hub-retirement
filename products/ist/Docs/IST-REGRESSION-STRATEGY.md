# IST regression strategy

Owner: Swapnil Patil. Written 2026-11-20, the night of the IST Production release. QA only. Never Submit, never write a token or real SSN in a file.

Read this first, then `REGRESSION-NAV-MATRIX.md`, `scenarios\combos\PAIRWISE-SET.md`, and `guides\IST-BUSINESS-GUIDE.html` (the pictures).

## The problem in one paragraph

IST has 314 command center rows, 65 distinct screen shapes, three experiences per decision (Fixed, Pick One, Custom), two installation types (Startup, Takeover), and a Back button on every screen. One person cannot walk every path before a release. On 2026-11-20 the happy path passed and Production broke when a user went Back and changed the model. Nobody had a case for that move. Walking more paths by hand will not fix it. We need to pick the paths on purpose, run the cheap ones every time, and automate the rest.

## The answer: four layers, each with a time box

```mermaid
flowchart TD
  A["SMOKE<br>15 min<br>Does the build work at all?"] --> B["SANITY<br>45 to 60 min<br>Does the story work, and what it touches?"]
  B --> C["CORE REGRESSION<br>half a day<br>Did we break anything that worked?"]
  C --> D["FULL REGRESSION<br>2 days, or automated overnight<br>Every shape, every move"]
  E["EXPLORATORY SESSION<br>60 to 90 min with a charter<br>Free play. Finds the next NAV row"] -.-> C
```

| Layer | When | What runs | Who | Time box |
| --- | --- | --- | --- | --- |
| **Smoke** | After every QA deploy. First thing after a Production release | Create a link for the first 3 pairwise shapes (CC 23 Custom, CC 14 PickOne list with Fixed models, CC 107 Fixed list with PickOne model). Walk each straight to Review. Every card. Download a copy. No Submit | Swapnil, or the script when it exists | 15 min |
| **Sanity** | Every story that touches IST | Smoke, plus the shapes the story touches (from the story's screens), plus the navigation moves for what the story changed, plus NAV-15, 20, 21 | Swapnil | 45 to 60 min |
| **Core regression** | Every release, before sign-off | The first 10 pairwise shapes (70% of all option pairs), the Takeover variant of the first 3, the navigation moves NAV-02, 03, 05, 07, 12, 15, 20, 21, 22 on every Core shape that has the feature | Swapnil, with Julie running the same list as the business check | Half a day |
| **Full regression** | Before a big release, a quarter end, or when Erik says the structure changed | All 28 pairwise shapes (100% of option pairs), Startup and Takeover where it applies, every NAV row | Automation overnight once built. By hand until then, split across two people | 2 days by hand |
| **Exploratory** | Once per sprint, and after any Production break | A charter. Free play on a shape, with the aim of breaking it. Log the path | Swapnil, Julie, a developer. Anyone who thinks like a user | 60 to 90 min |

A story is not signed off at Sanity alone if it changes a screen that sits upstream of Review. Then Core regression runs too.

## Why 28 shapes and not 65

The command center has 314 rows. Many rows differ only by a fund list name or a product name. Collapsing rows that give the same screens leaves **65 shapes** (`scenarios\combos\REVIEW-COMBOS.md`). Then we pick the fewest shapes that still show every pair of options the screens depend on (fund list, models, plan default, forfeiture, AFCA, satellite). That is a **pairwise** set: **28 shapes cover 154 of 154 pairs**. The first 10 cover 70%. The first 3 cover 29%.

`scenarios\combos\PAIRWISE-SET.md` has the list in walking order. `scripts\Build-PairwiseSet.ps1` rebuilds it when the command center changes.

Pairwise finds problems that come from two options meeting. It does not find problems that need three, and it does not find problems in **moving between screens**. That is what the navigation matrix is for. Both are needed.

## Terms in one place

`IST-GLOSSARY.md` lists every word the screens, the Figma file and the command center use. Fixed, Limited (Pick One), Custom (Open Architecture), Startup, Takeover (Transfer), channel, 3(21), 3(38), Hybrid QDIA, AFCA, FFR, favorite, and the rest. Words we could not confirm are marked **Ask Julie**.

## The three "experiences" and the four things they apply to

Each decision on the screens is one of: **Fixed** (the product decides, the user only reads), **Pick One** (the user picks from a short list the product offers, shown in Figma as Limited / Pick One), **Custom** (the user builds it; the screens and routes say Open Architecture). **NotAllowed** or **NotApplicable** means the screen is not there.

| Decision | Command center column | Screens it drives |
| --- | --- | --- |
| Fund list | `fundListExperience` | Fund lineup |
| Models | `modelExperience` | Models question, model screens, Review Model Portfolios card |
| Plan default | `planDefaultExperience`, `planDefaultType` | Plan default screens, target date series |
| Forfeiture and AFCA | `planElectionExperienceFFR`, `planElectionExperienceAFCA` | Forfeiture and AFCA accounts, Designated Investment Account(s) card |

Row counts: fund list PickOne 148, Fixed 113, Custom 53. Models NotAllowed 174, Custom 99, Fixed 37, PickOne 4. Plan default Fixed 214, Custom 100.

## Source of truth: Figma plus the baseline images

Every story is compared to two things, in this order.

1. **Figma** (IST - FROM SPARK). We have view and comment access only. `Docs\figma\FRAME-INDEX.md` lists all 168 frames with their node ids and a link that opens each one. `Docs\figma\frames\` holds the images we managed to export. The Figma tool allowance for a View seat ran out after about 10 frames. The rest is a manual export. See "Figma export, how to finish" below.
2. **Our own baseline images** of the build at sign-off, per screen and per shape (`REGRESSION-SCREENS.md`). When Figma and the build disagree, write both. Do not decide which is right. Erik Youdal or the designer decides.

When a story changes a screen, update the baseline after sign-off. The baseline is the template. Every release is compared to it.

## How one person covers this: five moves

1. **Pick on purpose.** Core and Full come from the pairwise list, not from memory.
2. **Make the links fast.** `scripts\New-ScenarioLinks.ps1` makes fresh QA links from saved payloads in a minute. A shape has a saved payload once it has been walked (M1 to M8, S1 to S5, B1, C23, H189 exist). Save one for every pairwise shape. That removes the slowest part.
3. **Split the work.** Julie knows the business and made the requirement. She runs the same Core list as the business check. A developer runs the Exploratory session with Swapnil. The Full run is split by shape.
4. **Automate the screens that never change meaning.** See the roadmap below.
5. **Let Production tell us.** LogRocket records real sessions. Searching sessions for IST users who went Back, or for error banners, tells us which moves real users make. Those become NAV rows.

## Automation roadmap (so the Full run stops being a person)

The team's decision for DOE automation is C# with Playwright for .NET and NUnit (`doe-qa-automation\design\01-architecture\01-tech-stack-decision.md`). IST follows the same stack so the code can be handed over.

| Phase | What | Done when |
| --- | --- | --- |
| 0 (now) | Manual with saved payloads and the Studio. Baseline images for Smoke shapes | Smoke shapes have baseline images |
| 1 | **API oracle.** For a payload, `GET /investments/{id}` returns the flags. From the flags, compute which screens must appear and which cards Review must show. This needs no browser | A script prints "expected screens" for each pairwise shape and compares it to the next phase |
| 2 | **Wizard walker.** Playwright creates a link, walks the Unqork screens with a data profile, takes a screenshot per screen, stops before Submit | The 3 Smoke shapes pass unattended |
| 3 | **Navigation moves as code.** NAV-02, 03, 05, 07, 12 on the shapes that have them. Compare Review cards to what was entered | NAV-05 would have caught CC 42 |
| 4 | **Visual compare** against the baseline images, with a tolerance, and PDF text compare | Header or clipping changes fail the run |
| 5 | **Nightly Full run** on QA with the report as HTML | Full regression is a button |

An honest limit: Unqork screens are rendered by a visual builder. A Designer change can move a label. The walker needs stable locators, so ask the developers for test ids on the wizard buttons and the Review cards. Put that on the next planning agenda.

## Per-sprint cycle (the part you asked for)

```mermaid
flowchart LR
  A["Sprint starts<br>stories arrive"] --> B["PRE-TEST<br>read story, Figma,<br>current baseline"]
  B --> C["PLAN<br>test plan and<br>test cases drafted"]
  C --> D["TEST REVIEW<br>meeting with Julie,<br>Erik, developer"]
  D --> E["Story ready<br>for test"]
  E --> F["TEST<br>story cases,<br>Sanity"]
  F --> G["REGRESSION<br>Core, plus NAV<br>for what changed"]
  G --> H["REPORT<br>story-report.html,<br>draft comment"]
  H --> I["RELEASE<br>Smoke on QA,<br>then Production checkout"]
```

At sprint start, for each story: read it with its QA task, open the Figma frame, make or reuse links, write the **pre-test plan** and **baseline** (what the screen does today, with screenshots), and draft the test cases. Then hold a **test review** meeting: Swapnil walks the plan, Julie and Erik correct the expected results, a developer says what else the change touches. Only then does the story go to test. After the build lands, the same plan is run, the Sanity and regression layers are added, and the report is built. The full steps and the templates are in `SPRINT-QA-CYCLE.md` in the knowledge base (`retirement\agent-playbook\`).

## Charter for an Exploratory session (copy and fill)

```
Charter:   Break <shape / CC> by changing <decision> after Review.
Shape:     <CC id, product, fiduciary, Startup or Takeover>
Time box:  60 minutes
Browser:   one window only (close other investments)
Log:       each move as: screen, what I changed, what Review showed
Stop when: time is up, or a defect is found (record, then continue)
Output:    new NAV rows, new questions for Julie
```

## Known gaps found on 2026-11-20 (feed the first Core run)

| Gap | Where | Status |
| --- | --- | --- |
| Model tables empty after the PickOne model set is changed, model names "None" | CC 42 (also 249, 107, 112 to check) | Found in QA. Draft comment in the 891374 folder. Production behavior to confirm |
| Model Portfolios card after Yes, Back, No | Custom models | Seen by Russ Holm on 2026-11-09. Fix was in progress. Retest on every Core run (NAV-03) |
| Model Portfolios card with no Edit (the Merrill Lynch fiduciary plans, CC 160 and the skipModelsCustomML rule) | Review | **Open question for Julie**: remove the card when the user cannot edit it? The story did not say |
| Model tables have no visible header row in the QA build of 2026-11-20 | Review, CC 23 | Stories 890148, 891374. Figma does not show the header change |
| The Back-change-Forward move was never in a plan | All | This document and the matrix are the fix |

## What is not verified yet

- Production behavior. We do not know the Production host or Swagger, and we do not open it. The Production failure on 2026-11-20 is described by Swapnil. Add the exact steps and the shape to NAV when he has them.
- Which Core shapes allow a Takeover. Several rows differ by installation type.
- Which words Julie uses for the combinations she tested. Ask her for her list and map each of her names to a shape key.
- The Teams conversations since 2026-11-09. Access to Teams from the agent is blocked (see the master links document), so they are not read yet.

## Figma export, how to finish

The agent could export about 10 of the 168 frames. The rest needs an account with a full seat or a manual export:

1. Open the file in Figma (links in `FRAME-INDEX.md`). Select a section (Fixed, Limited / Pick One, Custom, and so on).
2. File, **Export frames to PDF**, or select the frames and use Export in the right panel (PNG, 2x). Save into `Docs\figma\frames\<section>\`.
3. Add each file to `Docs\figma\MANIFEST.md` with its node id from `FRAME-INDEX.md`.
4. Or ask the Figma admin (Franklin Zabala is named on the Team White page) for an edit or Dev seat, or a personal access token for the REST export. Never write a token in a file.
