# Figma: our local source of truth

We cannot edit the shared Figma file (Swapnil has view and comment access). So we keep our own local copy and our own reference images, and compare the build against those. If Figma is missing a change, our copy says so.

## Links and access (checked 2026-11-20)

| What | Link | Access |
| --- | --- | --- |
| IST design file ("IST - FROM SPARK", Onboarding project) | https://www.figma.com/design/zm6zJ9ziHuHbXoF7hhnNx2/IST---FROM-SPARK | Opens. Logged in as swapnil.patil. View and comment only ("Ask to edit" is shown). Edited 1 day before 2026-11-20. |
| Onboarding project (Unqork UI files) | https://www.figma.com/files/1161966669115309139/project/224698536 | Opens. Files listed: IST - FROM SPARK, IC Proj. Tracker, Onboarding.Experience, Group 3 Onboarding, Onboarding Dashboard, Onboarding Workflows, DOE B #1, DOE Builder Project Summary, Group 2 Dashboard. |
| Team page | https://www.figma.com/files/team/1379822331966462643/recents-and-sharing | Same account. Not walked. |
| Frame for the Review/Plan Default area (from the link Swapnil gave) | `node-id=11334-38666` (a "Wizard status bar" in the SmartStart Standalone page) | Opens |
| "Custom" frame (models flow), 81,406 x 5,261 px | `node-id=11235-16136` | Opens |

Nothing was changed in Figma. Actions taken: opened, selected frames, menu File > Save local copy.

## What is saved locally

| File | What it is |
| --- | --- |
| `Docs\figma\IST-FROM-SPARK-SmartStart-Standalone-partial-2026-11-20.fig` | Figma's "Save partial file" of the page that was open: **SmartStart Standalone - IN PROGRESS** (99,545 x 22,519 canvas, 10.5 MB). It is a zip. Open it in Figma (File > Open local file or drag it into Figma) to browse it offline. |

Limits:

- It is **partial**. The whole file has 42 pages. The browser only offered "Save partial file". The other pages (Updated Designs R4, User Test Prototypes R3, In Progress, Mobile Exploration, and the rest) are not in it.
- The `.fig` is a binary format. We cannot read frames from it in a script. For comparisons we need images of the frames (below).

Pages in the file: Design Lookaround, Page Templates to Use, Wireframes, Prototypes R1, Prototypes R2, In Progress, User Test Prototypes (R3), Updated Designs (R4), SmartStart Standalone - IN PROGRESS, Mobile Exploration - IN PROGRESS, Thumbnail, ARCHIVE, Parking Lot (Future Enhancements), [OLD] R1 SmartStart Standalone, [OLD] R2 SmartStart Standalone, [OLD] Dashboard Exploration, Future Enhancements, SmartStart Standalone Archive.

Top-level frames on the SmartStart Standalone page include: Pre-Selected Target Dates (Build Funds, Plan Defaults, Review Step Questions), Group 2 Dashboard IST Updates, Fund Lineup Template Upload, Transfer Plan Asset Conversion, Future Enhancement, **Custom**, **Limited / Pick One**, **Fixed**, Proposed Update, Modal, User Path.

## How we keep it current

Do this at the start of any IST release or when a story touches a screen:

1. Open the design file. Note the "Edited ..." time. If it is newer than our copy, refresh.
2. Refresh the full file copy: File > Save local copy... (if it says the file is too large, choose Save partial file for each page you need: switch to the page, then save). Save into `Docs\figma\` with the date in the name.
3. For each screen the story touches, export the frame as PNG: select the frame, right panel Export, PNG 2x (or File > Export...). Save into `Docs\figma\frames\<screen>-<date>.png`. If Export is not available, take a zoomed screenshot of the frame.
4. Record each export in `Docs\figma\MANIFEST.md`: frame name, node-id, page, date, file name, what the design shows.
5. Use those images in `figma-comparison.md` for the story.

## Comparing build against design

For each screen in the story and the regression list (`Docs\REGRESSION-SCREENS.md`):

- Layout and order of sections
- Headers: text, weight, color, case, alignment
- Table columns, widths, clipping, scroll
- Buttons and states (Edit, Back, Save and continue, Download a copy)
- Colors, spacing, fonts (Figma has Unqork type styles)
- The Download a copy PDF against the screen

If Figma does not show the change at all (Erik said the header change is not in Figma), write that. Then our local frame image is the reference, plus the rule from the story.

## Open items

- Export the Review screen frames from Figma for Custom, Fixed and Pick One model flows and save them in `Docs\figma\frames\`.
- Save the other 41 pages as partial files if needed, or get edit-free "full file" download from Erik or the designer.
- The Figma REST API (a personal access token) would allow automatic frame export. Swapnil must create the token. It must never be written in a file.

