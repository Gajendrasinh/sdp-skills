# Monitoring

## Start with four golden signals

| Signal | Measure |
|---|---|
| Latency | Time per request, by percentile, successes and failures apart |
| Traffic | Requests or transactions |
| Errors | Rate of failed requests |
| Saturation | How full it is: CPU, memory, disk, connections |

Then add what the system actually has:

| If it has | Watch |
|---|---|
| Servers, storage, network | Usage, uptime, latency, packet loss |
| Virtual machines | Hypervisor contention, machine state |
| A web front end | Real user load times, errors, Apdex |
| Critical journeys | Synthetic checks that run them regularly |
| A database | Slow queries, connection pool, transaction time |
| Middleware or gateways | Response time, throughput, dropped messages |
| CDN | Cache hit rate, delivery errors, regional latency |
| Cache | Hit rate, evictions, memory |
| Queues | Length, age of the oldest message, stuck messages |
| Microservices | Health of each, calls between them, traces |
| APIs | Response time, errors, throttling, use of old versions |
| A mobile app | Crashes, freezes, launch time, poor networks |
| Service levels or regulation | Availability, compliance events |
| Business targets | Completions, funnel drop-off, shown beside technical figures |
| Always: logs | Central collection, patterns, critical messages |
| Always: security | Failed logins, privilege changes, attack patterns |

## Alerts

An alert interrupts someone, so it must need action now.

- Alert on symptoms users feel. Put causes on dashboards.
- Include what is wrong, since when, the effect, and the runbook link.
- Set thresholds from normal behaviour, and require them to last for a time.
- Page for urgent, ticket for the rest.
- Test the full route to a person.
- Delete or fix alerts that are ignored.

Keep dashboards and alerts in version control, and change them in the same merge request as the feature.

## Reviewing existing monitoring

Ask of the last few incidents: who noticed first, users or the team? How long did it take? Which signal would have shown it sooner? Those answers give the priorities.
