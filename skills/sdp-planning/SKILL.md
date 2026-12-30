---
name: sdp-planning
description: Planning stage of the software delivery practices (SDP). Use for project inception or re-inception, vision, goals and anti-goals, success metrics, risk workshops, working agreements, personas, user testing plans, UX metrics, writing or splitting user stories, acceptance criteria (Given/When/Then), INVEST checks, bugs and technical tasks, and backlog prioritisation or scope, time and cost trade-offs. Use whenever someone describes a feature or project before design or code exists, even if they do not say "planning".
---

# SDP stage 1: Planning

Goal: a shared understanding of what to build, why, and in what order.

## Pick the practice

| The user needs to | Read |
|---|---|
| Start or reset a project | [references/inception.md](references/inception.md) |
| Learn what users need, or test an idea | [references/user-testing.md](references/user-testing.md) |
| Write, split or review stories, bugs, tasks | [references/user-stories.md](references/user-stories.md) |
| Order the backlog or negotiate scope | [references/prioritisation.md](references/prioritisation.md) |

## Workflow for a new project

1. **Collect what exists:** briefs, requirements documents, notes, current systems. Summarise what is known, assumed and missing.
2. **Prepare the inception** with [assets/inception.md](assets/inception.md). Fill in only what the sources support. Turn the rest into questions for named roles.
3. **Plan early user testing.** A sketch is enough to start, and the first session should come before code.
4. **Draft stories** with [assets/user-story.md](assets/user-story.md), as vertical slices.
5. **Put everything in one ordered backlog,** including bugs and technical tasks.
6. **Check the exit gate.**

For a single feature request, start at step 4.

## Exit gate

- [ ] Vision, goals and anti-goals are agreed by the sponsor
- [ ] Each success metric has a data source, a baseline (or a plan to get one) and a review date
- [ ] High-impact, poorly understood risks have an owner and a next step
- [ ] Working agreements are written down
- [ ] The top stories pass INVEST and have acceptance criteria
- [ ] There is one ordered backlog, and scope and time are not both fixed
- [ ] A session with real users is done or booked

People confirm the first, fourth and last items. Report them as "awaiting confirmation" until they do. A gate item that does not apply can be skipped with a stated reason.

## Watch for

- Stories split by layer ("build the API", "build the screen"). Nobody can use half a feature.
- Implementation decisions inside a story. They belong in design, where developers can weigh options.
- Colleagues standing in for users. They know too much about the product.
- Invented personas, metrics or baselines. Label drafts as assumptions to validate.

## Next

`sdp-design` for the domain model and architecture. Security stories come from its threat model.
