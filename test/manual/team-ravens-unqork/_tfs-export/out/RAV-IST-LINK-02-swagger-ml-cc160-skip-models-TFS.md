# RAV-IST-LINK-02 — Create ML Merrill Lynch link — CC160 skip models (Swagger)

| Field | Value |
| --- | --- |
| **Suite (TFS)** | `04 IST — Create investment link` |
| **Command center** | **160** — Product ML · 3(21) · Merrill Lynch · skipModelsCustomML |
| **Use** | ML Review stories (models hidden on Startup; Transfer under $1M) |

## Links (QA)

| Item | URL |
| --- | --- |
| Swagger | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| Command center options (sanity) | `GET .../investments/commandcenter/options` |

## Sample payload — Startup $500k (models question should not appear)

```json
{
  "businessName": "QA RAV ML-S1 261218140002",
  "salesProposalId": "261218140002",
  "productName": "ML",
  "planType": null,
  "installationType": "Startup",
  "estimatedAssets": 500000,
  "channel": "Advisor Sold",
  "advisorCompensationModel": "Fee Based",
  "fiduciaryServiceType": "3(21)",
  "fiduciaryServiceProvider": "Merrill Lynch",
  "managedAccountProvider": null,
  "advisorFirstName": "Swapnil",
  "advisorLastName": "Patil",
  "advisorEmailAddress": "swapnil.patil@ascensus.com"
}
```

## Optional — Transfer under $1M (same skip)

Set `installationType` to `Transfer`, `planType` to `401(k)`, `estimatedAssets` to `500000`. Transfer at $1,000,000+ should show the models question (different shape).

## Preconditions

- New `salesProposalId` every time (API allows duplicates; do not reuse).
- Do not paste `portalLink` into git or TFS.

## Steps

1. Action: POST the Startup payload via Swagger (Try it out → Execute).  
   Expected: `investmentId` returned.

2. Action: GET the investment by id.  
   Expected: `commandCenterCode` **160**; `fiduciaryServiceProvider` Merrill Lynch; `estimatedAssets` 500000.

3. Action: Open portal link in a private browser. Proceed through fund lineup (VFIAX, VTSAX, VBTLX).  
   Expected: After lineup, flow skips “Do you want to include model portfolios?” and goes to Plan Default (ML skip path).

4. Action: Stop before Submit on Review unless a linked story requires Review checks.  
   Expected: Behavior matches CC160 skip-models rules for Startup.

## Pass criteria

CC160 confirmed on GET; models question not shown on Startup path after fund lineup.
