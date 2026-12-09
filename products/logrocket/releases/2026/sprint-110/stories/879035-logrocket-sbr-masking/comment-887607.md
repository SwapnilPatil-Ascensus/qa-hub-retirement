# Draft comment — 887607

Not posted. Parent 879035 stays open.

## Summary

Reviewed eight tester-provided screenshots described as Group 2 BAML LogRocket replay captures. This is a preliminary screenshot-only review, not a full matched replay: no session ID/time was supplied, and the images do not establish that every visible field was typed or selected. TC-887607-001 and TC-887607-002 remain Not run.

## Observations

- The app's OTP sign-in/resend screens mask most of the phone destination but display a suffix. The screenshots are included unchanged. Please confirm whether this is an approved disclosure.
- Owner and spouse read-only names are visible in headings. Please confirm whether these should also be masked in replay.
- Birth-date and business-establishment-date inputs show Lorem-style placeholders with the date picker open; the actual entered date is not readable in the screenshots. Please confirm whether picker state/selected dates are masked.
- The OTP entry cells show letter placeholders, not a numeric code. No OTP is included in the report.
- A future-date validation message is visible. Please confirm whether validation messages are expected to remain visible.
- Personal email appears as a placeholder in one frame and blank in another. The blank frame's typed-state is unknown. A visible email domain was reported, but is not established in the supplied screenshots.
- Fund-lineup names/tickers are readable and appear to be static plan data; please confirm their expected treatment. Blank striped dropdown/address fields cannot be called masked unless a prior selection/entry is confirmed.

See [Group-2-LogRocket-privacy-check.html](Group-2-LogRocket-privacy-check.html) and the original screenshots in `evidence\group-2-baml\replay-review-2026-11-17\`. No numeric OTP, token, SSN value, or account number is transcribed in the report text.
