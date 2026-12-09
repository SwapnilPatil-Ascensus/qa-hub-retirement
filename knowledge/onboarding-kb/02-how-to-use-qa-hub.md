# Where to click in QA Hub

Open `http://qahub.localhost/` (or `http://localhost:5090/`).

```mermaid
flowchart LR
  Home[Home] --> IST[IST Hub]
  Home --> DOE[DOE Hub]
  Home --> Acc[Access]
  Home --> KB[Knowledge Base Files]
  IST --> Links[Create and Links]
  IST --> CC[Command Center]
  IST --> Know[Knowledge]
  DOE --> QA[QA Apps]
  DOE --> SQL[Live SQL]
```

## IST every day

1. Sidebar → **IST Hub**
2. Tab **Create & Links** → pick command center row → **Create QA link**
3. If an unspent link already exists for that row, reuse it
4. Mark tracker **Submitted** or **Abandoned** when the link is spent
5. Tab **Knowledge** for partner dashboard notes, glossary, access page

## DOE every day

1. Sidebar → **DOE Hub**
2. **QA Apps Launcher** for Group 1 / 2 / 2.2 entry points
3. **Live SQL** for plan states
4. OTP: `.\products\doe\Get-QaOtp.ps1` (chat only)

## Weekend reading

1. Prefer the **[Learn path](LEARN.md)** (step-by-step), or the [Onboarding KB index](INDEX.md)
2. Use Edge Read Aloud for smoother voice
3. Expand mermaid diagrams; click screenshots to zoom

---

**Learn path:** [← Glossary](01-glossary-and-language.md) · [LEARN home](LEARN.md) · **Next →** [IST overview](ist/00-overview.md) or [DOE overview](doe/00-overview.md)
