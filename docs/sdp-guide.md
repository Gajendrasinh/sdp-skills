# sdp-guide: start here

Points you to the right stage, checks a whole project against these practices, and looks up security controls.

**Use it when** you are new to these practices, joining an existing project, or preparing for a review.

**Before you start:** open the tool in the project's main folder.

## Commands

| Type this | You get |
|---|---|
| `/sdp-guide which stage should I start with?` | The best stage for your situation, and the next command |
| `/sdp-guide we are starting a new project, what is the order?` | A step-by-step path through the stages |
| `/sdp-guide assess this repo against these practices` | A rating for each practice, with evidence and up to three next actions |
| `/sdp-guide assess only security and delivery` | A shorter assessment |
| `/sdp-guide which security controls apply to our pipeline?` | A checklist for your situation |
| `/sdp-guide what does dependency pinning mean?` | A plain explanation and why it matters |

## Example: assess a project

1. Type:
   ```
   /sdp-guide assess this repo against these practices and save the report in docs/assessment.md
   ```
2. It reads the repository: tests, pipeline, documentation and commit history.
3. It asks about things it cannot see, such as branch protection or your last restore test.
4. You get a report with ratings and next actions.
5. Start the first action with the skill it names.

## Ratings

| Rating | Means |
|---|---|
| Met | Evidence was found |
| Partial | Some of it is in place |
| Gap | It is missing |
| Not verified | No evidence was visible. Ask the person named |
| Not applicable | It does not fit this project |

## What you do

- Tell it which security or compliance standard your system must meet.
- Confirm the "Not verified" items with the right people.
- Do not use the report as a compliance declaration.

**Template:** [assessment report](../skills/sdp-guide/assets/assessment-report.md) · **Next:** [sdp-planning](sdp-planning.md) · [All commands](README.md#all-commands)
