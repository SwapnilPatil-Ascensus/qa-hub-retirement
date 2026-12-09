# 893804 — payloads, Swagger links and screen-by-screen steps

Story: IST — Hide Models Portfolio Edit on Review Screen when ML skips Models (task 894170).
Tested in QA on 2026-11-19 and 2026-11-20. Result: Pass. Nothing submitted. No TFS update.

This page is for anyone who needs to create the test links and run the check again, in QA or in Prod.

## 1. Swagger and API links

| Environment | What | Link |
| --- | --- | --- |
| QA | Swagger (Onboarding.Api) | https://internal-api-qa.ascensus.com/onboarding/api/swagger/index.html |
| QA | Create an investment | `POST https://internal-api-qa.ascensus.com/onboarding/api/investments` |
| QA | Read it back, gives `data.portalLink` | `GET https://internal-api-qa.ascensus.com/onboarding/api/investments/{investmentId}` |
| QA | IST app the portal link lands in | https://retsupport-qax.unqork.io/app/ist?style=ist-ascensus |
| QA | Command Center options (health check) | `GET https://internal-api-qa.ascensus.com/onboarding/api/investments/commandcenter/options` |
| Prod | Swagger, create and read | **Not documented.** We do not have the Prod host in any file and did not open Prod. Ask Aashay Bhargava, Himanshu Mishra or Erik Youdal for the Prod onboarding API base and Prod Swagger link, then write them here. |

QA needs no Authorization header from the Ascensus network (checked 2026-11-13 and again 2026-11-20). If a call returns 401 or 403, stop and ask. Do not copy cookies or tokens.

The local IST Studio (http://localhost:5088) is not enough for this story. It does not send `estimatedAssets`.

## 2. What drives the story

Command Center row 160 (ML, 3(21), Merrill Lynch, "ML -FAS") has the flag `skipModelsCustomML = yes`.

| Installation | Estimated assets | Models question on the flow | Edit on Model Portfolios (Review) |
| --- | --- | --- | --- |
| Startup | any | not shown | hidden |
| Takeover (API value `Transfer`) | under 1,000,000 | not shown | hidden |
| Takeover | 1,000,000 or more | shown | shown |
| CC 23 (Ascensus, not an ML skip row) | any | shown | shown |

Exactly 1,000,000 on a Takeover shows models (QA, observation O-4). Erik has not said whether that is intended.

## 3. Payloads (JSON)

Rules for every payload:

- `salesProposalId` must be new every time. Use 12 digits, for example `yyMMddHHmmss`. The API accepts duplicates, so a reused id gives two records.
- Put the same id in `businessName` so the record is easy to find.
- `planType` is required for a Takeover. Without it QA returns `500 No Gateway Result Found` at Non-Liquid Assets.
- `estimatedAssets` is a number, not text.
- Use only the advisor name and email below. Do not put a real SSN, password or token in a payload.

### 3.1 Template (CC 160, ML skip row)

```json
{
  "businessName": "QA 893804 <case> <proposalId>",
  "salesProposalId": "<12 digit unique id>",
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

### 3.2 S1 — Startup, 500,000 (expect: models hidden)

```json
{
  "businessName": "QA 893804 S1 261120100001",
  "salesProposalId": "261120100001",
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

### 3.3 S2 — Startup, 2,000,000 (expect: models hidden)

```json
{
  "businessName": "QA 893804 S2 261120100002",
  "salesProposalId": "261120100002",
  "productName": "ML",
  "planType": null,
  "installationType": "Startup",
  "estimatedAssets": 2000000,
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

### 3.4 S3 — Takeover, 500,000 (expect: models hidden)

```json
{
  "businessName": "QA 893804 S3 261120100003",
  "salesProposalId": "261120100003",
  "productName": "ML",
  "planType": "401(k)",
  "installationType": "Transfer",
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

### 3.5 S4 — Takeover, 2,000,000, answer No (expect: models question shown, Edit shown)

```json
{
  "businessName": "QA 893804 S4 261120100004",
  "salesProposalId": "261120100004",
  "productName": "ML",
  "planType": "401(k)",
  "installationType": "Transfer",
  "estimatedAssets": 2000000,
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

### 3.6 S5 — Takeover, 2,000,000, answer Yes (expect: models screens, Edit shown)

```json
{
  "businessName": "QA 893804 S5 261120100005",
  "salesProposalId": "261120100005",
  "productName": "ML",
  "planType": "401(k)",
  "installationType": "Transfer",
  "estimatedAssets": 2000000,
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

### 3.7 B1 — Takeover, exactly 1,000,000 (boundary)

```json
{
  "businessName": "QA 893804 B1 261120100006",
  "salesProposalId": "261120100006",
  "productName": "ML",
  "planType": "401(k)",
  "installationType": "Transfer",
  "estimatedAssets": 1000000,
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

### 3.8 C23 — baseline, not a skip row (expect: models question shown, Edit shown)

```json
{
  "businessName": "QA 893804 C23 261120100007",
  "salesProposalId": "261120100007",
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

The ids above are examples. Replace them with new ones every time.

## 4. Create the link in Swagger (no script)

1. Open the Swagger link for the environment (section 1).
2. Open `POST /onboarding/api/investments`. Click **Try it out**.
3. Paste one payload from section 3. Click **Execute**.
4. Copy `investmentId` from the response (HTTP 200 or 201).
5. Open `GET /onboarding/api/investments/{id}`. Click **Try it out**. Paste the `investmentId`. Click **Execute**.
6. In the response check `commandCenterCode` is `160` (or `23` for the baseline), and `estimatedAssets` and `installationType` match the payload.
7. Copy `data.portalLink`. That is the test link. It holds a session token, so share it only with the person who will test, and do not put it in a document or a screenshot.

PowerShell alternative, QA: `retest-2026-11-20\New-RetestLinks.ps1` in this folder. It builds S1 to S5, B1 and C23 in one run.

## 5. Test the link, screen by screen

Use a private window or a clean browser profile. Do **not** click Submit on the last screen.

| # | Screen you see | What you do | What to check |
| --- | --- | --- | --- |
| 1 | Loading page, then **Let's get started!** | Click **Let's do it** | Welcome text shows the business name from the payload |
| 2 | **Build a fund lineup** | Type `VFIAX` in the Ticker box, pick the row. Repeat for `VTSAX` and `VBTLX`. Click **Save and continue** | The screen says you need at least 3 funds. "3 funds added" shows |
| 3 | **Do you want to include model portfolios in this plan?** | See the table in section 2 | **Startup, or Takeover under 1,000,000: this screen must NOT appear.** You go straight to Plan Default. **Takeover 1,000,000 or more: it must appear.** Choose **No** (S4) or **Yes** (S5) |
| 3a | Only after **Yes**: **Create model portfolios** | Fill three columns (for example Conservative, Conservative to Moderate, Moderate). Per column the three funds must total 100%, such as 60 / 20 / 20, 40 / 30 / 30, 30 / 35 / 35. Pick a rebalance frequency (Quarterly). **Save and continue** | The three column totals show 100% |
| 4 | **Select the investment default for participants who don't make elections** | Choose **Select individual fund**, pick `VBTLX` in Select default fund. **Save and continue** | A selection is required, so the button will not move on without one |
| 5 | **Select the designated investment** (Forfeiture and AFCA) | Pick `VBTLX` in both lists. **Save and continue** | Both are required |
| 6 | **Do you want to save these fund selections ... to your favorites?** | Choose **No**. **Save and continue** | Nothing is saved as a favorite |
| 7 | **Takeover only:** Non-Liquid Assets | Choose **None of these**. **Save and continue** | A Startup skips this screen |
| 8 | **Takeover only:** Choose transfer method | Choose **Liquidate & re-enroll** in the dropdown. **Save and continue** | A Startup skips this screen |
| 9 | **Review the plan** | Look at the Model Portfolios card. Take a screenshot at the top, then scroll down for a second one | See the expected result below |

Expected result on **Review the plan**:

| Case | Model Portfolios card |
| --- | --- |
| S1, S2, S3 | Shows **Complete**, has **no Edit button** |
| S4, S5, B1, C23 | Shows **Complete**, **has an Edit button** |
| All cases | Fund Lineup, Plan Default and Designated Investment Account(s) keep their Edit buttons. Takeover also shows Transfer Plan Details with Edit |

Pass means the Edit button is hidden exactly in the skip cases (S1, S2, S3) and present in the others. Fail is any Edit button on Model Portfolios in S1, S2 or S3, or a missing Edit in S4, S5, B1 or C23.

## 6. Prod notes

- QA payloads and ids must not be reused in Prod. Make new ones.
- The Prod portal link opens a different Unqork host than `retsupport-qax.unqork.io`. Do not assume the QA address.
- Check that Command Center row 160 exists in Prod and that the Prod code sets `skipModelsCustomML`. If the Prod `commandCenterCode` is not 160, a Startup would show models and the check would not apply.
- Prod records are real records. Use a name that makes it clear it is a test (`QA 893804 ...`) and send the plan ids, offering and type to Operations for clean-up, as for the other Prod test plans.
- Do not Submit. Stop on Review.
- The simplest Prod check is S1 (Startup, 500,000) and S3 (Takeover, 500,000). Add S4 (Takeover, 2,000,000, No) to show Edit stays when models are offered.

## 7. Evidence from the QA retest (2026-11-20)

Screenshots are in `evidence/16` to `evidence/24`. The Word summary with them is `893804-qa-summary.docx`. LogRocket session today: `6-01a1f953-4988-7373-b29f-364b7f6cb4fe` in project `smallbusinessonboarding-qa`.

