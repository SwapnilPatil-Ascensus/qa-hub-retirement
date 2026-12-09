# Links and criteria — 902978

QA only. No portal token is stored here.

## Why this row

The defect is on **Create model portfolios**, which needs **Custom** model experience. Command center **23** (Ascensus, Advisor Sold, Fee Based, fiduciary None) is the usual Custom path: favorite or blank fund list, then create / edit models.

Command center **288** (Mercer Fixed) is only for AC5 regression of Fixed Review totals from story 901542. It cannot exercise typing on Create model portfolios.

## Discovery walk

| Field | Value |
| --- | --- |
| Business (on screen) | Swapnil Review Models Test 1207001 |
| Screen | Create model portfolios |
| Found | 2026-12-07 / documented 2026-12-08 |
| Token | Not stored |

## Criteria

| Id | Must |
| --- | --- |
| AC1 | Typing stops at two decimals |
| AC2 | `20`, `20.1`, `20.12` accepted |
| AC3 | Longer entry / paste never keeps more than two decimals; prefer hard stop |
| AC4 | Totals use two-decimal values; continue still requires 100% |
| AC5 | Mercer Fixed Review Growth still green 100% |

## Out of scope

- Changing the 100% column-total continue rule
- Fixed read-only Mercer grid data entry
- Production checkout until QA signs off
