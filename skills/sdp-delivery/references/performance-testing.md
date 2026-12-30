# Performance testing

Test early and continuously, because late findings may need a redesign.

## Steps

1. **Get targets** from expected use: users at peak, busiest hour, special events such as application deadlines.
2. **Write them as acceptance criteria:** "Given 500 users renewing at once, 95% of submissions finish within 2 seconds, and under 0.1% fail." These numbers are examples. Agree real ones.
3. **Script realistic behaviour:** mixed journeys, thinking time, varied data, bursts.
4. **Run in a production-like environment.** Note the differences beside the results.
5. **Automate:** a short test on merge requests, a full one nightly or before release, with thresholds that fail the build.
6. **Compare with the last run,** not only the limit. Slow drift matters.

## Kinds of test

| Kind | Question |
|---|---|
| Load | Does it cope with the expected peak? |
| Stress | Where does it break, and how? |
| Spike | Does it survive a sudden rush? |
| Soak | Does it degrade over hours? |

## Protection and resilience

Check that rate limits, timeouts and circuit breakers trigger when they should. Then use controlled failures (stop a service, add delay, cut a connection) to see whether the system degrades gracefully and recovers.

## Safety

Load and failure tests can take systems down. Get approval from the environment owner, and never aim them at production, shared platforms or other teams' services without written agreement. Use stubs for external systems.

## Report

Targets, environment, load, results by percentile (not averages), the bottleneck with evidence, and next action.
