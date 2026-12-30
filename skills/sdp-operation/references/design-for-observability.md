# Design for observability

Be able to explain what the system is doing from what it emits.

## Structured logs

```json
{"timestamp":"2026-12-30T02:15:00Z","level":"error","service":"renewal-api","message":"Payment timed out","correlation_id":"c-81f2","membership_ref":"M-2047","duration_ms":5000}
```

- Same field names in every service, UTC times, consistent levels.
- Log decisions and failures at boundaries, not every line.
- **Never log** passwords, tokens, ID numbers or full payloads. The same applies to trace tags. Use a non-identifying reference instead.

## SLI, SLO, error budget

- **SLI:** what you measure, such as the share of submissions that succeed
- **SLO:** the target, such as 99.9% over 30 days
- **Error budget:** what is left, 0.1%, about 43 minutes of full outage in 30 days

Set the SLO with stakeholders from what users need, based on current performance. 100% is not a target. When the budget runs out, put reliability before features. Agree that rule in advance. Use [../assets/slo.md](../assets/slo.md).

## Business flows

For each key journey, count started, succeeded, failed and needing manual handling. A system can look healthy while nobody can finish an application.

## Tracing

Create a trace ID at the entry point, pass it through every service, queue and external call, and include it in logs. OpenTelemetry is a common choice. One service that drops the ID breaks the chain.

## Dependencies

- Map external services such as identity providers and payment gateways, and what happens when each fails.
- Measure their response time and availability from your side.
- Use timeouts and circuit breakers. Alert when a breaker opens.
- Review them periodically.

## Errors

Collect in one place, group by cause, watch rates over time, and alert on those that matter with enough context to act.
