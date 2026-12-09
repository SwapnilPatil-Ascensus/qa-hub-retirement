# Paste comment — Task 889913 (IST LogRocket retest 1 Dec 2026)

Not posted by the agent. Parent **879035** stays open. Paste into TFS task **889913**.

---

## Summary

IST LogRocket masking retest completed **1 December 2026** in QA project **smallbusinessonboarding-qa**.

**Approach:** distinct experience shapes via fresh portal links (`New-ScenarioLinks.ps1`) — C23, M7, M8, H189, M2, S1, B1. Walked each to Review.

### Review expand + controls (retest add-on)

On **C23** and **M2** Review screens: expanded every accordion (Fund Lineup, Model Portfolios, Plan Default, Designated Investment Account(s), Transfer Plan Details where present). Read-only content looks correct (tickers VBTLX/VTSAX/VFIAX, models No, forfeiture/AFCA labels, transfer method section).

Also exercised **Download a copy** (PDF generated) and **Submit** end-to-end on **C23** → confirmation **Submitted!** (return to advisor survey / selections recorded).

### LogRocket

| Session | Role |
| --- | --- |
| `6-01a2331f-64c3-71c3-ae97-53f6dd76a4ed` | Morning walks (~2:40 PM, B1 +13) |
| `6-01a23338-b712-70a3-9304-bf32c311fbf8` | Expand / Download / Submit (~3:08 PM) |

https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23338-b712-70a3-9304-bf32c311fbf8/0

**Verdict: Pass** for this pass (with notes).

- **Business name** in Logs/identify: **OK** (confirmed with team — acceptable).
- Review expand + Download + Submit events recorded (`Clicked on Download a copy`, `Clicked on Submit`, PDF download rules).
- Replay UI still shows CSS-assets warning; expanded field areas often hatch/masked in player (expected masking look).
- Network request table still empty in UI this scrub (same observation as earlier today) — no new cleartext advisor email found in Logs filter.

### Package

`releases/2026/sprint-110/stories/879035-logrocket-sbr-masking/retest-2026-12-01-ist/deliverables/`
