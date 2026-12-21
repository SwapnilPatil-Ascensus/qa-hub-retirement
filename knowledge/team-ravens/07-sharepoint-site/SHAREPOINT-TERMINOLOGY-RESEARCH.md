# SharePoint documentation — terminology research (authors only)

**Purpose:** Align Team Ravens published pages with language already used on Team White, Software Delivery, and MTP/Confluence mirrors.  
**Not for publish** — readers get glossary inline on Site Pages.  
**Researched:** 2026-12-21 from `knowledge/team-white/`, White SharePoint mirrors, `00-getting-started/`, Ravens DOE product notes.

---

## Organizations and who does what

| Name | What they own in onboarding | How White/Ravens refer to them |
| --- | --- | --- |
| **Team White** | Middle tier: **Onboarding.API**, **Sales.API**, orchestration, Chorus/Cliff/Salesforce/DCA handoffs, much of IST services | “Team White”, SharePoint site **TeamWhiteCF** |
| **Team Ravens** | Support/enhancement for **DOE Group 1, 2, 2.2**; QA practice; manual Unqork regression plan | Ravens SharePoint **TeamRavens** |
| **Team Archers** | **ARK** recordkeeping, **Setup Plan API**, plan defaults, web options in ARK | Release notes “Team Archers” |
| **Yellow Jackets** | DocuSign integration | Handoff doc |
| **Qonnectors / Auxo** | Former Unqork vendor; handed off to Ravens (~Sep 2026) | Ravens site docs |

Use **“Digital Onboarding Experience (DOE)”** on first mention, then **DOE**.

---

## Product waves (same words as Handoff + Product Links)

| Term | Meaning |
| --- | --- |
| **Group 1** | **Individual(k)** / Solo-style plans only; advisor-led; eight partner landings on Unqork |
| **Group 2** | **Individual(k) + Group** plans; **ShareBuilder** + **BAML** (Merrill); new and transfer paths |
| **Group 2.2** | **Sales Portal** (welcome-email generator), **CoPilot** / Essentials-style products, more partner combos |
| **IST** | **Investment Selection Tool** — advisor wizard + **Partner Dashboard** tab; separate from DOE UI cases in API test plans |

Plan products behind ARK: **P4O** (Individual(k)), **P4M** (Group).

Sales patterns White uses: **AdvisorSold**, **DirectSold**, **with advisor** / **no advisor** (product keys in deployments).

---

## Environments (White Unqork page + Ravens matrix)

| Label | Unqork runtime | When QA uses it |
| --- | --- | --- |
| **DEV** | `retsupport-devx.unqork.io` | Dev-only checks |
| **DEV2** | `retsupport-dev2x.unqork.io` | Sales Portal dev copy |
| **QA** | `retsupport-qax.unqork.io` | **Default for Ravens manual and story QA** |
| **PRO** | `retsupport.unqork.io` | Release checkout only — manual, not automation |

Portal SSO: **secure-qa.ascensus.com** (QA). Identity: **SecureAuth** QA **mfaqa.ascensus.com/secureauth21**.  
**BAML** = Bank of America Merrill Lynch (Group 2 Merrill Edge portal).  
When **SecureAuth QA is unavailable**, BAML portal, Sales Portal / 2.2, and some IST portal sign-ins fail (e.g. “Error processing request”) — environmental, not bad credentials.

APIs: **internal-api-qa.ascensus.com/onboarding/api** (+ Swagger). Developer portal variant on **developer-qa** when needed.

---

## Systems QA touches (Access page section order)

1. **Test BOSS** → **Test Sponsor** → **Newport partner dashboard** (`qa.newportgroup.com/partner/dashboard`)
2. **Cliff QA** — plan documents (EDMS)
3. **Chorus BETA** — operations work items (SS&C)
4. **SQL** — database **Msvc_Onboarding** (separate tickets QA vs DEV, catalog **469**)
5. **Sybase / ARK** — catalog **460**; ARK QA `ark-qa.ascensus.com`
6. **DCA** — associate **2FA** catalog **320**; sponsor/partner dashboards for handoff checks
7. **Freshservice** catalog items: **214** BOSS, **215** Chorus, **368** Cliff, etc.
8. **Figma** + personal **Unqork** user — people (Franklin Zabala), not catalog
9. **TFS** test plans: API plans **647787**, **658093** (White); Ravens manual UI plan **910112**
10. **LogRocket** project **smallbusinessonboarding-qa**; catalog **505** for access

---

## Testing vocabulary (White Testing + Access page)

| Term | Meaning on SharePoint |
| --- | --- |
| **Manual regression** | Repeatable UI cases in a **TFS Test Plan** — Ravens plan **910112** for Unqork |
| **Onboarding API test plan** | White-owned automated/API cases — **not** the Ravens manual suite |
| **Playwright** | Automated Group 1 / Group 2 UI in **Onboarding** git repo (White doc links) |
| **Test Results** folder | Team White SharePoint folder for manual result storage |
| **Definition of Done** | Sprint increment meets team agreement — story QA + regression pointer |
| **NIGO** | Not In Good Order — DOE goal is fewer bad submissions |
| **Command Center** / **Experience Manager** | IST configuration driving advisor wizard behavior (**CC** row ids in tests) |

---

## What to link vs inline on Ravens pages

| OK on published Ravens HTML | Avoid on published Ravens HTML |
| --- | --- |
| Team White **Product Links**, **Access references**, **Architecture** (Miro), **Useful Links** | Local git paths, localhost, private report folders |
| Software Delivery Sybase request page | Passwords, OTPs, `token=` portal URLs |
| TFS define/execute URLs for plans | “Copy from my machine” |

---

## Page build status (Phase 1)

| File | Title |
| --- | --- |
| `pages/QA-Home.html` | QA Home |
| `pages/QA-Get-Access-Day-1.html` | QA — Get access (Day 1) |
| `pages/QA-Product-Links.html` | QA — Product links |
| `pages/QA-Manual-Regression-Unqork.html` | QA — Manual regression (Unqork) |
| `pages/QA-How-We-Test-a-Story.html` | QA — How we test a story |
| `pages/QA-LogRocket-Privacy.html` | QA — LogRocket and privacy |

Publish: upload to Team Ravens **Documents → 00 - Start Here** or recreate as Site Pages; link from **CollabHome**.