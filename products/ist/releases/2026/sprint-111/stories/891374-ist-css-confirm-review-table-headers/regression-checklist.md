# 891374 and 890148: regression checklist

Screens from `Docs/REGRESSION-SCREENS.md`. Only M1 (CC 23) was walked on 2026-11-20, in a QA build where the header change was reverted. No Figma image is available yet.

| Screen | Walked? | Result | Compared with baseline | Compared with Figma | Evidence | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Landing | Yes | Not checked in detail | No baseline yet | No | none | Passed through |
| Investment lineup setup | Yes | Not checked in detail | No | No | none | |
| Fund lineup | Yes | Six funds added, 6 funds added message | No | No | none | |
| Models question | Yes | Not checked in detail | No | No | none | |
| Create model portfolios | Yes | Grid with 7 columns, totals check works (90% shows until last cell commits) | No | No | `01-create-model-portfolios-grid-qa.png` | |
| Plan default | Yes | Passed through | No | No | none | |
| Plan election | Yes | Passed through | No | No | none | |
| Save favorite | Yes | Passed through | No | No | none | |
| Review the plan (all cards) | Yes | See observations and questions | No | No | `05-review-full-page-all-cards-expanded-qa-m1.png` | Header row hidden in this build |
| Download a copy (PDF) | Swapnil's PDF only | Model tables no header row | No | No | `12-user-download-a-copy.pdf` | I did not download one from M1 |
| Favorites screens | No | Not run | | | | Earlier 891374 work covered headers there |

Re-run this table when the header change is back in QA.
