# Screen 4 — Model portfolios question

![Models question](../screenshots/04-models-question.png)

## Purpose

Decide whether this plan will offer model portfolios (Custom experience only).

## Question

“Would you like to establish model portfolios in this plan?”

| Answer | Next |
| --- | --- |
| Yes | Create model portfolios (allocations must total 100%) |
| No | Plan Default |

## QA notes

- Screen appears when GET / experience says Models **Custom**.
- **NotAllowed / Fixed / PickOne** follow different shapes — do not expect this exact question.
- Story 893804: some ML rows hide Models Edit on Review when skip flags fire.
- Atlas walk (CC 23): answered **No** to reach Review faster for screen capture.
