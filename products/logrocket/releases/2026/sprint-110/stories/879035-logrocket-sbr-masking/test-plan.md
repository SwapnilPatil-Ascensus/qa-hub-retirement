# Test plan — 879035 masking pass

Environment: QA only. DOE is opened from `doe-qa-automation`. The replay is watched in LogRocket project `smallbusinessonboarding-qa`.

## Objective

Decide whether Group 1 and Group 2 sessions hide what the user typed. A developer gets a note when a field is cleartext or empty.

## In scope

| Task | What is verified |
| --- | --- |
| 887606 | Two Group 1 partners, bare-minimum path through submit, then replay |
| 887607 | One Group 2 path, same check |

## Out of scope

- Task 887608, Group 2.2 and the Sales Portal.
- PRO, and the DEV Unqork host.
- Every page in the parent story. This pass samples the golden path.
- Closing story 879035. Too many other child tasks are still open.

## Pass for a field

The replay shows a mask or a placeholder, and the typed value is not readable.

## Fail for a field

The replay shows the value that was typed. Record the screen and the field type. Do not record the value.

## Empty

The replay shows nothing in a field that was typed. Record the screen and the field type. That is a note for the developers, same as a fail, because the recording did not keep the field.

## Evidence

Write the session time and the LogRocket session id in the case. Crop any address bar that shows a token. Do not save a screenshot that shows a readable SSN or account number. Describe it instead.
