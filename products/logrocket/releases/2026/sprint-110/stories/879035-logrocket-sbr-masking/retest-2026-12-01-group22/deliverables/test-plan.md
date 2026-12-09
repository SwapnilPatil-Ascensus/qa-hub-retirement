# Test plan — Group 2.2 Sales Portal LogRocket — 2026-12-01

Story **879035** · Task **887608**.

## Scope

| Id | Path | Required checks |
| --- | --- | --- |
| G22-A | Ascensus IK Direct · BF · Startup | Sales Portal generate · OTP · business PII · spouse · successor · DocuSign · Welcome A · LR scrub |
| G22-B | Ascensus IK Direct · BF · Transfer | Same + Transfer path · Welcome A · LR scrub |
| G22-C | Ascensus IK Direct · Daily · Startup | Fund List · Banking (QA fixture) · DocuSign · Welcome · LR scrub |

## Pass rule

Typed PII in LogRocket = **Masked** (Lorem / hatch / XXX). Cleartext = Fail. Empty when typed = note for developers.

## Out of scope this pass

IST (889913). Production. TFS updates by agent.
