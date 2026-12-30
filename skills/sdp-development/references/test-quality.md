# Writing good tests

## Shape

**Arrange** a known state, **act** once, **assert** on the outcome. Vary one thing at a time and control the rest, as in an experiment. Name the test after the behaviour: `rejects renewal when membership has expired`.

## Test data

- Write it by hand for unit tests, and show only what matters to the case.
- Generate realistic synthetic data for volume and variety.
- **Avoid production data.** It can contain personal data and may be identifiable even after masking. If the team insists, that needs approval and proper anonymisation.
- Clear data between runs. The exception is the UAT environment, where people rely on stable data. Warn them before a destructive change.

## Problems to look for

| Problem | Sign | Fix |
|---|---|---|
| No real assertion | Passes when the logic is deleted | Assert on the result or side effect |
| Too much mocking | The test checks its own mocks | Mock only outside the boundary under test |
| Testing private parts | Breaks on every refactor | Test through the public interface |
| Never seen to fail | Written after the code and passed first time | Break the code briefly, watch it fail, restore |
| Test pollution | Fails in a different order | Isolate or reset shared state |
| Flaky | Passes and fails with no change | Find the cause |

## Fixing a flaky test

1. Run it alone, repeatedly. Then run it with the suite in random order.
2. Fails only in the suite: shared state. Fails alone: timing, concurrency, clock, randomness or network.
3. Replace sleeps with waits for a condition. Inject the clock and random seed.
4. If it must be set aside, record it as a bug with an owner. Automatic retries hide the problem.
