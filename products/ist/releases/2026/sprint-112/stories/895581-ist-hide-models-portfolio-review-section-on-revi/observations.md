# 895581 — Observations (2026-12-14)

Verdict: **Pass with observations**. QA only. Submit not clicked. PDF not opened.

## Story result

| Walk | Install / assets | Model Portfolios on Review | Result |
| --- | --- | --- | --- |
| H1 | Startup / 500k | Hidden (no Complete/Edit card) | Pass |
| H3 | Transfer / 500k | Hidden | Pass |
| H4 | Transfer / 2M | Shown (Complete + Edit); Models question appeared; chose No | Pass |

## Observations (not AC failures)

1. **Workflow preview vs runtime:** Landing workflow list can still name Model Portfolios steps before skip applies. After fund lineup, skip cases rewrite to Fund Lineup → Plan Default (Models dropped).
2. **Hidden DOM:** Skip Reviews keep a Model Portfolios heading under `ng-hide`. Not visible; no Review card. Meets whole-section hide (beyond 893804 Edit-only).
3. **Plan Default copy:** Still says “model portfolio default” when models were skipped. Outside Review-section AC.
4. **Save Favorite summary:** Collapsed summary can still show a Model Portfolios label when models were skipped. Outside Review AC.
