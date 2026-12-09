# KT Session: DOE Group 1 Walkthrough & LogRocket Masking (Aashay & Emma)

- **Date:** 2026-11-09 (16m 06s)
- **Speakers:** Aashay Bhargava, Emanuel ("Emma") Pedraza, Swapnil Patil
- **Recording (MP4):** [Play or download MP4](../../products/logrocket/docs/DOE%20+%20Logrocket%20KT%20-%20Aashay%20&%20Emma/DOE%20+%20Logrocket%20KT%20-%20Aashay%20&%20Emma%20-Call%20with%20Aashay%20and%201%20other-20261109_134957-Meeting%20Recording.mp4)
- **Original Transcript (.docx):** `products/logrocket/docs/DOE + Logrocket KT - Aashay & Emma/DOE + Logrocket KT - Aashay & Emma - Call with Aashay and 1 other.docx`

---

## Key Takeaways for QA

1. **DOE Links & Environments for LogRocket:**
   - Both **DEV and QA Unqork** report into the same QA LogRocket project (`smallbusinessonboarding-qa`). QA links are preferred for testing (`DOE-LINKS-DEV-QA-PRO.md` / QA Hub > DOE > QA apps).

2. **Two Distinct Flows in DOE Group 1:**
   - **Flow 1 — Advisor Flow:** Started from the Group 1 partner landing URL (e.g., Victory, Ameriprise, Pershing, JPM, Ascensus BF).
     - **CRD Lookup Behavior:** Typing a 5+ digit CRD and clicking outside triggers a lookup that **overwrites Name / Email / Phone** and can lock/make the name non-editable. **IMPORTANT:** Update the email address to your own test email **before** clicking `Get started` (or verify after lookup!) so you receive the confirmation emails.
     - **Rep ID / Fields:** Most fields only validate format (e.g., ZIP digits).
     - **EIN Uniqueness Rule:** **EIN must be unique in QA.** If the form asks *"Is this the right EIN?"* (duplicate EIN), go back and change the EIN to a fresh unused value.
     - On completion, the system sends **2 emails**:
       1. Advisor confirmation: *"Individual(k) onboarding link sent to {business}"*
       2. Sponsor invite: *"Set-up your Individual(k) plan"* (contains the unique **Onboarding ID** link!).
   - **Flow 2 — Sponsor Flow:** Opened ONLY from the button inside the Sponsor Invite email (because that URL carries the generated `onboardingId`). Uses the client email/phone entered during the Advisor flow (Group 2 also sends OTP to that phone/email).

3. **LogRocket PII Masking Audit Rules (What Counts as Failure vs Warning):**
   - Check **categories of fields**, not only one screen:
     - **Cleartext PII visible in replay** = **CRITICAL FAILURE** (blocker).
     - **Masked / hatched (`███`)** = **PASS**.
     - **Blank field in replay when user actually entered/selected a value** (e.g., CRD lookup field or State dropdown showing blank in LogRocket) = **OBSERVATION / WARNING** (low priority backlog note — won't expose PII, but misleads replay viewers into thinking the field wasn't filled).
   - Always test across multiple Group 1, Group 2, Group 2.2, and IST flows since the common Unqork code covers shared components, though partner-specific fields/lookups can behave differently.

---

## Full Cleaned Transcript

**Aashay Bhargava (0:08):** I shared the DOE links page with all QA and DEV links for Group 1 and Group 2. Both DEV and QA Unqork point to the QA LogRocket project (`smallbusinessonboarding-qa`), so testing in QA is preferred. Let's walk through a Group 1 product in QA, like Victory.

**Aashay Bhargava (0:52):** The first screen has an **Advisor CRD** lookup — if you type a 5-digit CRD and click outside, it performs a lookup and pulls advisor info. Before clicking Get started, make sure to put your own email address so you receive the emails (note that after lookup, name fields may become read-only).

**Aashay Bhargava (2:19):** Put your own phone number and email wherever requested — especially important for Group 2 where OTP goes to that phone/email. For Rep ID, put any value. **The key uniqueness check is EIN:** EIN must be unique. If it triggers the duplicate EIN prompt (*"Are you sure if this is your EIN?"*), go back later and change EIN until unique. ZIP/format validations apply, and for simplest happy-path replay checking choose "No" on optional prior-plan branches.

**Aashay Bhargava (6:12):** Once the Advisor clicks Finish, **Advisor part is done**. You'll get 2 emails (from `no-reply`): one confirming to the advisor that the client link was sent, and one to the **Sponsor** containing the generated onboarding link (with the unique `onboardingId`). The DOE links page only holds **Advisor start links** — Sponsor links are generated dynamically per onboarding.

**Aashay Bhargava (8:03):** Switching to LogRocket (`SmallBusinessOnboarding-QA`): find the session by timestamp/partner. Checking Emma's Victory Funds session:
- **CRD number** wasn't visible (blank in replay) -> track as an Observation.
- **Typed business/contact fields** were properly hatched/masked (`Pass`).
- **State dropdown** showed blank instead of the selected value -> log as an Observation / low-priority warning (not a PII leak, unlike cleartext, which would be a major failure).

**Aashay Bhargava (12:40):** Since Swapnil now has app and LogRocket access, he can systematically cover Group 1, Group 2, and other products to document masking behavior and observations across flows.

**Emanuel Pedraza & Aashay Bhargava (15:10):** Wrapped up session; follow-up sessions planned.
