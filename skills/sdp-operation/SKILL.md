---
name: sdp-operation
description: Operation stage of the software delivery practices (SDP). Use for production readiness, runbooks, on-call and team ownership, structured logging, correlation IDs, distributed tracing, SLOs, SLIs and error budgets, dashboards, monitoring and alerts, external configuration and feature flags, backup, restore and disaster recovery (RTO/RPO), patching, incident response and post-incident reviews, capacity planning and cloud cost. Use when someone asks how they will know a system works, why production is failing, or how to prepare for go-live.
---

# SDP stage 5: Operation

Goal: the team is the first to know when something is wrong, and can put it right.

Begin during design. Monitoring added just before launch is usually poor, so treat observability as part of done for each feature.

## Pick the practice

| The user needs to | Read |
|---|---|
| Set up ownership and on-call | [references/you-build-it-you-run-it.md](references/you-build-it-you-run-it.md) |
| Make an app easy to run, plan backup and recovery | [references/design-for-operations.md](references/design-for-operations.md) |
| Automate infrastructure and patching | [references/automate-operations.md](references/automate-operations.md) |
| Add logs, traces, SLOs, business metrics | [references/design-for-observability.md](references/design-for-observability.md) |
| Decide what to monitor and alert on | [references/monitoring.md](references/monitoring.md) |
| Review an incident, tune performance, plan capacity | [references/operation-improvement.md](references/operation-improvement.md) |

## Workflow before go-live

1. **Name the critical user journeys** and external dependencies.
2. **Set SLOs** with stakeholders for those journeys.
3. **Instrument:** structured logs with a correlation ID, the four golden signals, one business metric per journey, tracing across services.
4. **Alert** on what users feel. Every alert links to a runbook step.
5. **Write the runbook** with [assets/runbook.md](assets/runbook.md).
6. **Prove recovery:** restore a backup in isolation and time it against the RTO and RPO.
7. **Rehearse** one failure with the people who will be on call.

## During an incident

Restore service first, investigate after. State facts with times, and separate them from theories. Propose read-only checks first. Any change to production, such as a restart, rollback or data fix, needs a person's approval. Suspected security incidents go straight to your organisation's incident process. Keep evidence.

## Exit gate

- [ ] The owning team and on-call contact are named
- [ ] SLOs are agreed and measured
- [ ] Golden signals and key business flows are on a dashboard
- [ ] Alerts have been triggered in a test and reached a person
- [ ] Logs are central, structured, and free of secrets and personal data
- [ ] A restore has been tested, with date and duration recorded
- [ ] The disaster recovery plan has roles, steps and contacts
- [ ] Patching is automated or scheduled

A backup that has never been restored counts as not verified.

## Security controls in this stage

Backup, restore testing, backup retention, disaster recovery and continuity planning, protected central logs, and security alerting. Intervals and retention periods come from your organisation's policy, so look them up.

## Next

`sdp-reflection` for lessons learned, and `sdp-planning` to put the fixes in the backlog.
