# KT Recordings, Transcripts & Open Knowledge Gaps

> All meeting recordings and structured transcripts live under `knowledge/recordings/` inside QA Hub. Playable directly in the **Recordings & KB** tab (`<video controls>` + clean transcript reader + Edge Read Aloud).

## 1. Local Meeting Recordings & Clean Transcripts

| Date | Speaker(s) | Topic | Recording File | Structured Notes & Transcript |
| --- | --- | --- | --- | --- |
| **2026-11-09** | **Russ Holm** & Swapnil Patil | IST Architecture, Test BOSS, Newport Partner Dashboard, Command Center, Review & Edge Cases | `products/ist/Docs/IST - APP, Swagger, IST app KT - Russ/IST - Model section not displayed on review screen.-20261109_164212-Meeting Recording.mp4` | `knowledge/recordings/2026-11-09-russ-holm-ist-kt.md` |
| **2026-11-09** | **Aashay**, **Emma** & Swapnil Patil | DOE End-to-End Flow, Unqork Group 1/2/2.2, CRD Lookup, Unique EIN, DocuSign, LogRocket Audit | `products/logrocket/docs/DOE + Logrocket KT - Aashay & Emma/DOE + Logrocket KT - Aashay & Emma -Call with Aashay and 1 other-20261109_134957-Meeting Recording.mp4` | `knowledge/recordings/2026-11-09-aashay-emma-doe-logrocket-kt.md` |
| **2026-11-05** | **LogRocket Kickoff Team** | `smallbusinessonboarding-qa` PII Masking Rules (`███` vs Blank Observation vs Cleartext Failure) | *(Transcript)* | `knowledge/team-ravens/02-doe-product/logrocket-kt-2026-11-05-transcript.md` |

---

## 2. Key Business Rules Learned From KTs

### IST (Russ Holm)
- **End-to-End Entry:** **Test BOSS** (`testboss.newportgroup.com` -> Impersonate Test Sponsor) -> **Newport Partner Dashboard** (`qa.newportgroup.com/partner/dashboard`) -> **Digital IST Plans** -> **Command Center** -> **Copy IST Link** -> **IST Wizard**.
- **Two-Tab Collision Rule:** Never open two IST sessions in the same browser profile simultaneously (API/cache overwrite). Use Incognito or separate sessions.
- **Shared Network Excel Rule:** Never edit the shared network Command Center Excel sheet — background sync jobs fail with file locks.
- **Submit Rule:** Stop on the Review screen before clicking **Submit** unless testing full ARK writeback (`writefundstoark` / `senddocumentstocliff`).
- **Saved Favorites:** Advisors can save up to ~10 fund lineups per CC code.

### DOE & LogRocket (Aashay & Emma)
- **Single QA LogRocket Project:** Both DEV and QA Unqork funnels report into `smallbusinessonboarding-qa`.
- **CRD Lookup Behavior:** Valid CRD auto-populates Advisor Name, Email, Phone, and locks Name. Test both valid lookup and manual entry.
- **EIN Uniqueness in QA:** Each new QA onboarding requires a unique EIN (or prior test data cleanup).
- **Two Emails Upon Advisor Finish:** 1) Advisor Confirmation email + 2) Sponsor Invitation email containing the `onboardingId`.
- **LogRocket 3-State Verdict:**
  - `Masked (hatched / ███)` -> **PASS**
  - `Typed/selected field shows blank in replay` -> **OBS / Warning**
  - `Readable sensitive value (SSN, Bank, DOB, Auth Token)` -> **FAIL**

---

## 3. Open Knowledge Gaps (Next Scrum & KT Agenda)

Tracked interactively in `hub-data/knowledge-gaps.json` and editable from QA Hub -> **Recordings & KB**:

1. **Test BOSS Deep Dive:** Exact Test Sponsor impersonation roles, creating fresh sponsor test accounts, and how Test BOSS links Partner + Advisor + Plan records.
2. **TrakIT Release Workflow:** Full lifecycle of TrakIT release tickets (e.g., `29415`), change approvals, and PROD checkout verification evidence.
3. **Partner / Advisor CRD & Sponsor Rules:** Which CRD numbers map to Group 1 vs Group 2 vs Group 2.2, and how Newport vs Ascensus partners route.
4. **SQL PRO Read-Only & Swagger PRO:** Confirm DBA/team approval path for read-only PRO diagnostics (Swapnil manual use only).
5. **Unqork Designer Access:** Obtain personal Unqork QA Designer account (replacing shared test-harness accounts) for module inspection.
6. **LogRocket Conditional Access (AADSTS 53003):** Clarify automated Playwright SSO profile or corporate Edge persistent profile approach.
7. **Post-PROD Cleanup Scope:** Confirm whether Group 2 / Group 2.2 PRO checkouts also go to Rebecca Wichner or only Group 1.
8. **Timekeeping & Sprint Cadence:** Align Axo/2026 sprint calendar (`sprint-110`, `111`, `112`+) and QA sign-off cadence.
