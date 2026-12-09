# 05 — Group 2.2: Sales Portal and partner products

> Area code `SP`. Group 2.2 covers the **Sales Portal** (internal staff page), advisor-sold and no-advisor flows, Ascensus Essentials (CoPilot rebrand), One Digital 3(38), Vanguard (employer direct and Sales Bridge SSO), American Funds, Raymond James, IST and related items `[Doc: release notes, Additional-changes-for-group-plan-for-Group-2-2.2, Salesforce-CRM-Integration-with-DOE]`. Exact **offering keys** for 2.2 are not in the exported KB (Q13) — fill the `Offering` column during the first walkthrough. Never use PRO links; the Sales Portal in PRO only offers Balance Forward and cannot be tested here.

## A. Sales Portal (internal)

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SP-001 | Sales Portal loads without login | P1 | Smoke | P1 | Seen | QA Sales Portal URL | 1. Open the Sales Portal | 1. Page loads with plan type, partner, installation type and Generate welcome email controls |
| TC-SP-002 | Plan type choices | P1 | Func | P1 | Seen | Sales Portal open | 1. Choose Individual(k)<br>2. Choose Group | 1. Partner list updates for Individual(k)<br>2. Partner list updates for Group |
| TC-SP-003 | Partner dropdown default and options | P2 | Func | P1 | Seen | Sales Portal open | 1. Open the partner dropdown | 1. Default partner is Ascensus and the list contains the partners enabled for the chosen plan type |
| TC-SP-004 | Installation type choices | P1 | Func | P1 | Seen | Sales Portal open | 1. Choose Startup<br>2. Choose Transfer | 1. Startup selected<br>2. Transfer selected and relevant fields are shown |
| TC-SP-005 | Required selections before generating an email | P2 | Neg | P2 | Guess | Sales Portal open | 1. Click Generate welcome email with missing selections | 1. A message indicates the missing selections and no email is generated |
| TC-SP-006 | Generate welcome email content per partner | P1 | Content | P2 | Doc | QA mailbox available | 1. Choose a partner and options<br>2. Generate the welcome email | 2. Email subject, body, branding and links match the partner (approved template) |
| TC-SP-007 | Branding is consistent across Sales Portal, onboarding portal and welcome email | P1 | Content | P2 | Doc | Partner with distinct branding | 1. Generate the welcome email<br>2. Follow the link into the onboarding portal | 2. Logo, colours and names match in all three places |
| TC-SP-008 | Welcome email link opens the correct offering | P1 | Func | P2 | Doc | Generated email | 1. Open the link | 1. Landing page for the chosen offering and installation type opens |
| TC-SP-009 | No duplicate welcome emails | P2 | Int | P3 | Doc | Mailbox available | 1. Generate one welcome email<br>2. Check the mailbox | 2. Exactly one email arrives (earlier duplicate defect) |
| TC-SP-010 | Welcome email for advisor-sold transfer Individual(k) | P2 | Int | P3 | Doc | Advisor-sold transfer offering | 1. Generate the welcome email | 1. Email is sent as expected after suppression removal for this flow |
| TC-SP-011 | Prefilled data for advisor-sold flow | P2 | Func | P3 | Doc | Advisor data entered in the portal | 1. Generate email and open link | 1. Landing page is prefilled with the advisor data from the portal |

## B. Ascensus Essentials rebrand (formerly CoPilot)

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SP-020 | No old CoPilot name appears anywhere | P2 | Content | P1 | Doc | Ascensus Essentials flow | 1. Walk the flow and scan page text and emails for CoPilot and Co-Pilot | 1. No occurrence is found; Ascensus Essentials is used |
| TC-SP-021 | Ascensus Essentials landing content and fees | P1 | Content | P2 | Doc | Ascensus Essentials offering | 1. Open the landing page | 1. Heading and fees match approved copy |
| TC-SP-022 | Model IDs aligned between ShareBuilder and Ascensus Essentials | P2 | Int | P3 | Doc | Simulator purchase with each model | 1. Submit for each model portfolio<br>2. Read the saved model ID | 2. Saved model ID matches the Ascensus Essentials model for the chosen portfolio |

## C. One Digital 3(38), Vanguard, American Funds, Raymond James

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SP-030 | One Digital 3(38) flow reaches confirmation | P1 | Reg | P3 | Doc | One Digital offering | 1. Complete advisor and sponsor flows | 1. Flow completes and the onboarding is created for the One Digital offering |
| TC-SP-031 | One Digital fee-based advisor data captured | P2 | Int | P3 | Doc | Completed One Digital onboarding | 1. Compare entered advisor data with saved data | 1. Values match (see TC-INT-001) |
| TC-SP-032 | Vanguard employer direct landing | P1 | Smoke | P2 | Doc | Vanguard offering | 1. Open the landing page | 1. Landing page loads with Vanguard content |
| TC-SP-033 | Vanguard Roth default | P2 | Func | P2 | Doc | Vanguard employer direct flow | 1. Reach the Roth choice | 1. Roth defaults as defined by the product (regression for earlier defect) |
| TC-SP-034 | Sales Bridge and Vanguard SSO entry | P2 | Func | Spike | Doc | Sales Bridge QA entry and SSO flag on | 1. Enter via the Sales Bridge link | 1. User lands on the correct onboarding or dashboard view without a second login |
| TC-SP-035 | American Funds advisor product landing | P2 | Smoke | P3 | Doc | American Funds offering | 1. Open the landing page | 1. Landing loads with correct branding and fees |
| TC-SP-036 | Raymond James advisor product landing | P2 | Smoke | P3 | Doc | Raymond James offering | 1. Open the landing page | 1. Landing loads with correct branding and fees |
| TC-SP-037 | Balance Forward without advisor | P2 | Func | P3 | Doc | Balance Forward No Advisor offering | 1. Complete the flow | 1. Advisor screens are skipped and default Salesforce account is used (see TC-INT-031) |
| TC-SP-038 | Plan effective date year logic when recordkeeping starts next year | P1 | Reg | P2 | Doc | Effective date in a future year | 1. Complete the flow<br>2. Read the saved effective date | 2. Date has the correct year (regression for wrong-year defect) |
| TC-SP-039 | IST command centre import | P4 | Func | Man | Guess | IST feature enabled | 1. Perform an import as described by the feature owner | 1. Import succeeds; confirm scope with the feature owner |

## D. Group 2.2 dashboard items

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-SP-050 | Group 2.2 onboardings appear on the dashboard | P2 | Func | P3 | Doc | An onboarding created in 2.2 | 1. Open the internal dashboard | 1. The plan is listed under the right tab with the correct partner |
| TC-SP-051 | Sales Bridge dashboard tab visibility follows the flag | P3 | Func | P3 | Doc | Flag for Sales Bridge dashboard | 1. Toggle the flag in QA<br>2. Reload the dashboard | 2. Tab visible when on and hidden when off |
