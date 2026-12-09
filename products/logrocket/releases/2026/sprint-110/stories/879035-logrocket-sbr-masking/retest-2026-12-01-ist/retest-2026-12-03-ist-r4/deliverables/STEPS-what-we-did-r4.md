# Steps - what we did (r4, 2026-12-03)

1. Read STATE-OF-WORK.md; QA project smallbusinessonboarding-qa only.
2. Made 14 fresh links with `ISTAppAutomation\scripts\New-ScenarioLinks.ps1` (set A to walk, set B spare): C23, M7, M8, H189, M2, S1, B1. All Command Center codes matched.
3. Walked set A in the tester's Edge window (this pass started before the Cursor browser SSO worked): first page, flow pages, Review, expand all accordions, footer. Download a copy clicked on B1, C23, M7, M8. No Submit on any shape.
4. LogRocket (Cursor browser, no sign-in prompt): opened session 6-01a23bf6-c5e4-79de-9af0-93a08e4b8ef5, seeked to each walk (per-tab views), captured first page (advisor name) and Review for every shape.
5. Result: advisor name on first page = hatched in LogRocket for all 7 shapes; Review = hatched for all 7.
6. Tried to repeat the Network request-body check: Network tab has no rows, not verifiable.
7. After the tester said SSO was fixed, opened spare S1 link in the Cursor browser: first page loads.
8. Documentation: this pack. TFS not touched.
