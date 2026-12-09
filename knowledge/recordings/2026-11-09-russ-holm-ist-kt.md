# KT Session: IST App, Swagger & Partner Dashboard (Russ Holm)

- **Date:** 2026-11-09 (25m 42s)
- **Speakers:** Russ Holm, Swapnil Patil
- **Recording (MP4):** [Play or download MP4](../../products/ist/Docs/IST%20-%20APP,%20Swagger,%20IST%20app%20KT%20-%20Russ/IST%20-%20Model%20section%20not%20displayed%20on%20review%20screen.-20261109_164212-Meeting%20Recording.mp4)
- **Original Transcript (.docx):** `products/ist/Docs/IST - APP, Swagger, IST app KT - Russ/IST - Model section not displayed on review screen..docx`

---

## Key Takeaways for QA

1. **Where IST Links Come From in QA (Before IST Studio):**
   - Sign in to **Sponsor / Partner Dashboard** (`qa.newportgroup.com/partner/dashboard` via **Test BOSS** `testboss.newportgroup.com`).
   - Open **Digital IST Plans** -> **Create a new IST record**.
   - Naming convention Russ uses: `<initials> <date> <description>` so test investments stay easy to find.
   - `SalesProposalId`: technically links to CRM, but in QA any unique number/string works as long as it is provided.
   - **Our improvement in QA Hub / IST Studio:** Instead of clicking through the Partner Dashboard manually every time, **IST Studio** and **QA Hub > IST > Review Combos (`Make QA link`)** call `POST /onboarding/api/investments` and `GET /onboarding/api/investments/{id}` directly and return the `portalLink`!

2. **How the Command Center Table Controls Everything:**
   - The backend table is `investments.CommandCenter` (exported locally in `products/ist/IstStudio/App_Data/command-center.json` — 314 rows, 65 distinct Review shapes).
   - Every combination of `ProductName`, `PlanType`, `Channel`, `AdvisorCompensationModel`, `FiduciaryServiceType`, `FiduciaryServiceProvider`, `ManagedAccountProvider` maps to a **Command Center Code** (e.g., `23` = Ascensus + Advisor Sold + Fee Based + Fiduciary None + Model Experience `Custom`).
   - If a combination is invalid (no matching Command Center row), the Partner Dashboard shows **`Error`** and disables `Copy IST link`!
   - Even when a cell is blank on the Excel sheet (e.g., `PlanType` on CC 23), the UI/API requires a valid value (`401(k)`).

3. **Critical QA Pitfalls Russ Highlighted:**
   - **Browser Tab Caching:** Never keep two open IST investment windows in the same regular browser profile — cached session state leaks across tabs. Close the first investment tab before opening a second, OR use **Incognito / Private** windows or separate browser profiles.
   - **Never Click Submit Unless Testing End-State:** Clicking Submit closes/completes the investment so you can no longer go back and inspect/edit it.
   - **Minimum Lineup:** Must select at least **3 eligible funds** (`Browse available funds` is fastest).
   - **Favorites Cap:** Advisors can save up to ~10 saved favorites per Command Center code (`AdvisorFavorites` table). You can **Start blank** or load a **Saved favorite**.
   - **Custom Models Editing:** Model names can be edited or models removed on the Partner Dashboard card page (`Edit model names`) BEFORE opening the IST link, and each active model column must total **100%**.
   - **Back / Change Bug Pattern:** Changing an earlier answer (e.g., `Yes` -> `No` on "Use Models?") can leave stale model funds/percentages visible on the Review screen (`Model Portfolios` should hide details when `No` or `NotAllowed`).

4. **Access Items Mentioned by Russ:**
   - Sponsor Dashboard & Partner Dashboard (via Test BOSS / DCA ticket)
   - Database (`Msvc_Onboarding` / `investments.CommandCenter`, `investments.CommandCenterUpdates`, `investments.Funds`, `AdvisorFavorites`)
   - Swagger (`internal-api-qa.ascensus.com/onboarding/api/swagger/index.html` — already working)
   - Local Command Center spreadsheet (`Command Center - IST.xlsx` — never edit the shared QA/PRO network spreadsheet because opening it locks it for automated background updates!)

---

## Full Cleaned Transcript

**Swapnil Patil (0:03):** Yeah, go ahead, go ahead, sorry.

**Russ Holm (0:05):** Okay, now that you started recording, for the record, I don't know everything about IST. I will back up a little bit here. We're opening up the sponsor dashboard. If you don't have access, you'll need a ticket. To get to where we need to go, we need to go to the partner dashboard. Once you're logged in, come to the partner dashboard. You can't get here directly if you haven't been logged in yet.

**Russ Holm (0:40):** We're going to go to Digital IST Plans. We're going to create a new IST record. Now the name, it doesn't matter, you can call this whatever, but if you're going to be making a lot of these, it might make sense to use your initials and the date so you know when you made it. Proposal technically links up to CRM, but in this instance it doesn't care what it is as long as we put in something.

Now, this is where things get interesting with product, plan, compensation type, etc. For Command Center code 23: product Ascensus, channel Advisor Sold, compensation model Fee Based, fiduciary service type None, model experience Custom. Plan type was empty in the sheet, and it's a required field, so we select `401(k)`. Installation type: Startup. We also create an Advisor contact and click Create Plan.

**Russ Holm (3:23):** Once it's created, click View and you'll get this card page with a recap of options selected. Click **Copy IST link**. You can also add non-eligible funds or **Edit model names** from here before opening the link. Notice when you change a model name here (e.g., adding your name to it), you'll see it as you progress through setup.

**Russ Holm (4:35):** Let's open the copied IST link in a new window. On the first screen, if you already have saved favorites for this Command Center code (up to ~10 per code as an advisor), you can start from a saved favorite or start blank. Let's start blank.

**Russ Holm (5:57):** The easiest way to build a fund lineup is **Browse available funds** (or search by ticker/fund name). You need at minimum 3 funds; I like to pick 4 or 5. Click Add, then Save and continue. For the bug we were checking: they selected **No** to models and the model section didn't show up on Review. When we select No, choose a default fund and forfeiture/admin fund, skip saving favorites, and reach Review: now the Model Portfolio section appears and says No.

**Russ Holm (8:48):** Next, I went back to Edit and selected **Yes** to use models. Each model column you use must total **100%** (turns green when valid). You also pick a **rebalance frequency** (e.g., Quarterly). When you reach Review, it breaks down the models, percentages per fund, and rebalance frequency. The new issue I found: when going back to Edit and changing back to **No**, Review says None for models yet still displays stale funds and percentages underneath.

**Russ Holm (12:25):** I am not clicking Submit because submitting completes/closes the investment. Also: **if you are opening multiple investments, close the previous investment window** because there can be caching issues between windows — or open them in Incognito/Private or a different browser.

**Russ Holm (13:59):** For **Model Experience = NotAllowed** (e.g., Command Center 80, 190, 193), the Model Review section is completely hidden on Review — which is expected because the user can't select models. Notice also `PickOne` only had one matching row in the filters, which I need to confirm with Eric.

**Russ Holm (16:20):** For data & access: there is an `investments.CommandCenter` SQL table in the database, plus `investments` and `AdvisorFavorites`. I'll also send you a local copy of my Command Center Excel spreadsheet — **warning:** never open/lock the live shared spreadsheet used in QA or Production because opening it locks background updates!

**Russ Holm (18:32):** Why the Command Center is critical: notice this `NK and Russ test` row shows **Error**. That happens when the combination of product, plan type, transfer type, and channel isn't in the Command Center — so it can't create an IST link.

**Russ Holm (20:05):** You'll need Sponsor Dashboard and Partner Dashboard access. Note I'm logged in as myself with extra privileges to filter across all products/sponsors (like Ascensus), whereas a specific sponsor login only sees its own product. Team White has shared sponsor logins when testing a specific sponsor. You'll also need DB access, Swagger (which you already have), and DCA (Newport Group) access.

**Swapnil Patil (23:46):** Thank you — once I start hands-on testing with the database and dashboard I'll pick it up quickly. This was a great overview!
