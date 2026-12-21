# RAV-IST-LINK-01 — Create CC23 Custom investment link (Swagger)

| Field | Value |
| --- | --- |
| **Suite (local)** | `04-ist-advisor-app` |
| **Suite (TFS)** | `04 IST — Create investment link` |
| **Priority** | P0 setup |
| **Environment** | QA only |
| **Downstream** | Use the link in RAV-IST-C23-01, C23-02, FAV-01, REV-01 |

## Links (QA)

| Item | URL |
| --- | --- |
| Onboarding API Swagger | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| POST investments | `POST https://internal-api-qa.ascensus.com/onboarding/api/investments` |
| GET investment (portal link) | `GET https://internal-api-qa.ascensus.com/onboarding/api/investments/{investmentId}` |
| IST Unqork (manual URL pattern) | `https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus#/workflow/ist/loadingpage?investmentId={guid}&userRole=Advisor` |

From the Ascensus network Swagger usually needs no Authorization header. If you get 401/403, stop and ask.

## Sample payload (CC23 Startup, Custom experiences)

Replace proposal id every run (12 digits, e.g. `yyMMddHHmmss`). Match `businessName` to the proposal id for search.

```json
{
  "businessName": "QA RAV C23 261218140001",
  "salesProposalId": "261218140001",
  "productName": "Ascensus",
  "planType": "401(k)",
  "installationType": "Startup",
  "estimatedAssets": 500000,
  "channel": "Advisor Sold",
  "advisorCompensationModel": "Fee Based",
  "fiduciaryServiceType": "None",
  "fiduciaryServiceProvider": null,
  "managedAccountProvider": "None",
  "advisorFirstName": "Swapnil",
  "advisorLastName": "Patil",
  "advisorEmailAddress": "swapnil.patil@ascensus.com"
}
```

After GET, expect `commandCenterCode` **23** and experiences **Custom** (fund list, models, plan default, FFR/AFCA).

## Preconditions

- VPN/corporate network as required.
- Do not store `portalLink` or `token=` in repo, screenshots, or TFS attachments.

## Steps

1. Action: Open Swagger QA and expand POST /onboarding/api/investments. Click Try it out.  
   Expected: Request body editor is ready.

2. Action: Paste the sample payload with a new `salesProposalId` and matching `businessName`. Execute.  
   Expected: HTTP 200 or 201; response body contains `investmentId` (GUID).

3. Action: Open GET /onboarding/api/investments/{id}. Try it out; paste `investmentId`. Execute.  
   Expected: `commandCenterCode` is 23; `installationType` Startup; status In Progress.

4. Action: In GET response locate `data.portalLink` (or build Unqork URL with `investmentId` and `userRole=Advisor`). Open in private window.  
   Expected: IST loading page then Let's get started; business name matches payload.

5. Action: Stop after landing loads. Do not complete the wizard in this case (wizard cases are separate).  
   Expected: Link is valid for downstream IST cases.

## Pass criteria

New investment created; GET confirms CC23; advisor landing opens without error.

## Reference screenshot

Attach in TFS if helpful: `team-ravens-unqork/_shared/reference-screens/ist/ist-cc23-landing-reference.png` (QA Hub local).