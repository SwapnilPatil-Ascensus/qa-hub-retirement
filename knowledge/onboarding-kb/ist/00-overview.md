# IST overview

IST is the advisor tool that builds the investment lineup for a plan: funds, models, plan default (QDIA), forfeiture / AFCA, then Review and Download a copy.

```mermaid
flowchart LR
  A[Command center row] --> B[Create investment on QA API]
  B --> C[Portal link token]
  C --> D[Unqork IST screens]
  D --> E[Review + PDF]
  E --> F[Stop before Submit in QA]
```

## Business path vs QA path

| Path | Who | How |
| --- | --- | --- |
| Partner Dashboard | Business / partners | Test BOSS → Test Sponsor → change URL to `/partner/dashboard` → Digital IST Plans → Create New IST Record For Plan |
| QA Hub Create & Links | Swapnil / agent | Pick CC row → create → open portal link |
| Swagger | QA / API | `POST /investments` then `GET` for `portalLink` |

## Baseline

The Excel workbook `products/ist/Docs/Command Center - IST.xlsx` (314 rows) is the baseline. Experience flags (`Custom`, `PickOne`, `Fixed`, `NotAllowed`) decide which screens appear. Trust the GET response flags before filing a missing-screen bug.

## Reuse rule

Links created on this machine stay in the local runs store. If a link is still `Created` / `Opened` / `Walking`, reuse it. After a full walk toward Review, mark it `Submitted` or `Abandoned` so the next tester does not reuse a spent first-open.
