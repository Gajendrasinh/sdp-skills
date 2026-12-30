# Automated testing

Tests exist to give the team confidence to change and release.

## Types

| Type | Covers | Use for |
|---|---|---|
| Static checks | Types, lint rules | Whole classes of mistakes, with no test to write |
| Unit | One piece of logic, in memory | Rules, calculations, edge cases |
| Integration | Several parts together, such as API and database | Wiring, queries, serialisation |
| Contract | The agreement between two systems | Dependencies owned by others, slow, or not built yet |
| End-to-end | The whole system as a user sees it | A few critical journeys |

## Choosing the mix

- **Pyramid:** many unit tests, fewer integration, few end-to-end. Good when integration tests are slow.
- **Trophy:** strong static checks and mostly integration tests. Good when the framework makes them fast and reliable.

In both, keep end-to-end tests few. Test the main path there and enumerate edge cases lower down.

For each behaviour, choose the lowest level that would really catch the failure. A wrong SQL query needs a database, not a mock.

## Contract tests

The shared contract produces a mock for the consumer's tests and a test suite for the provider. Run the provider side on a schedule, so that a breaking change shows early. Contracts do not replace talking to the other team.

## Coverage

Use it to find untested areas, not as proof of quality. Prefer branch coverage. Set a threshold with the team, never lower it silently, and never write tests without assertions to raise the number.

## A good suite is

complete enough to trust, fast enough to run constantly, reliable, easy to maintain, and readable as documentation of intended behaviour.

## Adding tests to an untested project

1. Get one test running locally and in CI.
2. Add an end-to-end test for the most critical journey.
3. Add characterisation tests around code about to change.
4. Require tests for all new changes. Coverage will rise where work happens.
