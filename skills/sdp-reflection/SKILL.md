---
name: sdp-reflection
description: Reflection stage of the software delivery practices (SDP). Use to plan, facilitate or write up a sprint or project retrospective (Happy/Meh/Sad, boat retro), turn feedback into owned action items, follow up earlier actions, fix retrospectives that change nothing, review delivery metrics, or plan a process improvement. Use whenever a team asks what went well, what to improve, or how to learn from an iteration or release.
---

# SDP stage 6: Reflection

Goal: one or two small changes to how the team works, tried and checked every iteration.

Read [references/retrospectives.md](references/retrospectives.md) for formats, facilitation and warning signs.

## Workflow

1. **Follow up first.** Check the last actions: done, helped, or dropped. This shows that speaking up leads to change.
2. **Bring facts.** Collect a few figures from [Metrics](#metrics). Use them to start conversation, never to judge people.
3. **Choose a format** and prepare the board.
4. **Run it.** The team writes alone first, then shares, groups and votes.
5. **Agree one to three actions.** Each has an owner, a date and a sign that it worked. Record them in [assets/retrospective.md](assets/retrospective.md).
6. **Put actions where work is seen:** the backlog or the stand-up board.
7. **Feed other stages:** update the definition of done, working agreements, tests or alerts.

## The AI assistant's part

- Prepare the agenda, board, facts and a summary of past actions.
- Group notes into themes, using the team's own words. Show minority views too.
- Suggest wording for actions.
- **Do not invent feedback** or guess who wrote something. Remove names and identifying detail from anything shared outside the team.
- Do not produce rankings of individuals from commits, reviews or tickets.

If only the repository is available, offer discussion questions based on the facts. Do not write the retrospective for the team.

## Metrics

| Metric | Conversation it starts |
|---|---|
| Merge request cycle time, branch lifetime | Are stories small? Are reviewers available? |
| Pipeline success rate | Flaky tests, or checks that could run earlier? |
| Code coverage and code quality | Where do we hesitate to change code? |
| Open vulnerabilities | Is there time to fix them? |
| Story acceptance rate | Do we agree on the story before starting? |
| Defects in UAT | What should have caught them? |
| Deployment frequency | What makes releasing hard? |
| Work done over time | Is the pace sustainable? |

Look at trends within one team. Do not compare teams.

## Exit gate

- [ ] Earlier actions were reviewed
- [ ] Everyone had a chance to contribute
- [ ] There are one to three actions, each with an owner, a date and a measure
- [ ] Actions are visible outside the retrospective notes

## Next

`sdp-planning` for the next iteration, including a re-inception if goals or people have changed.
