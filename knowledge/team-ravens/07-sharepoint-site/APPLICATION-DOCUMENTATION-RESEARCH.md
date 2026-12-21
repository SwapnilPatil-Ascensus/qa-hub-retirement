# Application documentation — research notes (authors only)

**Purpose:** What we read to author **Application Home** and child guides. Not published verbatim.  
**Updated:** 2026-12-21 · Team Ravens (Swapnil Patil)

## Policy

- **Do not** paste screenshots or diagrams from another person’s machine, deck, or repo into Team Ravens SharePoint.
- **Do** read White / Confluence / internal guides, then **re-author** flows here with our Mermaid → baked SVG pipeline (Dec 2026 QA truth).

## Sources we reconciled (may be out of date)

| Source | Author / team | Use for Ravens guides |
| --- | --- | --- |
| Team White **DOE handoff** (SharePoint MTP) | Paul Peca / platform | Groups 1–2.2, teams, go-live dates |
| **Architecture** (Miro, MTP) | Max Shakirov et al. | Landscape names only — link out, no image copy |
| **Onboarding Workflow Saga** (Confluence) | White | Saga step names; we simplified in `DOE-What-It-Is` |
| **Messaging / OTP / Security** pages | Max Shakirov | BAML OTP, SecureAuth — QA wording on QA Home |
| Confluence mirror under `knowledge/confluence-mirror/MTP/` | Various | Author research in repo only |
| `knowledge/team-ravens/02-doe-product/03-workflows-and-diagrams.md` | Ravens KB | Mermaid source for publish |
| `products/doe/Docs/guides/DOE-BUSINESS-GUIDE.html` | Swapnil / QA walks | Screen-order patterns (local, not linked on SP) |
| `knowledge/onboarding-kb/doe/`, `ist/` | QA Hub atlas | Group traps, IST screen order |
| TFS / ADO onboarding repos | White + Archers | **Not** mirrored on SharePoint; devs use Team White |

Max’s Cursor-generated or repo-based docs (if on TFS) were used as **background** only; Ravens SharePoint content is a **single concise Application Home** plus four child pages, updated for current maintenance.

## Published HTML set (SharePoint)

| File | Folder | Reader question |
| --- | --- | --- |
| `Application-Home.html` | 00 - Start Here | What are DOE/IST; which guide next? |
| `DOE-What-It-Is.html` | 02 - Application Guides | Why, who, landscape, data flow |
| `DOE-Group-1-Guide.html` | 02 | Partner IK journey |
| `DOE-Group-2-and-2-2-Guide.html` | 02 | BAML, ShareBuilder, Sales Portal |
| `IST-Overview.html` | 02 | Investment wizard |

QA setup remains under **01 - QA Guides** and **QA Home**.

## Gaps (future batch, not copied from Max)

- IST create-link page · IST screen gallery (our screenshots only)
- Page-by-page DOE walkthrough with masked QA captures
- Command center row picker (non-technical CC23 concept — partially in IST overview)