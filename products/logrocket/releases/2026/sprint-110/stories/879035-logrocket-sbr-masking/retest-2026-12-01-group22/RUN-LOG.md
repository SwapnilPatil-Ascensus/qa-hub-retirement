# Run log — Group 2.2 — 2026-12-01

## Matrix

| Id | Flow | Progress |
| --- | --- | --- |
| G22-A | Ascensus IK Direct BF Startup | **Pass** · plan **549362** · Welcome A · LR Masked |
| G22-B | Ascensus IK Direct BF Transfer | **Pass** · plan **549363** · Welcome A · LR Masked |
| G22-C | Ascensus IK Direct Daily Startup | **Pass** · plan **549364** · Welcome · Banking · LR Masked |

## LogRocket

Session (A+B+C): https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a232cb-ad63-7e77-b1df-81b738074535/0  
Deliverables: `deliverables/` · paste `comment-887608-retest-2026-12-01-PASTE.md`

## Entry

QA Sales Portal: `https://retsupport-qax.unqork.io/?style=Ascensus#/display/691ed077ede9587f69036d74`  
(`Open-QaApp.ps1 -Group 2.2 -App SalesPortal`)

## OTP

`Get-QaOtp.ps1` / `Msvc_Onboarding` on `RDRE1-QDBBEC02,5100` for email + phone. Never email/SMS. Never write codes into story files.

## G22-A

| Field | Value |
| --- | --- |
| Business | QA SWP 1201 Ascensus G22 BF Startup |
| EIN / NAICS | 72-8892101 / 541511 |
| Installation | Startup |
| Valuation | Balance Forward |
| Started | ~1:10 PM EST 1 Dec 2026 |
| Start mail | Set up your Individual(k) plan · 1:10 PM |
| Onboarding id | `8f8f4d57-01a2-43c1-ba94-3f532bc4fa28` |
| Submission | `6b0f0db1d4b965d5fd69d451` |
| OTP | Email type 3 + phone type 1 via SQL — passed |
| Path extras | Spouse Jane Patil · successor = Jane Patil - Spouse |
| DocuSign | 4 Sign Here · Finish · `event=signing_complete` · envelope `466827C9-9FE8-88D0-806E-994B83C701BF` |
| You're all set | Yes · feedback Easy + comment · Submit |
| Welcome | **Template A** · 1:24 PM · client **549362** QA SWP 1201 Ascensus G22 BF Startup · Next Steps + FW addresses |
| Plan / LR | Plan **549362** · LR **Pass** (Masked) |

Evidence UI: `evidence/G22-A-Ascensus-IK-Direct-BF-Startup-SalesPortal/` (00–08).  
Welcome: `evidence/G22-A-Ascensus-IK-Direct-BF-Startup-Welcome/00-welcome-template-A-plan-549362.png`.

## G22-B

| Field | Value |
| --- | --- |
| Business | QA SWP 1201 Ascensus G22 BF Transfer |
| EIN / NAICS | 72-8892102 / 541511 |
| Installation | Transfer |
| Valuation | Balance Forward |
| Sales Portal | Generated ~1:25 PM EST |
| Start mail | Set up your Individual(k) plan · 1:26 PM |
| Onboarding id | `bf61a8ed-8525-4972-a71b-3351dae0039d` |
| Submission | `6b0f116c3e90cd5be40361e3` |
| OTP | Email type 3 + phone type 1 via SQL — passed |
| Progress | **UI complete** · spouse Jane · successor Jane · DocuSign 4 Sign Here · `event=signing_complete` · You're all set + Easy feedback |
| Path extras | Spouse Jane Patil · successor = Jane Patil - Spouse |
| DocuSign | 4 Sign Here · Finish · `event=signing_complete` · ti `c6f52a5f6ca949678c38ac66ea44ee9c` |
| You're all set | Yes · feedback Easy + comment · Submit |
| Welcome | **Template A** · 1:39 PM · client **549363** QA SWP 1201 Ascensus G22 BF Transfer |
| Plan / LR | Plan **549363** · LR **Pass** (Masked) |

Evidence UI: `evidence/G22-B-Ascensus-IK-Direct-BF-Transfer-SalesPortal/` (00–10).  
Welcome: `evidence/G22-B-Ascensus-IK-Direct-BF-Transfer-Welcome/00-welcome-template-A-plan-549363.png`.

## G22-C

| Field | Value |
| --- | --- |
| Business | QA SWP 1201 Ascensus G22 Daily Startup |
| EIN / NAICS | 72-8892103 / 541511 |
| Installation | Startup |
| Valuation | Daily |
| Channel | Direct Sold |
| Sales Portal | Generated ~1:40 PM EST |
| Start mail | Set up your Individual(k) plan · 1:41 PM |
| Onboarding id | `4ae7a6d8-c4ec-4407-82cb-f6b555f458d7` |
| Submission | `6b0f1535fad1b764c0641ff0` |
| OTP | Email type 3 + phone type 1 via SQL — passed |
| Path extras | Hybrid fund lineup · spouse Jane Patil · successor = Jane Patil - Spouse · Daily Banking (QA BoA fixture) |
| DocuSign | Sign Here tabs · Finish · `event=signing_complete` · ti `fbf1a132f3b348ba8dc3ce0635c1175d` |
| You're all set | Yes · feedback Easy + comment · Submit |
| Welcome | **2:05 PM** · client **549364** QA SWP 1201 Daily Startup Ik Plan · beneficiary form + Musto video (no Next Steps/FW block in body) |
| Plan / LR | Plan **549364** · LR **Pass** (Masked) |

Evidence UI: `evidence/G22-C-Ascensus-IK-Direct-Daily-Startup-SalesPortal/` (00–12).  
Welcome: `evidence/G22-C-Ascensus-IK-Direct-Daily-Startup-Welcome/00-welcome-plan-549364.png`.

