# Design for operations

## Easy to debug

- **Errors:** show users a plain message and a unique error ID. Log the ID with the full detail. Never show stack traces, versions or internal names.
- **Logs:** collect centrally, in a structured format, with a correlation ID passed through every service.
- **Parity:** keep environments alike so that problems can be reproduced.

> User sees: "We could not submit your renewal. Please try again. Reference: 7F3K-92"
> Log has: the same reference, exception, correlation ID, service and version

## External configuration

- Keep settings outside the code. Use environment variables or a parameter store.
- Keep credentials in a secrets manager.
- Check required settings at startup, and stop with a clear message if any are missing.
- Use feature flags to switch features at runtime, with a tested way back.
- Where settings reload while running, validate the new value and keep the old one if it is bad.

## Disaster recovery

Needed even for systems that are not critical infrastructure.

**RPO** is how much data you can afford to lose. **RTO** is how long you can be down. The business sets both.

| Area | Check |
|---|---|
| Backup | Frequency meets the RPO. Copies cannot be altered and are stored separately. Failures raise an alert |
| Restore | Tested regularly, in isolation, timed, scanned for malware |
| Plan | Scenarios with ordered steps, roles, contacts, escalation. Fits your organisation's continuity plan |
| Replication | Method meets the RPO. Covers configuration as well as data. Lag is monitored, bandwidth is enough, consistency is checked |
| Exercise | Held periodically. Findings become backlog items |

Replication is not backup. It copies mistakes and corruption too.

Never test a restore over a live system.
