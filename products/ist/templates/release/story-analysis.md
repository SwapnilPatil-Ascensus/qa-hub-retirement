# {{STORY_ID}} - {{STORY_TITLE}}

| | |
| --- | --- |
| Type / State | {{STORY_TYPE}} / {{STORY_STATE}} |
| Sprint | {{STORY_SPRINT}} |
| TFS | {{STORY_LINK}} |
| Parent | {{STORY_PARENT}} |
| Raw source | `source/{{STORY_ID}}/story.md` |

## 1. What the story asks for

_Plain words, three sentences at most. Who is the user and what changes for them?_

## 2. Acceptance criteria

The story's own criteria are not always written as criteria. Number them here so each can be traced to a test.

| # | Criterion | Testable? | Where it came from |
| --- | --- | --- | --- |
| AC1 | | Yes / Needs clarification | Description / Acceptance criteria field / Discussion |

## 3. IST screens and rules touched

| Screen (route step) | Why it is touched | Rule from `docs/IST-SCREEN-REFERENCE.md` |
| --- | --- | --- |
| | | |

Command Center flags this story depends on: _fundListExperience, modelExperience, planDefaultExperience, planElectionExperienceFFR/AFCA, satelliteFundExperience, mappingAllowed._

## 4. Data and API

- Create payload needed: _Command Center code and any non-default fields._
- Read endpoints useful for verification: _for example `GET /investments/{id}`, `/favorites`, `/funds/quicksearch`._
- Tables or objects involved: _from `Docs/IST-QA-REPORT.md` and `Docs/walks/`. Say "unknown" if it was not seen._

## 5. Assumptions

- 

## 6. Gaps, ambiguities and questions

| # | Gap | Proposed answer | Ask |
| --- | --- | --- | --- |
| Q1 | | | |

Do not guess silently. A guess goes in Assumptions with the word "assumed".

## 7. Risks

| Risk | Likelihood | Impact |
| --- | --- | --- |
| | | |

## 8. Test approach for this story

- Positive: 
- Negative: 
- Boundary: 
- Resume and first-open versus second-open: 
- Regression: 

## 9. Traceability

| AC | Cases |
| --- | --- |
| AC1 | TC-{{STORY_ID}}-001 |

## 10. Child tasks

{{STORY_CHILDREN}}
