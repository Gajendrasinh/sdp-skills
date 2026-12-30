# You build it, you run it

The team that writes the software also runs it.

**Why:** people who answer the alerts write more reliable code, and what they learn in production returns to the design directly.

## What the team needs

| Enabler | Minimum |
|---|---|
| Visibility | Developers can see production logs, metrics and traces, within access rules |
| Deployment | A pipeline that releases and rolls back safely |
| On-call | A fair rota with backup, escalation and time to recover |
| Reproducible environments | Infrastructure as code |

## Setting it up

1. List services and give each one owning team.
2. Agree support hours, response times and escalation. These may be contract terms, so check with the product owner and vendor manager.
3. Write a runbook for each service.
4. New people shadow before going on call.
5. Reserve time each sprint for operational fixes.
6. Review alerts regularly. Remove any that nobody acts on.

## With vendors or a separate operations team

Full ownership may not be possible. Keep the feedback loop: developers join incident reviews, share dashboards, and own fixes for the causes. Write down who does what at each step.
