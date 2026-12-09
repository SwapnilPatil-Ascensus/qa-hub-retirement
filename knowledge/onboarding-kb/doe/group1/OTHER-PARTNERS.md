# Group 1 — other partners (guided cards)

Full E2E atlases already done for **Ascensus BF**, **Daily FB**, **Daily LC**, and **Victory advisor spine**. Use these cards to understand the remaining landings before a later QA walk.

Open landings from Hub → DOE → QA Apps, or `.\products\doe\Open-QaApp.ps1 -List`.

```mermaid
flowchart LR
  Done[Done atlases] --> BF[Ascensus BF]
  Done --> FB[Daily FB]
  Done --> LC[Daily LC]
  Done --> V[Victory advisor]
  Todo[Guided cards] --> Am[Ameriprise]
  Todo --> Pe[Pershing]
  Todo --> Jp[J.P. Morgan]
  Todo --> Sf[State Farm]
```

## Shared Group 1 facts

| Topic | Rule |
| --- | --- |
| Welcome mail | **Template B** (Dear Name, fax line, partner wording) |
| Valuation | Ameriprise / Pershing / JPM / Ascensus BF = **Balance Forward**. Victory / Daily LC / Daily FB / State Farm = **Daily** |
| After advisor Finish | Sponsor mail → Mimecast → Before you start → business/owners → DocuSign → Welcome |
| QA person | Swapnil Patil · `swapnil.patil@ascensus.com` · `(714) 307-4266` |
| Unique EIN | Always new in QA · log in `qa-tester-profile.md` |

---

## Ameriprise Balance Forward (`AmeripriseBalFwdIk`)

| | |
| --- | --- |
| Style / partner | `ameriprise` |
| Typical fees (QA) | Check landing — often higher first-participant fee than Ascensus |
| Firm | Often **locked** after CRD / Ameriprise firm |
| Transfer | Common PRO checkout path = Transfer Yes |
| Atlas status | Prior Welcome work (e.g. plan 536668 QA Muffin Shop) · **full screenshot atlas TBD** |
| Open | `Open-QaApp.ps1 -Group 1 -App Ameriprise` |

**What to notice when you walk it:** locked firm fields · transfer effective date · Welcome contribution sentence names Ameriprise.

---

## Pershing Balance Forward (`PershingBalFwdIk`)

| | |
| --- | --- |
| Style / partner | `bny-pershing` / Pershing |
| Dealer | Dealer CRD often required |
| Atlas status | Prior complete runs exist · **full screenshot atlas TBD** |
| Open | `Open-QaApp.ps1 -Group 1 -App Pershing` |

**What to notice:** dealer block · PlanId blank quirks on some older DB rows (use ArkPlanId if needed).

---

## J.P. Morgan Balance Forward (`JPMorganBalFwdIk`)

| | |
| --- | --- |
| Style / partner | `jpm` |
| Atlas status | Prior complete (e.g. QA Harbor Books) · **full screenshot atlas TBD** |
| Open | `Open-QaApp.ps1 -Group 1 -App JPM` |

**What to notice:** Welcome Template B · JP Morgan contribution wording.

---

## State Farm Daily (`StateFarmDailyIk`)

| | |
| --- | --- |
| Style / partner | `statefarm` |
| Valuation | **Daily** |
| Extra fields | Agent / rep identifiers |
| Docs | Often **5** documents when Final (not 4) |
| Atlas status | **full screenshot atlas TBD** |
| Open | `Open-QaApp.ps1 -Group 1 -App StateFarm` |

**What to notice:** agent number · Daily fees · Template B Welcome.

---

## How this compares to finished atlases

| Partner | Offering | Valuation | Advisor DocuSign? | Fund list note |
| --- | --- | --- | --- | --- |
| Ascensus BF | `AscensusBalFwdIk` | BF | Usually yes | Broad list |
| Ascensus Daily FB | `AscensusDailyFBIk` | Daily | Yes (fee path) | e.g. VFIAX |
| Ascensus Daily LC | `AscensusDailyLCIk` | Daily | **No** — Finish → You're all set | Level Comp R-shares (AAARX) |
| Victory | `AmundiDailyIk` | Daily | **No** on atlas run | Amundi/Pioneer family (AOBLX) |
| Ameriprise / Pershing / JPM | `*BalFwdIk` | BF | Yes typical | Partner rules |
| State Farm | `StateFarmDailyIk` | Daily | Confirm on walk | Partner rules |

**Next →** [Group 2](../group2/README.md) · [LEARN path](../../LEARN.md) · [DOE overview](../00-overview.md)
