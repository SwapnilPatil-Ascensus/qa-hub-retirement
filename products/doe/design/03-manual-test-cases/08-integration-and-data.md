# 08 — Integration and saved-data verification

> Area code `INT`. These are the cases the automation framework turns into **submitted-vs-saved** checks ([04-submitted-vs-saved-validation](../01-architecture/04-submitted-vs-saved-validation.md)). Manually, a tester compares UI values with the plan data visible on the internal dashboard plan modal or via the Swagger read endpoints (QA). Read endpoint routes are Q1. High-value test ideas come from the Archers/White risk pages `[Doc: Key-Considerations…, 05-test-strategy-and-coverage]`.

## A. Saved data

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-INT-001 | Advisor data saved as entered | P1 | Int | P1 | Doc | Completed advisor flow for an offering | 1. Note all entered advisor values<br>2. Read the saved advisor data | 2. Each entered value is present and equal after documented normalisation |
| TC-INT-002 | Sponsor data saved as entered | P1 | Int | P2 | Doc | Completed sponsor flow | 1. Note all entered sponsor and participant values<br>2. Read the saved sponsor data | 2. Each entered value is present and equal after documented normalisation |
| TC-INT-003 | Required properties exist in the right blob for every offering | P1 | Int | P1 | Doc | One onboarding per offering key | 1. Read advisor and sponsor data<br>2. Check the required property list for the offering | 2. planName, businessNameDisplay and planEffectiveDateNew exist in the expected data set and are not empty; sponsor data exists for every offering |
| TC-INT-004 | Sensitive values are masked in saved data | P1 | Sec | P1 | Doc | Completed sponsor flow with SSN and bank values | 1. Read the saved data | 1. SSN shows only the last four digits and bank values are masked |
| TC-INT-005 | Date fields keep the entered day | P1 | Int | P1 | Doc | Dates entered on several screens | 1. Compare entered dates with saved dates | 1. Same calendar day regardless of stored format; no time zone shift |
| TC-INT-006 | Optional unused elements do not break the data | P3 | Int | P2 | Doc | Onboarding with no successor administrator | 1. Read the saved data | 1. Placeholder values for unused optional elements are tolerated and do not appear as real data downstream |
| TC-INT-007 | Fund list saved correctly | P1 | Int | P1 | Doc | Onboarding with several funds and a default | 1. Compare entered funds and default with saved funds | 1. Same funds; exactly one default at 100 percent; no duplicates |
| TC-INT-016 | Plan defaults for individual(k) | P1 | Int | P2 | Doc | Individual(k) onboarding | 1. Read saved plan eligibility defaults | 1. Age requirement 21 and service requirement 12 regardless of the values entered |
| TC-INT-017 | Boolean strictness for automatic funding | P2 | Int | P2 | Doc | Onboarding with automatic funding yes and no | 1. Read the saved election | 1. Saved as a true or false value rather than text such as Yes or No; when true the related trade and ACH settings follow |
| TC-INT-018 | Fee-based plans include the administrative fee credit participant | P2 | Int | Spike | Doc | Fee-based Individual(k) onboarding | 1. Read the participants downstream | 1. The synthetic ADMINISTRATIVE FEE CREDIT ACCOUNT participant exists as required |
| TC-INT-019 | Offering-specific defaults | P2 | Int | Spike | Doc | One onboarding for BAML and one for another offering | 1. Read the saved plan settings | 1. BAML shows directed trustee with Ascensus Trust Company; other offerings show the discretionary or custodian defaults |

## B. Workflow and plan setup

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-INT-010 | Workflow completes after sponsor signing | P1 | Int | P2 | Doc | Completed signing | 1. Poll the workflow status | 1. Workflow reaches the final completed state without failed steps within the agreed time |
| TC-INT-011 | Plan setup steps one to five succeed | P1 | Int | P3 | Doc | Completed onboarding | 1. Check the Plan Setup dashboard | 1. All steps show success for the plan |
| TC-INT-012 | Plan ID created at the expected point | P2 | Int | Spike | Doc | Offering that creates the plan after advisor OTP | 1. Check plan existence before and after OTP | 1. Plan ID appears after the step defined for the offering |
| TC-INT-013 | Failure path with PAS forced to fail | P2 | Int | P3 | Doc | Separate run with the mock set to forced failure | 1. Complete the flow | 1. Workflow shows a failed state, dashboard reflects it and the user sees the designed message |
| TC-INT-014 | Repeated plan setup does not duplicate default funds | P2 | Int | P3 | Doc | Plan setup run twice | 1. Read plan funds | 1. One default fund at 100 percent, not two |
| TC-INT-015 | Setup date format handling | P2 | Int | P2 | Doc | Dates passed to setup | 1. Check dates received by plan setup | 1. Plain date forms are accepted; a Z-suffixed timestamp does not shift the day |

## C. Documents

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-INT-020 | Expected document package per offering | P1 | Int | P3 | Doc | Completed onboarding | 1. List the generated documents<br>2. Compare with the expected package for the offering and plan options | 2. Required documents are present and conditional documents appear only when their option applies |
| TC-INT-021 | Conditional documents follow plan options | P2 | Int | P3 | Doc | Onboardings with different safe harbor, automatic enrollment, match and profit-sharing options | 1. List the documents for each | 1. Each option brings the matching documents |
| TC-INT-022 | Documents stored in the document system | P1 | Int | Spike | Doc | Completed signing | 1. Look up the documents for the plan | 1. Signed documents are present and linked from the work item |
| TC-INT-023 | Document replication job | P3 | Int | Man | Doc | Replication job scheduled | 1. Check the replicated documents after the job runs | 1. Documents appear in the destination as designed |

## D. Downstream systems and email

| ID | Title | Pri | Type | Auto | Src | Preconditions | Steps | Expected |
|----|-------|-----|------|------|-----|---------------|-------|----------|
| TC-INT-030 | Work item created with the correct lines of business | P1 | Int | Spike | Doc | Completed onboarding | 1. Check the Chorus work item | 1. Work item exists with the line-of-business mapping for the product |
| TC-INT-031 | Salesforce records created | P2 | Int | Spike | Doc | Completed onboarding | 1. Check account, contact and opportunity | 1. Records exist with the advisor, dealer CRD and sponsor details; default accounts are used when there is no advisor |
| TC-INT-032 | Advisor and sponsor completion emails | P1 | Int | P3 | Doc | Mailbox available | 1. Complete the flow<br>2. Check mailboxes | 2. Advisor completed, sponsor completed with signed copy and setup complete emails arrive with correct content |
| TC-INT-033 | Expiration reminder and last-chance emails | P3 | Int | Man | Doc | Onboarding approaching expiry | 1. Let the schedule run or trigger the job | 1. Reminder and last-chance emails are sent at the defined times |
| TC-INT-034 | Duplicate EIN follow-up notification | P2 | Int | P3 | Doc | Duplicate EIN created | 1. Check notifications | 1. The designated team is notified and the item appears under Follow up |
| TC-INT-035 | Dashboard data agrees with saved data | P2 | Int | P3 | Guess | Several onboardings in different states | 1. Compare dashboard counts and details with API data | 1. Counts and status agree |
| TC-INT-036 | Idempotent resubmission | P2 | Int | P3 | Guess | Onboarding at confirmation | 1. Reload or resubmit the final action | 1. No duplicate onboarding, documents or emails |
| TC-INT-037 | Correlation identifiers exist for every submission | P3 | Int | P2 | Guess | Completed onboarding | 1. Check the API response headers and logs | 1. A correlation identifier is present and searchable in the logs |
