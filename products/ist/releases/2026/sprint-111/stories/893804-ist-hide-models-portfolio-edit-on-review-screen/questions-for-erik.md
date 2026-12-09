# Questions for Erik - 893804 / 894170

Short version for chat or email. Each one is something QA could not settle from the story, the task or the QA environment.

1. **Which Command Center rows can have `skipModelsCustomML = yes`?** We saw rows 160 (ML 3(21)) and 161 (ML 3(38)). Is that the whole list?
2. **How is the flag set?** For AC2 ("unset or another value"), QA has no way to get anything except yes and no. Is there a way to force it?
3. **Should the Model Portfolios block stay on screen as "Complete" when models are skipped?** Today it stays, with no Edit. That matches the story. Is it the intent?
4. **Is exactly 1,000,000 under or over?** A Takeover with exactly 1,000,000 shows models. We tested 500,000 and 2,000,000 as under and over.
5. **CC 161 data.** QA stamps model NotAllowed and default Fixed. The workbook says Custom and Custom. Which is right?
6. **Direct URL to a Models step.** When models are skipped, should typing that step URL be blocked? (Optional.)
7. **Takeover with no plan type on CC 160.** The workflow fails at Non-Liquid Assets with "No Gateway Result Found" (`Check planType="Cash Balance"`). Should the API reject it earlier or should the workflow handle it?

Not an ask, just so you know: six unused investments with proposal id 31100 exist in QA from a test slip. There is no API to disable them.
