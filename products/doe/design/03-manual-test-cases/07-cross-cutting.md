# 07 — Cross-cutting: browsers, accessibility, session, security and resilience

> Area code `XC`. These cases apply to every journey. Run them on one representative offering per group unless a defect suggests otherwise. Supported browser list is Q10 — until answered, treat the latest Chrome and Edge as in scope.

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-XC-001 | Core journey works in Chrome and Edge | P1 | Func | P2 | Guess | Latest Chrome and Edge | 1. Run the landing and start flow in each browser | 1. Same behaviour and layout in both |
| TC-XC-002 | Core journey works in Firefox and Safari | P3 | Func | P4 | Guess | Browsers in the supported list | 1. Run landing and start flow | 1. Same behaviour, or deviations are documented |
| TC-XC-003 | Responsive layout at tablet and phone widths | P3 | Func | P3 | Guess | Browser at 768 and 390 pixel widths | 1. Walk landing, start and Firm Information | 1. No overlapping, clipped or unusable controls |
| TC-XC-004 | Keyboard-only navigation | P2 | A11y | Man | Guess | Keyboard only | 1. Tab through the landing and start form<br>2. Activate controls with Enter and Space | 1. Logical focus order with visible focus<br>2. All controls operable |
| TC-XC-005 | Session timeout behaviour | P3 | Func | Man | Guess | Idle session | 1. Stay idle past the timeout<br>2. Continue | 2. Clear message and no data loss where designed |
| TC-XC-006 | Refresh on every advisor screen | P2 | Func | P3 | Doc | Mid flow | 1. Refresh on each screen in turn | 1. Consistent state; no corrupted data (known issue about validations firing after refresh) |
| TC-XC-007 | Browser Back and Forward on every screen | P2 | Func | P3 | Doc | Mid flow | 1. Use browser Back and Forward on each screen | 1. User stays on a valid screen with data intact |
| TC-XC-008 | Required-field message wording is consistent | P3 | Content | P2 | Guess | Several screens | 1. Trigger required messages on different screens | 1. Wording and style are consistent |
| TC-XC-009 | Script and markup characters are rendered inert | P1 | Sec | P2 | Guess | Any text field | 1. Enter a value containing a script tag and markup characters<br>2. Continue and view the value on later screens and documents | 2. No script runs; text is shown escaped or rejected |
| TC-XC-010 | Maximum field lengths | P3 | Neg | P3 | Guess | Text fields | 1. Enter very long values in each text field | 1. Over-limit input is rejected or truncated consistently |
| TC-XC-011 | Spelling and grammar check of all screens | P3 | Content | Man | Guess | Walkthrough | 1. Review all text on each screen | 1. No spelling or grammar errors |
| TC-XC-012 | Legal and fee disclosures are consistent | P1 | Content | P2 | Doc | Landing page and documents | 1. Compare fee and disclosure text on the landing page with the documents | 1. Values and wording are consistent |
| TC-XC-013 | Page load time within budget | P3 | Func | P3 | Guess | Normal QA conditions | 1. Measure time to interactive on landing and Firm Information | 1. Within the agreed budget |
| TC-XC-014 | Friendly message when an API call fails | P2 | Neg | P3 | Guess | Ability to block or fail a call in the browser tooling | 1. Fail the lookup call during start<br>2. Observe the screen | 2. A friendly error with a way to continue or retry; no raw error |
| TC-XC-015 | Concurrent sessions for the same onboarding | P3 | Func | Man | Guess | Two browsers | 1. Open the same sponsor link in two browsers<br>2. Edit in both | 2. Behaviour is defined and no data corruption occurs |
| TC-XC-016 | No failed network calls on the happy path | P2 | Func | P2 | Guess | Browser developer tools or the framework network log | 1. Walk the advisor flow | 1. No unexpected 4xx or 5xx responses and no console errors |
| TC-XC-017 | Time zone independence | P1 | Reg | P2 | Doc | Browser set to Pacific and to UTC | 1. Enter dates<br>2. Compare displayed and saved values | 2. No one-day shift |
| TC-XC-018 | Unicode and emoji input | P3 | Neg | P3 | Guess | Text fields | 1. Enter accented characters and an emoji | 1. Accepted or rejected with a clear message; never corrupted silently |
| TC-XC-019 | Print or save of documents | P4 | Func | Man | Guess | Document review | 1. Download or print a document | 1. Document renders correctly |
| TC-XC-020 | Changing the onboarding identifier in the URL | P1 | Sec | P2 | Guess | Active onboarding in the browser | 1. Alter identifiers in the address<br>2. Load the page | 2. No other onboarding data is exposed |
| TC-XC-021 | Debug and preview features absent for real users | P2 | Sec | Man | Doc | Production-like configuration only (do not use PRO) | 1. Review the release checklist for debug fields and the preview bar | 1. Release confirms they are hidden for real users |
| TC-XC-022 | Automated accessibility scan on key screens | P3 | A11y | P4 | Guess | Each key screen | 1. Run the scan | 1. No critical or serious violations |
| TC-XC-023 | Color contrast and text resize | P3 | A11y | Man | Guess | Browser zoom 200 percent | 1. Zoom to 200 percent<br>2. Review each screen | 2. Content remains readable and usable |
| TC-XC-024 | Screen reader labels on form controls | P3 | A11y | Man | Guess | Screen reader | 1. Move through the start form | 1. Each control has a meaningful accessible name |
| TC-XC-025 | Network offline during a step | P4 | Neg | Man | Guess | Network disabled temporarily | 1. Disable the network<br>2. Click Continue | 2. A clear message appears and data is not lost |
