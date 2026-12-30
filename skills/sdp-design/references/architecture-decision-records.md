# Architecture decision records

A short note on a technical decision: the context, the choice and what follows from it.

**Write one when** the choice is costly to reverse, affects other teams or services, was debated, or will puzzle a newcomer. Skip it for choices that are easy to undo.

**Where:** in the repository, committed with the related code. If important stakeholders cannot open the repository, use a shared document space so they can comment.

## Steps

1. Look for existing ADRs. Follow their location, numbering and format.
2. Copy [../assets/adr.md](../assets/adr.md) to the next number.
3. Describe the context fairly, including constraints and assumptions.
4. Give at least two real options, with honest drawbacks for the preferred one.
5. State consequences, good and bad, with a mitigation for the bad ones.
6. List people as owner, reviewer or participant.
7. Set the status to Proposed and circulate it.

## Status

Proposed → Accepted → Superseded by [number], or Rejected. Never rewrite an accepted decision. Write a new one and link both ways, because the history is the point.

## Quality check

- A new joiner could understand why, without a meeting
- It links to shared diagrams and does not copy them
- It is one or two pages
- It considers the project's long-term direction

If you reconstruct an ADR for an old decision, mark it as retrospective and separate known reasons from guesses.
