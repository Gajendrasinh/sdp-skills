# The five principles

Use these when no practice fits, or to choose between options.

| Principle | Ask | Typical moves |
|---|---|---|
| **Feedback loops** | How will we find out if this is wrong, and how soon? | Tests, review, demos, usability sessions, telemetry, release metrics |
| **Shift left** | Can the same check happen earlier? | Move a manual release check into CI, a CI check into a commit hook, a late security review into design |
| **Pervasive automation** | Have we done this by hand twice? | Script it, then trigger it from the pipeline |
| **Everything as code** | Can it live in version control? | Infrastructure, pipeline, configuration, schemas, policies, diagrams, docs |
| **Continuous improvement** | What small change will we try next, and how will we judge it? | Retrospectives, post-incident reviews, one experiment at a time |

**Collective ownership** underlies them all: quality belongs to the whole team, not to a QA, security or operations group.

## Four kinds of feedback

A healthy project has all four. A missing kind is a finding in an assessment.

- **Technical:** tests, linters, builds, reviews, performance figures
- **Team:** retrospectives, pairing, stand-ups
- **User:** usability tests, interviews, telemetry, support requests
- **Business:** adoption, release metrics, experiment results

## Applying them

Take the last problem that surprised the team. Find the earliest point where it could have been noticed, then ask what automated check would sit there. That gives one concrete improvement and uses four of the principles at once.

Shifting left reduces later checks but does not remove them. Keep UAT, security testing and monitoring.
