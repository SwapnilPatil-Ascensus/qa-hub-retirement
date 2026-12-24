# Test cases — 887568

| ID | Title | Steps (short) | Expected | Result |
| --- | --- | --- | --- | --- |
| TC-887568-001 | G1 Get alert configured | Walk A3 | Alert name + path + DigitalOnboarding recipient on dashboard | NR |
| TC-887568-002 | G1 Save alert configured | Walk A3 | Same for SaveOnboarding | NR |
| TC-887568-003 | G2 Get/Save configured | Walk A4 | Two alerts present | NR |
| TC-887568-004 | G2.2 Get/Save configured | Walk A4 | Two alerts present | NR |
| TC-887568-005 | Get 4xx triggers Alert | Walk B1 | Alert status + Last Triggered | NR |
| TC-887568-006 | Save 4xx/5xx triggers Alert | Walk B2 | Alert status + Last Triggered | NR |
| TC-887568-007 | Triggered email | Walk C1 | Mail to DigitalOnboarding@ascensus.com | NR |
| TC-887568-008 | Recovered email (if applicable) | Walk C3 | Recovered mail after success | NR |
| TC-887568-009 | Configuration matrix documented | Matrix file + report tab | All in-scope endpoints listed | NR |
| TC-887568-010 | DocuSign alerts not in scope | Verify no AC on DocuSign API | N/A — reference `.msg` only | N/A |

Update **Result** after `run-log.md` walk. **NR** = not run until dashboard + mail evidence captured.