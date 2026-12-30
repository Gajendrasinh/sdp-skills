# Refactoring

Improve the structure without changing behaviour, as a normal part of every story.

## When

- After each green test
- **Before** a change, when the current structure makes it awkward: first make the change easy, then make it
- As a separate backlog item only when debt has built up and the team needs to see and prioritise it

## Safe steps

1. Check for tests around the code. If there are none, add characterisation tests that capture what it does now, including odd behaviour.
2. Make one small move. Prefer IDE or language-server refactorings to manual edits.
3. Run the tests.
4. Commit. Keep refactoring commits separate from behaviour changes, so that reviewers can follow.

If many tests break on a structural change, they are tied to implementation details. Move them to a public boundary.

## Smells and moves

| Smell | Move |
|---|---|
| Long method | Extract methods |
| Large file | Split by reason to change |
| Duplicated business rule | Extract one shared source |
| Dead or commented-out code | Delete it. Version control remembers |
| Unclear names | Rename using domain terms |
| Unexplained values | Extract constants |

## SOLID in short

- **Single responsibility:** things that change together live together
- **Open-closed:** add behaviour by adding code
- **Liskov substitution:** a subtype behaves as its parent promises
- **Interface segregation:** callers do not depend on what they do not use
- **Dependency inversion:** business rules do not depend on technical details

Use these to fix a problem you have, not to add layers in case.

## Scope

Improve what the task touches. For wider problems, note them and propose a backlog item instead of growing the merge request.
