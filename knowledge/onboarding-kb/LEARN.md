# Learn path — one page at a time

Follow the numbered steps. Each link opens the next topic. Prefer **Edge Read Aloud** (`Ctrl+Shift+U`) on each page.

```mermaid
flowchart TB
  S0[0 Hub home] --> S1[1 Why apps exist]
  S1 --> S2[2 Glossary]
  S2 --> S3[3 How to use QA Hub]
  S3 --> S4[4 IST path]
  S3 --> S5[5 DOE path]
  S4 --> S6[6 Road to PRO packs]
  S5 --> S6
  S6 --> S7[7 Session log / what is left]
```

---

## Step 0 — Open the hub

| | |
| --- | --- |
| Hub | [http://qahub.localhost/](http://qahub.localhost/) |
| This learn path | stay on this page |
| Weekend INDEX (all links) | [INDEX.md](INDEX.md) |

**Next →** [Step 1 — Why these apps exist](00-why-onboarding.md)

---

## Step 1 — Why onboarding exists

Read: [00-why-onboarding.md](00-why-onboarding.md)

DOE = plan record. IST = investment lineup. They meet at installation.

**Next →** [Step 2 — Words / glossary](01-glossary-and-language.md)

---

## Step 2 — Partner & team words

Read: [01-glossary-and-language.md](01-glossary-and-language.md)

**Next →** [Step 3 — Where to click in QA Hub](02-how-to-use-qa-hub.md)

---

## Step 3 — How to use QA Hub

Read: [02-how-to-use-qa-hub.md](02-how-to-use-qa-hub.md)

Then open the product hubs (new tab):

| Product | Hub tab |
| --- | --- |
| DOE | `#/doe/overview` |
| IST | `#/ist/overview` |
| Road to PRO (DOE) | `#/doe/road-to-pro` |
| Road to PRO (IST) | `#/ist/road-to-pro` |

**Next → pick one track:** [Step 4A — IST](#step-4a--ist-track) · [Step 4B — DOE](#step-4b--doe-track)

---

## Step 4A — IST track

```mermaid
flowchart LR
  O[IST overview] --> L[Reusable links]
  L --> Sc[Screen atlas]
  Sc --> F[Flows]
  F --> CC[Command center]
```

1. [IST overview](ist/00-overview.md)
2. [Reusable link bank](ist/REUSABLE-LINK-BANK.md)
3. [Screen atlas (start)](ist/screens/README.md) — then screens 01 → 10 in order
4. [Flows](ist/flows/README.md)
5. Hub: `#/ist/cc` for the 314 rows
6. [Road to PRO IST pack](../../products/ist/Docs/ROAD-TO-PRO-TEST-DATA.md) (click-to-copy)

**Rule:** stop before **Submit** on Review unless told.

**Done with IST?** → [Step 5 — DOE](#step-4b--doe-track) or [Step 6](#step-6--release--road-to-pro)

---

## Step 4B — DOE track

```mermaid
flowchart TB
  O[DOE overview] --> G1[Group 1 atlases]
  O --> G2[Group 2 BAML / ShareBuilder]
  O --> G22[Group 2.2 Sales Portal]
  G1 --> BF[Ascensus BF 550728]
  G1 --> FB[Daily FB 550734]
  G1 --> LC[Daily LC 550735]
  G1 --> V[Victory spine 550736]
```

1. [DOE overview](doe/00-overview.md)
2. **Group 1 (do in this order)**
   1. [Group 1 home](doe/group1/README.md)
   2. Ascensus BF live atlas (screenshots in README)
   3. [Daily Fee Based fields](doe/group1/FIELDS-ASCENSUS-DAILY-FB.md)
   4. [Daily Level Comp fields](doe/group1/FIELDS-ASCENSUS-DAILY-LC.md)
   5. [Victory fields (advisor spine)](doe/group1/FIELDS-VICTORY.md)
   6. [Other G1 partners (guided cards)](doe/group1/OTHER-PARTNERS.md)
3. **Group 2**
   1. [Group 2 home](doe/group2/README.md)
   2. [BAML IK fields](doe/group2/FIELDS-BAML-IK.md)
   3. [ShareBuilder fields](doe/group2/FIELDS-SHAREBUILDER.md)
4. **Group 2.2**
   1. [Group 2.2 home](doe/group2.2/README.md)
   2. [FIELDS IK Daily Fee](doe/group2.2/FIELDS-IK-DAILY-FEE.md)
   3. [WALKTHROUGH](doe/group2.2/WALKTHROUGH.md)

**Next →** [Step 6 — Release packs](#step-6--release--road-to-pro)

---

## Step 6 — Release / Road to PRO

Click values to copy. Swapnil runs PRO manually.

| Pack | Link |
| --- | --- |
| DOE G1→2.2 | [ROAD-TO-PRO-TEST-DATA](../../products/doe/Docs/ROAD-TO-PRO-TEST-DATA.md) · hub `#/doe/road-to-pro` |
| IST | [ROAD-TO-PRO-TEST-DATA](../../products/ist/Docs/ROAD-TO-PRO-TEST-DATA.md) · hub `#/ist/road-to-pro` |
| Naming rules | [PROD-TEST-DATA-STANDARD](../../products/doe/Docs/PROD-TEST-DATA-STANDARD.md) |

**Next →** [Step 7 — What is left](#step-7--status--what-is-left)

---

## Step 7 — Status / what is left

Read: [SESSION-LOG.md](SESSION-LOG.md)

| Area | Status |
| --- | --- |
| IST CC23 atlas | Done (stop before Submit) |
| DOE G1 BF / Daily FB / Daily LC | Done E2E Final |
| DOE G1 Victory | Advisor done · sponsor pending |
| DOE G2 BAML | Spine done |
| DOE G2.2 | Spine done · DocuSign loader skipped |
| Remaining G1 partners | Guided cards · full E2E later |

**Hard rules:** QA only · no TFS writes · no secrets in files · OTP in chat only.
