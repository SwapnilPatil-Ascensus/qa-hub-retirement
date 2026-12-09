# Investigation - 875477

**QA reproduction date:** 18 November 2026  
**Environment:** `retsupport-qax.unqork.io` only  
**Scope:** No TFS changes and no PRO access

## Story summary

The hidden field `recordkeepingEffectiveDate` is blank for transfer plans using these Group 1 Balance Forward IK offerings:

- `JPMorganBalFwdIk`
- `AmeripriseBalFwdIk`
- `PershingBalFwdIk`

The expected result is for the field to be populated with today's date in the agreed format/time zone and used by downstream ARK/document logic. The field is not editable in the UI.

## TFS evidence

- Sprint 111 PBI 875477 is Committed and assigned to Himanshu Mishra.
- TFS child tasks:
  - 890358 Analysis: Done
  - 890359 Development: Done
  - 890360 Dev testing: Done
  - 890362 Promotion to QA: Done
  - 890361 QA Testing: In Progress, assigned to Swapnil Patil
  - 892395 ARK QA Testing: In Progress, assigned to Milind Sawde
- 890358 identifies a likely configuration/flow gap: the Recordkeeping Fee Payment Election/funding screen is absent from affected Balance Forward transfer flows, while startup/transfer recordkeeping effective dating appears to be derived from funding data.
- 875477 lists QA plan IDs and recorded missing packet data:
  - JPMorgan QA plan IDs 310031 and 308659
  - Ameriprise QA plan IDs 309735 and 310274
  - Pershing QA plan IDs 310030, 310136, and 309245

## Working comparison

Related story 863453 establishes `recordkeepingEffectiveDate` as the source for:

- Adoption Agreement Amend/Reinstate Date
- ARK Plan -> Rules -> Compliance -> Document Effective Date
- Sybase `Client..PlanInfo.DocRevwEffDate`

The Ascensus Balance Forward working plan has the field populated in the packet. The affected J.P. Morgan, Ameriprise, and Pershing packets show it absent.

## Technical hypothesis

The UI alone may look complete, but the field is likely:

1. initialized by a module or plug-in response;
2. copied from a selected funding/payment recordkeeping date;
3. defaulted before submission for some products; or
4. omitted from the save payload for transfer plans.

The network trace must distinguish these cases. A missing network field, blank field, or field present only in an earlier response will identify the earliest failing step.

## Browser reproduction findings

The full advisor portion of a synthetic transfer was completed in QA for J.P. Morgan, Ameriprise, and Pershing. A synthetic Ascensus Balance Forward transfer was also completed as the control.

| Product | Plan ID | Submission ID | Reproduced result |
| --- | --- | --- | --- |
| J.P. Morgan Balance Forward | `541169` | `6afdbe8ba73ee774132d70ce` | Completed to confirmation; `installationType=Transfer`; `recordkeepingEffectiveDate` absent |
| Ameriprise Balance Forward | `541168` | `6afdbce2b11430916c90d968` | Completed to confirmation; `installationType=Transfer`; `recordkeepingEffectiveDate` absent |
| Pershing Balance Forward | `541170` | `6afdbf1aa73ee774132d720d` | Completed to confirmation; `installationType=Transfer`; `recordkeepingEffectiveDate` absent |
| Ascensus Balance Forward control | `541172` | `6afdbf961eecbef19e01bb83` | Completed to confirmation; `installationType=Transfer`; `recordkeepingEffectiveDate` absent |

## Milind-ready plan and onboarding IDs

These are the four completed advisor submissions that reached the "You're all set!" confirmation. The onboarding and plan IDs are stored in the QA Unqork submission's `rawData`:

| Product | Plan ID | Onboarding ID | Submission ID | Installation type |
| --- | --- | --- | --- | --- |
| J.P. Morgan Balance Forward | `541169` | `cf6ba4d3-30be-47d4-8742-e20a85e19afd` | `6afdbe8ba73ee774132d70ce` | Transfer |
| Ameriprise Balance Forward | `541168` | `54451489-9862-4c8e-929e-fc36bb393052` | `6afdbce2b11430916c90d968` | Transfer |
| Pershing Balance Forward | `541170` | `58036759-0c31-4139-98e1-dc584aea1976` | `6afdbf1aa73ee774132d720d` | Transfer |
| Ascensus Balance Forward control | `541172` | `f68feffa-334f-46a7-bf72-c7181607deac` | `6afdbf961eecbef19e01bb83` | Transfer |

**Update 2026-11-19 (database check, read-only).** Three of the four reached `Final` with 4 documents: J.P. Morgan 541169, Pershing 541170, and the Ascensus control 541172. **Ameriprise 541168 did not.** It is stuck at `OpportunityCreatedInSalesforce` with 0 documents, last updated 2026-11-18 at 9:58 AM. It reached the advisor confirmation screen, but the plan did not finish. Do not hand 541168 to Milind as a finished plan. Ameriprise plans that did finish later are 541355, 541357, 541358, and 541359 (541359 is a transfer). Nothing was recorded about what those later runs showed for `recordkeepingEffectiveDate`. See `Docs/PLAN-LEDGER.md` in the DOE repo root.

The plan ID and onboarding ID can be read from the QA submission API:

```text
/fbu/uapi/modules/6792524815bdae364f7e8f7c/submissions/<submission-id>
```

Fields in the returned `data.rawData`:

- `planId`
- `onboardingId`
- `installationType`
- `planEffectiveDateOriginal`
- `existingPlan`

No separate onboarding ID was taken from email or Outlook. In this environment, it was available immediately in the QA Unqork submission record after plan creation.

The transfer effective date used for the reproduction was `2026-11-16`. The normalized submission payload contained:

- `existingPlan: "yes"`
- `installationType: "Transfer"`
- `planEffectiveDateOriginal: "2026-11-16"`
- `planSequenceNumber: "001"`
- `advisorCompleteDate: "2026-11-18"`
- the sponsor link and completed advisor payload

None of the four completed submission payloads contained a top-level `recordkeepingEffectiveDate` key.

## Field-location conclusion

This reproduction does not prove the hidden field has been computed. It also proves that the field is not populated in the advisor submission payload that is created before sponsor completion.

The story's downstream issue is therefore in the saved-plan/export/ARK chain, not solely in a visible control. The known-working Ascensus control has the same absence in the advisor submission payload, while its downstream packet is known to contain the date. That narrows the defect to product-specific downstream mapping or missing transfer-default configuration after submission.

## What is working

- QA applications open for all four products.
- Advisor firm and sponsor data save correctly.
- The transfer question is recognized and produces `existingPlan=yes`.
- The normalized payload produces `installationType=Transfer`.
- The original effective date and sequence number save in the submission.
- Sponsor links are generated and the advisor flow reaches confirmation.

## What is missing or failing

- `recordkeepingEffectiveDate` is not present in the J.P. Morgan, Ameriprise, or Pershing completed advisor submissions.
- The Ascensus control also does not expose it in the same completed advisor submission, so packet/export/ARK behavior must be compared at the downstream plan record.
- The UI has no visible funding/recordkeeping field from which to infer or repair the value.
- TFS/QA evidence alone does not show whether a later backend process should derive today's date or copy the plan effective date.

## Recommended next technical checks

1. Compare the saved plan/Onboarding API record for J.P. Morgan, Ameriprise, Pershing, and Ascensus after advisor completion.
2. Search network calls and backend transforms for writes to `recordkeepingEffectiveDate`, `planEffectiveDateOriginal`, and `installationType`.
3. Compare product-key mappings for `JPMorganBalFwdIk`, `AmeripriseBalFwdIk`, `PershingBalFwdIk`, and `AscensusBalFwdIk`.
4. Identify whether `recordkeepingEffectiveDate` is expected to equal today's date or the entered original plan effective date for transfer plans.
5. Verify the document/ARK save path because this field feeds the Adoption Agreement and `Client..PlanInfo.DocRevwEffDate`.

## Network investigation plan

For each affected product:

1. Open the QA application URL.
2. Start a new synthetic transfer plan.
3. Preserve the browser Network log and clear it at the start of the flow.
4. Complete a new plan through the funding/payment and submission screens.
5. Capture requests containing:
   - `recordkeepingEffectiveDate`
   - `installationType`
   - `funding`
   - plan save/create/update endpoints
   - ARK/export or packet generation endpoints
6. Record request method, endpoint, status, and whether the field is absent, null, blank, or a valid date.
7. Compare against Ascensus Balance Forward, where the field is known to work.

Do not copy passwords, SSNs, EINs, portal tokens, or real customer identifiers into this repository.

## Evidence files

Store screenshots and JSON/CSV extracts under `evidence/`. Name files with the work item and product:

- `875477-jpmorgan-transfer-network.png`
- `875477-ameriprise-transfer-network.png`
- `875477-pershing-transfer-network.png`
- `875477-ascensusbf-transfer-comparison-network.png`
