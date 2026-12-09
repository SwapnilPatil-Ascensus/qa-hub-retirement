# Azure DevOps (TFS) — QA work records

Templates and the sprint index live here. The story record itself is written in the product repo. See [../../WHERE-WORK-GOES.md](../../WHERE-WORK-GOES.md).

Local index for **Team Ravens** sprint QA. Copy-paste comments are drafted in the product story folder, then pasted into on-premises TFS by the tester.

- **Portal:** [PSG Portfolio](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/)
- **Convention:** the sprint folder here is an index. The story folder lives in the product repo.

## Layout

```
06-ado-work/
├── README.md
├── templates/
│   ├── work-item-record-template.md
│   └── ado-close-comment-template.md
└── 2026/
    └── sprint-110/
        └── README.md          pointers only
```

## How to use

1. Open [WHERE-WORK-GOES.md](../../WHERE-WORK-GOES.md) and pick IST, DOE, or LogRocket.
2. Create `releases/2026/sprint-<n>/stories/<story-id>-<slug>/` in that repo.
3. Use the templates here for the comment shape. Draft the comment in the story folder.
4. Paste it into TFS yourself. The agent does not update the work item.

## Sprint index

| Sprint | Folder |
|--------|--------|
| Sprint 110 (2026) | [2026/sprint-110/](2026/sprint-110/README.md) |
