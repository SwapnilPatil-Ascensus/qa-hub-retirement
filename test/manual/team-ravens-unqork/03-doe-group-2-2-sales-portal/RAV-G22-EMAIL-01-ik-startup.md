# RAV-G22-EMAIL-01 — Sales Portal welcome email (IK · Startup)

| Field | Value |
| --- | --- |
| **Suite (local)** | `03-doe-group-2-2-sales-portal` |
| **TFS case id** | _pending_ |
| **Automated twin** | none (JS CoPilot reference only) |
| **Atlas** | [FIELDS-IK-DAILY-FEE.md](../../../../knowledge/onboarding-kb/doe/group2.2/FIELDS-IK-DAILY-FEE.md) |
| **Sales Portal QA** | https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74 |
| **Last run** | _not run_ |

## Reference screenshot (lineup context)

![Fund lineup example](../_shared/reference-screens/g2/g22-fund-lineup-reference.png)

## Test data

| Control | Value |
| --- | --- |
| Plan type | **Individual(k)** |
| Partner | **Ascensus** (default) |
| Installation type | **Startup** |
| Action | **Generate welcome email** |

Sign in with team test user (password not in repo).

## Steps

1. **Action:** Open Sales Portal QA; sign in if prompted.  
   **Expected:** Plan type, Partner, Installation controls visible.

2. **Action:** Set IK + Ascensus + Startup; generate welcome email.  
   **Expected:** Success confirmation in UI.

3. **Action:** Open Outlook; find generated mail.  
   **Expected:** Subject/body match **IK + Startup** combination (compare prior Template A/B examples in [qa-tester-profile.md](../../../../knowledge/team-ravens/02-doe-product/qa-tester-profile.md)).

4. **Action:** Do not forward mail with tokens to git/SharePoint.

## Pass criteria

Email content matches selected options.