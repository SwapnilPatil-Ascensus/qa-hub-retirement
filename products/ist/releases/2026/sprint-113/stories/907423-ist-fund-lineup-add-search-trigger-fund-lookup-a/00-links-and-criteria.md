# Links and criteria — 907423

Story [907423](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/907423). QA task [909117](http://tfs.ascensus.com:8080/tfs/PSG/Portfolio/_workitems/edit/909117). Sprint 113.

## Acceptance (from TFS)

1. **3-character minimum** — On Build fund lineup add-fund search, results appear after 3 characters (ticker or name).
2. **Longer queries** — 4+ characters behave like today.
3. **Match Available funds** — Any fund findable in Available funds with a 3-character query is also findable from inline add-search.
4. **Under 3 characters** — No search until the minimum is met (unchanged).
5. **Performance** — 3-character search feels like 4-character search.

## QA entry

See `00-qa-link-matrix.md`. Primary screen: **Build a fund lineup** via **istfundlineupopenarc** deep link or after **loadingpage** workflow.

## Investments

| Proposal | Investment | Notes |
| --- | --- | --- |
| `261221150514` | `c193c07d-dfa5-43e0-b71f-00c3cd42672a` | Fresh C23 for this pass |
| (existing) | `77e8ec9b-65bb-41a3-b67c-c8fcb124060a` | CC 23; deep link Swapnil shared |

Stop before **Submit**. This story is fund lineup add-search only.