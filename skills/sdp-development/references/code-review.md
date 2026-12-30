# Code review

A second person improves the change and shares the knowledge.

Set the repository to require three things: approval from a reviewer other than the author, no direct pushes to the default branch, and passing CI tests before merge.

## Before asking for review

CI is green, the diff is small and about one thing, you have read it yourself, and the description says why.

## What to check

1. **Correctness:** meets the story, handles edge cases and failures
2. **Clarity:** understandable without the author
3. **Simplicity:** no needless abstraction or duplication
4. **Consistency:** follows the codebase, ADRs and domain terms
5. **Tests:** cover normal, edge and failure cases, and would fail if the code were wrong
6. **Security and data:** access checks, input handling, personal data.
7. **Performance:** queries in loops, unbounded data, blocking calls
8. **Impact:** other modules, migrations, configuration, deployment order
9. **Documentation:** readme, API specification, reasons for trade-offs
10. **Hygiene:** clear description, sensible commits, story ID, right size

Leave style to the linter. Spend time on 1, 5, 6 and 8, which tools catch least.

## Comments

Label each one so the author knows what is required:

- `issue (blocking):` the access check runs after the record is loaded, so another user's data can appear in the error.
- `suggestion:` `isExpired()` would read better than the date comparison.
- `question:` what happens if the payment service times out here?
- `praise:` clear test names.

Talk about the code, not the person. Explain why. For a complex change, talk it through.

## When the AI assistant reviews

1. Read the story, the description, the diff and the surrounding code.
2. Run the tests if possible.
3. Report confirmed problems first, with file, line and a concrete failing case. Mark guesses as questions.
4. If there is nothing serious, say so. Do not pad.
5. Do not approve or merge on the reviewer's behalf.

## Speed

Agree a response time. A merge request left open becomes a long-lived branch.
