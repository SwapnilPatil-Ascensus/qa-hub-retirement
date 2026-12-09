# {{RELEASE}}: regression checklist

List from `Docs/REGRESSION-SCREENS.md`. Walk only what the change can touch. Compare each to the baseline image and to Figma. Mark a row Pass only if you looked.

Build / date checked:

| Screen | Walked? | Result (Pass / Fail / Not run) | Compared with baseline | Compared with Figma | Evidence file | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Landing | | | | | | |
| Investment lineup setup | | | | | | |
| Fund lineup | | | | | | |
| Models question | | | | | | |
| Create model portfolios | | | | | | |
| Plan default | | | | | | |
| Plan election | | | | | | |
| Save favorite | | | | | | |
| Review the plan (all cards) | | | | | | |
| Download a copy (PDF) | | | | | | |
| Favorites screens | | | | | | |

## Per-screen pass

- [ ] Loads, no error
- [ ] Header text and style as baseline and Figma
- [ ] Tables: header visible, no clipping, no resize bar, no overflow
- [ ] Buttons work (Back, Save and continue, Edit, Download a copy)
- [ ] Edit from Review returns and comes back
- [ ] Values entered are unchanged on Review and in the PDF
- [ ] Checked at 1400 px and at a narrow width
- [ ] Back, change an earlier answer (model set, fund, default), Save and continue, Review again: tables still filled, model names right (not "None")

## Review combos (Review-screen stories: walk the shapes, not one plan)

Source: `Docs/scenarios/combos/REVIEW-COMBOS.md` (QA Hub: IST, Review combos). P1 first. Update `notes.json` after.

| Combo key | CC | Models | First pass | Back + change + Review | PDF | Result | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R07 | 23 | Custom | | | | | |
| R11 | 42 | PickOne | | | | | known bug 2026-11-20 |
| R30 | 107 | PickOne | | | | | |
| R46 | 161 | Custom (ML) | | | | | |
| R27 | 97 | Fixed | | | | | |
| R05 | 41 | Fixed | | | | | |
| R50 | 189 | Hybrid QDIA | | | | | |

## Anything that changed that was not in the story

-
