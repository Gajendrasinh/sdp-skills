---
name: sdp-guide
description: Entry point for the software delivery practice (SDP) skills. Use to start a software project, find out which delivery stage a project is in, check a repo against all the practices, run a gap assessment, look up a security control, or decide which sdp stage skill to use next. Trigger on "software delivery practices", "SDP", "delivery practices", "compliance readiness", "are we following the guide", or "take this project through all stages".
---

# Software delivery practices: guide

Routes work to the right stage and checks a project against all the practices.

## Stages

| Stage | Skill | Question it answers |
|---|---|---|
| Planning | `sdp-planning` | Are we building the right thing, in the right order? |
| Design | `sdp-design` | Does the structure match the domain, and can it change safely? |
| Development | `sdp-development` | Is the code tested, clean, secure and reviewed? |
| Delivery | `sdp-delivery` | Can we release at any time with confidence? |
| Operation | `sdp-operation` | Will we know first when something breaks, and recover? |
| Reflection | `sdp-reflection` | What do we change about how we work? |

The stages overlap and repeat. A live product can be in all six at once, so choose by the work at hand, not by the calendar. If a stage skill is not installed, say so and carry on with what this guide covers.

## Choose a mode

**Route.** The user has one task. Name the stage, then use that skill.

**Start a project.** Go in this order, because each step feeds the next:
1. `sdp-planning`: inception, then a first set of stories
2. `sdp-design`: event storming, C4 context and container diagrams, first ADRs, threat model
3. `sdp-delivery`: repository, pipeline and a walking skeleton deployed as far towards production as allowed
4. `sdp-development`: story by story, with `sdp-operation` concerns (logs, metrics, alerts) inside each story
5. `sdp-reflection`: at the end of every iteration

The walking skeleton comes before feature work on purpose. Access, network and pipeline problems are cheap to find early and expensive near a deadline.

**Assess.** The user wants to know how a project measures up:
1. Read [references/assessment.md](references/assessment.md).
2. Inspect the repository and any connected tools for evidence.
3. Fill in [assets/assessment-report.md](assets/assessment-report.md).
4. Recommend at most three next actions, each with its stage skill.

**Look up a control.** Read [references/security-controls.md](references/security-controls.md).

## Rules for every stage

- **Evidence, not assumption.** Mark a practice as met only when you can point to a file, setting, run or record. Otherwise write "not verified" and say who could confirm it. False assurance is worse than a known gap.
- **Do not invent human input.** Sponsor goals, user test findings, Product Manager acceptance, reviewer approval and retrospective comments come from people. Prepare the material and ask.
- **Fit the project.** Follow existing conventions for file locations and tools. If there are none, use `docs/`.
- **Scale the effort.** A one-line fix does not need an inception. Say which steps you skipped and why.
- **Ask before changing shared settings,** such as branch protection, pipelines or environments.

When a situation is not covered, reason from the five principles in [references/principles.md](references/principles.md).
