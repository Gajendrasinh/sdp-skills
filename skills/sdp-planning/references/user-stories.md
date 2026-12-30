# User stories

A small piece of value for a user that can be built, tested and released.

## Parts

- **Title:** who can do what. It should make sense in a list. Put IDs and epics in other fields.
- **Description:** As [persona], I want to [action], so that [value]. If "so that" is hard to write, question the story.
- **Acceptance criteria:** Given a starting state, when one action happens, then a visible result follows.
- **Supporting material:** designs, API contracts, URLs, and where to obtain test accounts. Link to a secrets store and never paste credentials.
- **Not included:** how to build it.

### Example

> **Title:** Member can renew a membership online
>
> **As** a member, **I want to** renew my membership online, **so that** I do not have to visit a branch.
>
> **Given** my membership expires within 60 days **and** I am logged in
> **When** I submit the renewal form with valid details
> **Then** I see a reference number **and** the membership shows as "Renewal in progress"
>
> **Given** my membership has already expired
> **When** I open the renewal form
> **Then** I am told how to join again

Use "and" freely in Given and Then. Each When gets its own criterion, so that a failing test points to one behaviour.

## Slice vertically

Each story cuts through every layer it needs: screen, logic, data, notifications. To split a story that is too big, try:
- main path first, then edge cases
- one user type or data type at a time
- read before write
- manual step first, automated later

Edge cases can be separate stories for earlier feedback, but release them together with the main path when the feature is unsafe or incomplete without them.

## INVEST check

| | Fails when |
|---|---|
| Independent | It cannot be released without another story |
| Negotiable | It dictates the solution |
| Valuable | No user would notice it |
| Estimable | The team cannot size it. Run a spike |
| Small | It will not fit in a sprint |
| Testable | Criteria use words like "fast" or "user-friendly" without a measure |

## Other work

- **Bugs:** steps to reproduce, expected and actual result, linked story or component, severity and priority.
- **Technical tasks:** upgrades, refactoring, test coverage. Say what gets better or what risk falls. Keep them visible on the same board.
- **Security and performance** needs go into acceptance criteria with numbers.
