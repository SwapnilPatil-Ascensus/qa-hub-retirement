# TFS comment draft for 887607 (not posted; Swapnil pastes)

**Add employee popup, BAML Group, LogRocket masking retest, 2026-12-03**

- Link used: `secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group` (the link that was on hold on 12-02/12-03). It loaded and the flow reached the Add employee modal.
- Onboarding Id 56220d75-1658-4c6a-8f35-0f0d500312a6 (BAMLDailyGroup). Synthetic data only.
- LogRocket session: https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a23c3b-fdd1-7332-9e58-f7505ea4ab11/0?fromTab=sessions

**Result: Masked (Pass)**
- Add employee modal: all typed fields (name, SSN, DOB, address, city, state, ZIP, work email) are masked in the replay. SSN shows only the app mask.
- Saved employee row: status, name, SSN and DOB are masked.
- Email OTP step: masked.
- No cleartext found.

**Not covered in this pass:** final Submit, plan design, effective date, review and signature; the other popups (Edit, Delete, Upload new file) and feedback. LogRocket Network tab request bodies not checked.

Evidence: `retest-2026-12-03-addemployee/deliverables/RESULT-887607-BAML-Group-AddEmployee-2026-12-03.html`
