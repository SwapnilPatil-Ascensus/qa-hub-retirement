# Evidence how-to

The team looks at screenshots after a release. Keep two kinds, every story.

1. **Story shots:** close-up of exactly what the story changes.
2. **Application evidence:** full-page screenshot of each screen you pass through, with every card or accordion expanded, so the whole screen can be read later.

Name files `NN-<screen>-<what-it-shows>-<env>.png`, for example `05-review-full-page-all-cards-expanded-qa-m1.png`. Put them in the story `evidence\` folder. Crop out or avoid `token=` in the address. Do not save a screenshot with a real SSN.

## Full-page screenshot (Cursor browser)

1. Expand every card on the screen (click the chevrons, or run a short script in the page).
2. Measure the page: `document.documentElement.scrollHeight`.
3. Use the browser CDP tool: method `Page.captureScreenshot`, params `{"format":"png","captureBeyondViewport":true,"clip":{"x":0,"y":0,"width":<innerWidth>,"height":<scrollHeight>,"scale":1}}`.
4. The response is large, so it is saved to a file under `%USERPROFILE%\.cursor\browser-logs\`. Convert it:

```powershell
.\scripts\Save-CdpScreenshot.ps1 -ResponseFile "<that json file>" -OutFile ".\releases\...\evidence\05-review-full-page.png"
```

## Wide viewport

IST can show a different layout in a narrow window. For a design comparison use 1400 px wide. In the browser CDP tool send `Emulation.setDeviceMetricsOverride` (`width` 1400, `height` 1000, `deviceScaleFactor` 1, `mobile` false), take the shot, then `Emulation.clearDeviceMetricsOverride`.

## Download a copy (PDF)

On Review, "Download a copy" makes a PDF. Save it in `evidence\`. Compare the PDF to the screen table by table:

- same sections and same order
- same table headers (an extra column such as Morningstar Category is fine)
- same tickers, fund names and percentages
- nothing clipped, nothing overflowing

The PDF comes from Unqork's PDF service (headless Chrome). It is the printed look of the page, so a CSS change can change the PDF.

## Recording

Short video per story. A shot list is in the story folder (see `MODEL-TABLE-HEADERS-TEST.md` for an example). Record at 1400 px wide. Go slowly on each table.

## Index

Fill `evidence-index.md` in the story folder: file, screen, what it proves, link to test case id.
