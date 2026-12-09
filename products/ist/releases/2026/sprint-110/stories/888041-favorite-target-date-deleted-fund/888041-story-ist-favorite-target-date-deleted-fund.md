# Product Backlog Item 888041 — IST Favorite: target date series does not flag a deleted fund on first open

| Field | Value |
|-------|--------|
| **Type** | Product Backlog Item |
| **ID** | 888041 |
| **Title** | IST Favorite - Target Date series as default is not recognizing a deleted fund and giving an error |
| **Sprint** | 110 (2026) |
| **Environment** | QA — Investment Selection Tool (IST), Advisor, Custom fund lineup |
| **TFS** | http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/888041 |

## Scope

An advisor applies a saved favorite, chooses **I'd like to make edits**, and removes a fund that the favorite uses in the **target date series**. On **Create target date series**, IST must block that fund and show:

> A fund that was previously selected is no longer available. Please make a different selection.

That error is the correct result. It appears when the same investment link is opened a second time. It does not appear the first time a newly created investment link is opened. The removed fund stays selected in **Target Date Default Funds**, and **Save and continue** is still allowed.

The **Plan default for participants with no date of birth on file** dropdown does drop the removed fund on the first open. Only the age-based target date rows miss the check.

Reported example already on the work item: investment `e3700e08-1219-4add-a17f-32130b84e452`, proposal `120120121`, fund **LIRIX** (BlackRock LifePath Index Retire Instl) left on the first target-date row (1900–1942) with no error.

## Favorite used to confirm screen labels

Saved favorite **invtOpt12** on a new QA investment (`506eddfb-c4af-4eac-9334-2a5bb6d36d53`):

| Area | Value |
|------|--------|
| Fund lineup | 6 funds: 02508D781 Ret 55 I, 02508D799 Ret 50 I, 02508D815 Ret 45 I, 02508D823 Ret 40 I, 02508D831 Ret 35 I, 02508D849 Ret 30 I |
| Models | No |
| Plan default | Target date series. Years are based on **Birth Year**. First End Year **1940**. Year Increment **3**. |
| Target date rows | Ret 30 I 1900–1940, Ret 35 I 1941–1943, Ret 45 I 1944–1946, Ret 40 I 1947–1949, Ret 50 I 1950–1952, Ret 55 I 1953–9999 |
| No date of birth | 02508D781 American Century One Choice Ret 55 I |
| Forfeiture | 02508D781 Ret 55 I |
| AFCA | 02508D799 Ret 50 I |

Fund to remove for this favorite: **02508D815 American Century One Choice Ret 45 I** (target-date row 1944–1946). Any other favorite works if the removed fund is also a target-date default.

## IST screens (Advisor)

1. Let's get started! — **Let's do it**
2. How would you like to set up your fund lineup and default funds? — **Use a saved favorite**
3. How would you like to use this saved favorite? — **I'd like to make edits**
4. Build a fund lineup
5. Do you want to include model portfolios in this plan?
6. Select the investment default for participants who don't make elections — **Target date series**
7. Create target date series — defect screen
8. Select the designated investment for the following account(s) — Forfeiture account and Administrative Fee Credit Account (AFCA)
9. Review the plan — **Submit** is the last action. Do not submit while reproducing.

## Clipboard — concise steps (paste into TFS Discussion)

**Precondition:** A saved favorite exists whose target date series uses the same funds as the lineup. Example: favorite `invtOpt12`, where 02508D815 (American Century One Choice Ret 45 I) is in the 1944–1946 band.

**Steps to reproduce**

1. Create a new investment through Spider (add the investment JSON to investments) and keep the returned id.
2. Call investments/{id} and open the IST link in a browser. This must be the first time this link is opened.
3. Select **Let's do it**, then **Use a saved favorite**, pick the favorite, and select **Save and continue**.
4. Select **I'd like to make edits**, then **Save and continue**.
5. On **Build a fund lineup**, remove 02508D815. Select **Save and continue**.
6. Keep the model portfolio answer and select **Save and continue**.
7. Keep **Target date series** as the plan default and select **Save and continue**.
8. On **Create target date series**, check for the error.

Do not select **Submit** on **Review the plan**.

**Expected**

- Error: "A fund that was previously selected is no longer available. Please make a different selection."
- The removed fund's band shows an empty red dropdown, and **Save and continue** is blocked.
- The removed fund is not offered in the no-date-of-birth default.

**Actual (first open of a new link)**

- No error. The removed fund (LIRIX in the reported case) stays selected in **Target Date Default Funds**, and **Save and continue** goes through.

**Second open of the same link**

- Repeat steps 3 to 8. The error shows and the save is blocked. This is the correct behavior.

**Pass condition:** The error and the blocked save appear on the first open of a new investment link, the same as on the second open.

---

## Clipboard — detailed steps (paste into TFS Discussion)

Select from **Steps to reproduce** through **Pass condition** and paste.

**Steps to reproduce**

Setup the favorite once, if one does not already exist. The favorite has to use the same funds in the lineup and in the target date series.

1. In IST, build a fund lineup with funds A, B, C, D, and E.
2. Set the plan default to **Target date series** and map those same funds on **Create target date series** (Years are based on, First End Year, Year Increment, and one fund per age band).
3. Set **Plan default for participants with no date of birth on file** to one of those funds.
4. Save the selections as a favorite.
5. Leave the session.

Reproduce on a brand-new investment. The miss happens only the first time that link is opened.

6. In Spider, take the investment JSON and add it on the investments endpoint. Keep the investment id from the response.
7. Call investments/{id}. Open the IST portal link from the response. This must be the first time this link is opened. Do not refresh it and do not walk it part way before the steps below.
8. On **Let's get started!**, select **Let's do it**.
9. On **How would you like to set up your fund lineup and default funds?**, select **Use a saved favorite**, choose the favorite from step 4, and select **Save and continue**.
10. On **How would you like to use this saved favorite?**, select **I'd like to make edits**. Confirm the summary still lists every fund in **Fund Lineup** and the same funds under **Plan Default**. Select **Save and continue**.
11. On **Build a fund lineup**, remove fund A (a fund that is also a target-date default). For favorite invtOpt12, remove **02508D815 American Century One Choice Ret 45 I**. The added-fund count drops by one. Leave the other funds. Select **Save and continue**.
12. On **Do you want to include model portfolios in this plan?**, leave the favorite's answer and select **Save and continue**.
13. On **Select the investment default for participants who don't make elections**, leave **Target date series** selected and select **Save and continue**.
14. Stop on **Create target date series**. Do not select **Submit** on **Review the plan**.

**Expected**

- **Create target date series** shows: "A fund that was previously selected is no longer available. Please make a different selection."
- The age band that used the removed fund has an empty dropdown with a red border. For 02508D815 that band is start year 1944, end year 1946. The ticker may still be displayed. The fund is no longer offered in that dropdown.
- **Plan default for participants with no date of birth on file** no longer lists the removed fund.
- **Save and continue** stays blocked until that band is given a fund that is still on the lineup, or the band is removed.
- The removed fund cannot be left in the age-based defaults.

**Actual**

- First open of the new investment link: no error on **Create target date series**.
- The removed fund is still selected in **Target Date Default Funds**. Reported case: **LIRIX** (BlackRock LifePath Index Retire Instl) remains on the first row, 1900–1942, after it was removed from the lineup.
- The no-date-of-birth dropdown does update and no longer lists the removed fund.
- **Save and continue** is allowed, so the deleted fund can be saved as part of the target date series.

**Second open (correct behavior)**

15. Copy the same IST link and open it again.
16. Repeat steps 8 through 14. Remove the same fund on **Build a fund lineup**.
17. **Create target date series** now shows the error, the empty red dropdown, and blocks **Save and continue**. This is the correct result. It confirms the check runs after the investment has already been opened, and skips the first open of a new link.

**Pass condition**

The error, the red empty dropdown, and the blocked **Save and continue** happen on the first open of a new investment link, same as on the second open.

## Internal only

- The portal link supplied for screen labels was walked with **I'd like to make edits**, no fund removed, through **Review the plan**. **Submit** was not clicked. That link is no longer a clean first open. Use a new investment id to reproduce the miss.
- investment id on that link: `506eddfb-c4af-4eac-9334-2a5bb6d36d53`
- Story investmentOID: `e3700e08-1219-4add-a17f-32130b84e452`
- Proposal id: `120120121`
