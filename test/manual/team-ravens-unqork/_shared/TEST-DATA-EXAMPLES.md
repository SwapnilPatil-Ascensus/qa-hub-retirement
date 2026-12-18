# Test data examples (synthetic — QA only)

Full ledger: [knowledge/team-ravens/02-doe-product/qa-tester-profile.md](../../../../knowledge/team-ravens/02-doe-product/qa-tester-profile.md).  
OneNote pack: [knowledge/onboarding-kb/test-data/ONENOTE-TEST-DATA-PACK.md](../../../../knowledge/onboarding-kb/test-data/ONENOTE-TEST-DATA-PACK.md).

**Rules:** New business name + EIN per run. Do not reuse EINs marked “do not reuse.” Never store OTPs, portal tokens, or passwords in case files or screenshots.

## Person (advisor / sponsor)

| Field | Example |
| --- | --- |
| Name | Swapnil Patil |
| Email | swapnil.patil@ascensus.com |
| Phone on forms | `(714) 307-4266` |
| Advisor CRD | `6249274` |
| Dealer CRD (≠ advisor) | `7310482` |

## Address (pick unused row)

| Example id | Street | City | State | Zip |
| --- | --- | --- | --- | --- |
| ADDR-01 | 1 Test Drive | Harrisburg | PA | 17110 |
| ADDR-19 | 960 Fee Way | Harrisburg | PA | 17110 |

## Group 1 advisor smoke (Ascensus Daily Fee Based — shared path)

Use for **RAV-G1-ADV-01**. Field atlas: [FIELDS-ASCENSUS-DAILY-FB.md](../../../../knowledge/onboarding-kb/doe/group1/FIELDS-ASCENSUS-DAILY-FB.md).

| Screen | Example values |
| --- | --- |
| Landing | CRD `6249274`, name, email |
| Firm | **QA KB Daily Fee Advisors**, ADDR-19, phone |
| Dealer | **QA KB Daily Fee Dealer**, CRD `7310482`, separate address |
| Client business | **QA KB Daily Fee Press** (new run: prefix date, e.g. `QA SWP 1218 Daily Fee Press`) |
| Existing IK transfer? | **No** (Startup / standard new plan) |
| Fund list | Tickers **VFIAX** (default) |
| Fee collection | Asset-based **0.5%** (example) |
| Bank (ACH) | Routing `011000138`, account `333555222`, Checking |
| Tell us more (sponsor later) | Est `01/15/2018`, tax year `12/31`, EIN *new*, NAICS `541511` (tech services / “fintech-style” employer), entity **LLC** |

Victory-specific: do **not** put the word “Victory” in the **business name** ([FIELDS-VICTORY.md](../../../../knowledge/onboarding-kb/doe/group1/FIELDS-VICTORY.md)); use e.g. **QA KB Iris Cove Press**, fund **AOBLX**.

## Group 2 ShareBuilder simulator (read-only)

| Field | Example |
| --- | --- |
| Name / email | Swapnil Patil, swapnil.patil@ascensus.com |
| EIN | New synthetic `72-889XXXX` |
| Plan type | IK vs Group radio |
| **Stop** | Do not click **Submit Purchase** in P0 |

## Group 2.2 Sales Portal email

| Field | Combination |
| --- | --- |
| Plan type | Individual(k) / Group |
| Partner | Ascensus (dropdown) |
| Installation | Startup / Transfer |
| Action | **Generate welcome email** — verify Outlook subject/body; do not store mail tokens |

## IST Command Center 23 (Startup, Custom)

| Field | Example |
| --- | --- |
| `commandCenterCode` | **23** |
| Product | Ascensus · Advisor Sold · Fee Based |
| Experiences | Fund list **Custom**, Models **Custom**, Plan default **Custom**, FFR/AFCA **Custom** |
| Business name | `QA SWP {MMDD} IST C23 Startup` |
| Funds (lineup) | **VFIAX**, **VTSAX**, **VBTLX** |
| Models | Yes → allocate **100%** across models |
| Plan default | Target date series (case IST-C23-02) or model/fund per screen |
| **Stop** | **No Submit** on Review |

Example payload shape (create investment via API): see `products/ist/releases/.../payloads/cc23-retest.json` — copy structure in Swagger, new GUID each run.