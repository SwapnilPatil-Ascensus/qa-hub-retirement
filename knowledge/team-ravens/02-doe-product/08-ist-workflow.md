# IST workflow (QA)

Investment Selection Tool. Advisor opens a portal link. No separate login. Confirmed on QA, 2026-11-11. Do not click **Submit** on **Review the plan** unless the case says to finish the investment.

## How a link is created

1. In Spider, take the investment JSON.
2. Add it on the investments endpoint. Keep the investment id.
3. Call investments/{id}. The response includes the IST portal link.
4. The link is on `secure-qa.ascensus.com/onboarding/portal/investments?token=...`. It redirects to `retsupport-qax.unqork.io/app/ist?style=ist-ascensus`.

The same link resumes an in-progress session. Progress auto-saves.

## Screen order

| # | Screen | What you do |
| --- | --- | --- |
| 1 | **Let's get started!** | **Let's do it** |
| 2 | **How would you like to set up your fund lineup and default funds?** | **Start with a blank fund list**, or **Use a saved favorite** and pick one |
| 3 | **How would you like to use this saved favorite?** | Only after a favorite. **I'd like to make edits** or **Use this favorite with no changes**. The page shows Fund Lineup, Model Portfolios, Plan Default, and Designated Investment Account(s). |
| 4 | **Build a fund lineup** | Search, browse, or upload. Remove a fund from the Action column. |
| 5 | **Do you want to include model portfolios in this plan?** | Yes or No |
| 6 | **Select the investment default for participants who don't make elections** | **Target date series** or **Select individual fund** |
| 7 | **Create target date series** | Years are based on (Birth Year or Retirement Year), First End Year, Year Increment, one fund per age band, no-date-of-birth default |
| 8 | **Select the designated investment for the following account(s)** | Forfeiture account and Administrative Fee Credit Account (AFCA) |
| 9 | **Review the plan** | Fund Lineup, Model Portfolios, Plan Default, Designated Investment Account(s). **Download a copy**. **Submit** finishes the investment. |

**Save and continue** moves forward. **Back** returns. A removed fund that is still used in the target date series must show: "A fund that was previously selected is no longer available. Please make a different selection." See story 888041 for the first-open miss.

## Sales Portal (Group 2.2), same date

QA: `https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74`

1. Plan type: **Individual(k) Plan** or **Group Plan**
2. Partner: **Ascensus** (only name in the list)
3. Valuation method: **Daily** or **Balance Forward**
4. Channel (Daily only): **Advisor Sold** or **Direct Sold**. Balance Forward hides this choice.
5. Installation: **Startup** or **Transfer**
6. Sponsor first name, last name, email. Advisor fields appear when the path needs an advisor.
7. **Generate welcome email**

Ascensus IK Direct Balance Forward for task 889305: Individual(k) Plan, Ascensus, Balance Forward, Startup.
