# 895287 — Fix 2 High Severity Accessibility Issues

| | |
| --- | --- |
| Story | 895287 (Committed) |
| QA task | 901682 |
| Sprint | 112 · Team Ravens |
| Verdict | **PASS** in QA (AI85 + AI87) |
| Report | `895287-High-Severity-Accessibility-QA-Report.html` / `.docx` |
| ADO paste | `901682-tfs-comment.html` |

## App link

```powershell
.\products\doe\Open-QaApp.ps1 -Group 2 -App BamlGroup
```

Or: https://secure-qa.ascensus.com/onboarding/portal/baml/initialize?plandesigntype=group

## Exact test (short)

1. Get started → email OTP → phone OTP  
2. Pre-onboarding: No / never SIMPLE IRA / No / No / Non-union  
3. Welcome → **Let's get started**  
4. On **Your Business**, Inspect `.progress-bar-po` (AI85) and `.progress-bar-rs` (AI87)  
5. PASS if each has `aria-labelledby` + `aria-valuemin/max/now` on the element  

The floating “QA validation” box in screenshot 04 was agent-injected for evidence only — use DevTools Inspect yourself.

## Rebuild

```powershell
.\build-report.ps1
```
