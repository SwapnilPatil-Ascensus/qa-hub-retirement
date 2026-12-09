# Pairwise set: the fewest shapes that cover every pair

Built 2026-11-20 16:47 by `scripts\Build-PairwiseSet.ps1` from `catalog.json` (65 shapes, 154 real option pairs).

Options compared: fund list, models, plan default type, forfeiture (FFR), AFCA, satellite. A pair is two option values that really occur together in the command center. Walking the set below shows every pair at least once.

| Tier | Walk this many (in order) | Pairs covered |
| --- | --- | --- |
| Smoke | first 3 | 45 of 154 (29%) |
| Core | first 10 | 108 of 154 (70%) |
| Full | first 28 | 154 of 154 (100%) |

| # | Shape | Priority | Rep CC | CC rows | Fund list | Models | Plan default | FFR | AFCA | Satellite | Product / fiduciary | Covered so far |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 (Smoke) | R04 | P1 | 14 | 2 | PickOne | Fixed | Target date series | Fixed | NotApplicable | Yes | American Investment & Trust PEP / 3(38) American Investment & Trust | 10% |
| 2 (Smoke) | R07 | P1 | 23 | 16 | Custom | Custom |  | Custom | Custom | No | Ascensus / None | 19% |
| 3 (Smoke) | R30 | P1 | 107 | 1 | Fixed | PickOne | Select individual fund | NotApplicable | NotApplicable | No | DBCB Fund Account (Ascensus) / 3(38) Focus Partners | 29% |
| 4 (Core) | R17 | P2 | 75 | 2 | PickOne | NotAllowed | Hybrid QDIA | Fixed | Fixed | No | Ascensus / 3(38) Prime Capital Retirement | 38% |
| 5 (Core) | R15 | P3 | 69 | 1 | Fixed | NotAllowed | Target date series | Custom | Custom | Yes | Ascensus / 3(38) OneDigital Small Market | 47% |
| 6 (Core) | R54 | P1 | 210 | 1 | Fixed | Fixed | Model portfolio | Fixed | Fixed | No | Sharebuilder / None | 53% |
| 7 (Core) | R24 | P3 | 90 | 3 | Custom | NotAllowed |  | Custom | NotApplicable | Yes | Bell Bank / 3(21) Bell Bank | 58% |
| 8 (Core) | R46 | P1 | 161 | 6 | PickOne | Custom | Select individual fund | Custom | Custom | No | ML / 3(38) Merrill Lynch | 63% |
| 9 (Core) | R09 | P1 | 38 | 2 | Fixed | Custom | Target date series | Fixed | Fixed | No | Ascensus / 3(38) Cetera | 67% |
| 10 (Core) | R64 | P1 | 295 | 2 | Custom | Custom | Managed account | Custom | Custom | No | Goldman / None | 70% |
| 11 (Full) | R22 | P2 | 85 | 4 | Fixed | NotAllowed | Managed account | Fixed | NotApplicable | Yes | Ascensus | American Funds Pooled Employer Plan / 3(38) Wilshire Advisors, LLC | 73% |
| 12 (Full) | R33 | P3 | 111 | 3 | Custom | NotAllowed | Select individual fund | NotApplicable | Custom | No | DBCB Fund Account (Vanguard Advisor) /  | 77% |
| 13 (Full) | R40 | P3 | 125 | 1 | Fixed | NotAllowed | Target date series |  | NotApplicable | No | Georgia Municipal Association /  | 80% |
| 14 (Full) | R44 | P1 | 141 | 2 | Custom | Custom | Hybrid QDIA | Custom | Custom | No | Goldman / None | 82% |
| 15 (Full) | R11 | P1 | 42 | 2 | Fixed | PickOne | Target date series | Fixed | Fixed | No | Ascensus / 3(38) Focus Partners | 84% |
| 16 (Full) | R27 | P1 | 97 | 8 | PickOne | Fixed | Model portfolio | Fixed | NotApplicable | Yes | Cetera Retire / 3(38) Cetera | 86% |
| 17 (Full) | R35 | P1 | 115 | 1 | Fixed | Fixed | Select individual fund | Fixed | NotApplicable | Yes | Ellis Island Employee Pension Plan /  | 88% |
| 18 (Full) | R51 | P1 | 196 | 2 | Fixed | Fixed |  | Fixed | NotApplicable | Yes | Retirement Solutions 401(k) PEP / 3(38) Everhart Advisors | 90% |
| 19 (Full) | R50 | P2 | 189 | 1 | Fixed | NotAllowed | Hybrid QDIA | Fixed | NotApplicable | Yes | Prime Capital Retirement Pooled Employer Plan / 3(38) Prime Capital Retirement | 92% |
| 20 (Full) | R13 | P1 | 45 | 18 | PickOne | Custom |  | Custom | NotApplicable | No | Ascensus / 3(38) Mesirow | 94% |
| 21 (Full) | R32 | P1 | 110 | 1 | Fixed | Fixed | Model portfolio | NotApplicable | NotApplicable | No | DBCB Fund Account (Fisher) / None | 95% |
| 22 (Full) | R03 | P3 | 4 | 1 | Custom | NotAllowed | Target date series | Fixed | NotApplicable | Yes | Advisor Managed Pooled Employer Plan / 3(38) UBS | 96% |
| 23 (Full) | R34 | P1 | 112 | 1 | Fixed | PickOne | Select individual fund | NotApplicable | Custom | No | DBCB Fund Account (Vanguard Advisor) / 3(38) Focus Partners | 97% |
| 24 (Full) | R58 | P1 | 238 | 2 | Custom | Custom |  | Custom | NotApplicable | Yes | USI Consulting Group, Inc / None | 97% |
| 25 (Full) | R60 | P1 | 278 | 1 | Fixed | Fixed | Target date series | Custom | NotApplicable | Yes | Wealth Enhancement Group Pooled Employer Plan / 3(38) Wealth Enhancement Advisory Services, LLC | 98% |
| 26 (Full) | R28 | P2 | 104 | 1 | Fixed | NotAllowed | Managed account | Fixed | Fixed | No | COUNTRY Core / 3(38) COUNTRY | 99% |
| 27 (Full) | R52 | P2 | 200 | 4 | PickOne | NotAllowed | Managed account | Fixed | NotApplicable | Yes | SaveWise TM Pooled Employer Plan / 3(38) Creative Planning, LLC | 99% |
| 28 (Full) | R16 | P3 | 70 | 5 | Fixed | NotAllowed | Select individual fund | Fixed | Fixed | No | Ascensus / 3(38) Prime Capital Retirement | 100% |

Notes

- Each shape is walked on a Startup. Walk the Transfer (Takeover) variant of the Smoke and Core shapes too. Installation type is set when the investment is created, so it needs its own link.
- This set covers option pairs on the screens. It does not cover the Back, change, Forward moves. Those are in `REGRESSION-NAV-MATRIX.md` and run on top of these shapes.
- Shapes the story touches are added to the tier on top of this set.
