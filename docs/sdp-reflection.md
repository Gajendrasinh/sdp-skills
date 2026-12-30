# sdp-reflection: improve how you work

Helps you prepare a retrospective, find themes and turn them into actions that get done.

**Use it when** a sprint, release or project phase ends, or when retrospectives keep raising the same problems.

**Before you start:** find the actions from last time.

## Commands

| Type this | You get |
|---|---|
| `/sdp-reflection prepare our sprint retrospective` | Agenda, board, facts and a review of past actions |
| `/sdp-reflection prepare a boat retro for a remote team of [number]` | A board and timings for that format |
| `/sdp-reflection group these notes into themes: @[file]` | Themes in the team's own words |
| `/sdp-reflection turn this into good actions: [topic]` | One to three small actions with owner, date and measure |
| `/sdp-reflection follow up the actions from @[file]` | What is done, what helped, what is stuck |
| `/sdp-reflection our retros never change anything, what can we do?` | Likely causes and things to try |
| `/sdp-reflection what do these metrics tell us? [figures]` | Questions to discuss, without blaming anyone |

## Example: run a sprint retrospective

1. **The day before:**
   ```
   /sdp-reflection prepare our sprint retrospective, 60 minutes, 6 people, last actions are in @docs/retro-12.md
   ```
2. **In the meeting:** review the old actions, write notes alone, then share and vote.
3. **Afterwards:** save the notes without names, then type:
   ```
   /sdp-reflection group these notes into themes: @retro-notes.md
   ```
4. **As a team,** choose one to three actions.
5. **Put them on the board** beside your normal work.

## What you do

- Collect feedback from the team. The skill will not make it up.
- Keep it safe: only the team attends, and names stay out of shared notes.
- Check the actions at the next retrospective.

## Finished when

Past actions were reviewed, and one to three new ones have an owner, a date and a way to tell if they worked.

**Template:** [retrospective](../skills/sdp-reflection/assets/retrospective.md) · **Next:** [sdp-planning](sdp-planning.md) for the next round · [All commands](README.md#all-commands)
