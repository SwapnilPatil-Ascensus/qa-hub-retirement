# RAV-G2-BAML-IK-01 — BAML Individual(k) portal landing

| Field | Value |
| --- | --- |
| **Suite (local)** | `02-doe-group-2` |
| **TFS case id** | _pending_ |
| **Priority** | P0 |
| **Automated twin** | `BamlPortalLinkTests.cs`, `BamlDoeExperienceTests.cs` |
| **Field atlas** | [FIELDS-BAML-IK.md](../../../../knowledge/onboarding-kb/doe/group2/FIELDS-BAML-IK.md) |
| **Portal URL** | https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=ik |
| **Last run** | _not run_ |

## Reference

[_shared/QA-LINKS.md](../_shared/QA-LINKS.md)

## Expected fees (landing)

| Fee | Amount |
| --- | --- |
| Setup | $0 |
| Quarterly | $67.50 |

## Steps

1. **Action:** Open BAML IK portal URL (QA).  
   **Expected:** Brief secure-qa redirect (“Hang tight”); may flash error heading in markup — then Unqork BAML **sign-in/landing** with Merrill branding.

2. **Action:** Confirm `plandesigntype=ik` / Individual(k) context.  
   **Expected:** IK fees ($0 setup, $67.50 quarterly) on landing or next screen.

3. **Action:** **Stop** before phone OTP unless doing full disposable flow.

## Pass criteria

QA Merrill IK landing reachable with correct fee shape.