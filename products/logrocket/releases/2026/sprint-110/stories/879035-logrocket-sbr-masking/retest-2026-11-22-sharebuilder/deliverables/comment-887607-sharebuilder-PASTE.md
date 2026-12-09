ShareBuilder LogRocket masking retest — 2026-11-22 (QA only); **updated 23 Nov** after Add employee re-check.

**Entry:** Real ShareBuilder QA https://portal-p1.sharebuilder401k.com/ (SoloK Plus / WithEmployees). Purchase Site Simulator struck through / do not use.

**Combinations**
1. **SB-A** — SoloK Plus · 2 owners · LLC · startup · successor · Balanced · Plan **542647** — typed PII **masked/hatched**. Feedback Additional Comments cleartext = observation.
2. **SB-B** — SoloK Plus · Sole Prop · transfer Yes · spouse participant + successor · Plan **542648** — same (Pass w/ feedback obs).
3. **SB-C** — spouse participant covered inside SB-B.
4. **SB-D** — Group WithEmployees · Safe Harbor · trustee + limited trustee · employee · Plan **542649**
   - Business / EIN / banking: **hatched** (OK).
   - **Add employee modal (~1:11:37 in LR): Fail** — SSN, birth date, address, work email show in **cleartext** in session replay (not fully covered by masking). Do not paste SSN into TFS.
   - Feedback Additional Comments cleartext = observation.

**LogRocket:** https://app.logrocket.com/zid8eq/smallbusinessonboarding-qa/s/6-01a20433-433c-72df-9c01-756c7ddca054/0  
Deep link to Add employee: `…/0?t=1795371094166.2` (~1:11:37).

Package: `retest-2026-11-22-sharebuilder/deliverables/` · evidence `04-LogRocket-Add-employee-*-CLEARTEXT.png`.
