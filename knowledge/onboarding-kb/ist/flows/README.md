# IST flows (QA)

## Happy path — Custom / blank start (CC 23 atlas)

```mermaid
flowchart LR
  A[Create link] --> B[Let's get started]
  B --> C[Blank slate]
  C --> D[3+ funds]
  D --> E{Models?}
  E -->|No| F[Plan default]
  E -->|Yes| M[Models 100%] --> F
  F --> G[Forfeiture / AFCA]
  G --> H[Favorite optional]
  H --> I[Review]
  I --> J[Stop before Submit]
```

Walked 2026-12-04 on proposal `261204180227`. Screenshots under `../screenshots/`.

## Favorite-first path

```mermaid
flowchart LR
  A[Let's get started] --> B[Use saved favorite]
  B --> C{As-is or edits?}
  C --> D[Fund lineup]
  D --> E[… same mid-flow …]
  E --> F[Replace / save favorite]
  F --> G[Review]
```

Watch pagination on first paint (story 888043). Fresh investment for first-open defects.

## Models skip (ML / story 893804)

Some command-center rows (example CC 160) hide Model Portfolios steps and hide **Edit** on Review when skip flags fire. Trust GET `matchedCommandCenterCode` / experience flags. Seed: proposal `261204180232`.

## Transfer / Takeover

```mermaid
flowchart TB
  A[Create with installationType Transfer] --> B[Same early screens]
  B --> C[Non-liquid assets]
  C --> D[Plan asset conversion]
  D --> E[Review shows Transfer Plan Details]
```

Needs `planType` (e.g. `401(k)`) on create for some rows or Non-Liquid Assets returns 500.

## Reuse rule

| Tracker | Meaning |
| --- | --- |
| Created / Opened / Walking | Safe to reuse for mid-flow |
| Abandoned | Walked toward Review; spent for first-open |
| Submitted | Finished; do not reuse |
