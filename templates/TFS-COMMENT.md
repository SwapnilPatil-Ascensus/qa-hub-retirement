# TFS comment pair

Two HTML files per QA task. Swapnil pastes them into the task Discussion. Nothing is posted by the agent.

| File | Paste order | What it is |
| --- | --- | --- |
| `<taskId>-tfs-comment-plan.html` | First | What we are testing, before the result |
| `<taskId>-tfs-comment-results.html` | Second | What we ran, what passed, and what the observations mean |

The yellow box at the top of each file is instructions for Swapnil. It is outside `#comment` and must not be part of the paste.

## Inside the comment

Write it for someone who has Investment Selection in QA and does not know QA Hub, IST Studio, local folders, scripts, or payload files.

1. **Verdict** on the first lines. Plan: "Plan only. The result is the next comment." Results: Pass, Fail, or Pass with observations, then one or two sentences that say what that means.
2. **What this is.** The story, in product words.
3. **What good looks like / what we tested.** Criteria a person can check on the screen. If a picture shows it, put the picture under that line.
4. **Create the investment.** The onboarding fields (product, plan type, installation, assets, channel, compensation, fiduciary). Name the plans already created: proposal id, investment id, business name. No portal token.
5. **Steps.** Numbered. Screen name, what to click, what to look for. Stop before Submit unless the story says to submit.
6. **Test cases.** Case, what we check, expected. The plan has no result column. The results file has Pass / Fail / Not checked and what was seen.
7. **Observations** (results only). Plain sentences. Say what we saw, why it is not a failure of the story (or why it is), and what was not finished.

Leave out local report paths, "agent", studio commands, and `%TEMP%` links.

Pictures sit in the comment as images so Copy comment carries them into Discussion. Caption the picture in the line above it.
