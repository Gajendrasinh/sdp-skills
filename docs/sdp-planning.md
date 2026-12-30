# sdp-planning: decide what to build

Helps you agree goals, learn from users, write stories and put them in order.

**Use it when** you have an idea, a brief or a feature request, and no design or code yet.

**Before you start:** gather any brief, notes or requirements document, and put them in the project folder.

## Commands

| Practice | Type this | You get |
|---|---|---|
| Inception | `/sdp-planning prepare an inception for [project] from @docs/brief.md` | Agenda, draft goals and anti-goals, risks, open questions |
| Inception | `/sdp-planning turn these workshop notes into an inception document: @notes.md` | A filled-in document, with gaps marked |
| User testing | `/sdp-planning plan a user testing round for [feature]` | Participants to find, tasks, metrics, a script |
| User testing | `/sdp-planning turn these test notes into backlog items: @notes.md` | Findings ordered by effect on users |
| User stories | `/sdp-planning write user stories for [feature]` | Stories with acceptance criteria |
| User stories | `/sdp-planning check these stories with INVEST: @stories.md` | Problems and suggested fixes |
| User stories | `/sdp-planning split this story, it is too big: [story]` | Smaller stories that each give value |
| Prioritisation | `/sdp-planning prioritise the backlog in @backlog.md` | A proposed order with reasons |
| Prioritisation | `/sdp-planning the date is fixed and we were asked to add [feature], what are the options?` | Trade-offs to take to the owner |

## Example: from an idea to stories

1. Type:
   ```
   /sdp-planning write user stories for online membership renewal
   ```
2. It asks who the users are, what the rules are, and what is out of scope.
3. You get stories in this form:
   > **As** a member, **I want to** renew my membership online, **so that** I do not have to visit a branch.
   >
   > **Given** my membership expires within 60 days
   > **When** I submit a valid renewal
   > **Then** I see a reference number
4. Correct anything it assumed.
5. Type `/sdp-planning put these in priority order and explain why`.

## What you do

- Get the sponsor to agree the goals.
- Run the sessions with real users. The skill prepares them but cannot replace them.
- Make the final decision on priorities.

## Finished when

Goals are agreed, risks have owners, and the top stories have clear acceptance criteria in one ordered backlog.

**Templates:** [inception](../skills/sdp-planning/assets/inception.md), [user story](../skills/sdp-planning/assets/user-story.md) · **Next:** [sdp-design](sdp-design.md) · [All commands](README.md#all-commands)
