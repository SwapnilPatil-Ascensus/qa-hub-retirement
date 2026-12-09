# Questions and concerns — 901542

## Q1 — Loading dialog stays up after the model grid has drawn

The 901663 scroll retest passes. On spare 2 the dialog "Data is loading, please wait." stayed on top of Review model portfolios after the 100% cells were already visible, and it blocked Back and Save and continue. Worth a look from Matheus.

## Q2 — Empty acceptance criteria

The story AC field is empty. This pass used the 2026-12-04 discussion: show 100%, because the command center values already sum to 100 and the long number is a browser rounding artifact. If the team wants a different display (for example `100.00%`), say so before sign-off.

## Not a question

The production portal link in the story description was redacted in the local pull. QA did not open production.
