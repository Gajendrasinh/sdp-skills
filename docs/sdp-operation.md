# sdp-operation: keep it running

Helps you see how the system is doing, recover from failure, and learn from incidents.

**Use it when** preparing to go live, setting up monitoring, or dealing with a problem in production.

**Before you start:** list your most important user journeys and the outside services you depend on.

## Commands

| Practice | Type this | You get |
|---|---|---|
| Ownership | `/sdp-operation write a runbook for this service` | A runbook, with gaps for you to fill |
| Ownership | `/sdp-operation plan an on-call setup for a team of [number]` | Rota, escalation and handover to discuss |
| Design for operations | `/sdp-operation check our error messages and configuration` | Leaks, hard-coded settings and fixes |
| Design for operations | `/sdp-operation check our backup and recovery plan` | Gaps against your RTO and RPO |
| Automation | `/sdp-operation plan automatic patching for [platform]` | Order, timing, health checks, rollback |
| Observability | `/sdp-operation add structured logging to [service]` | Logs with correlation IDs and no personal data |
| Observability | `/sdp-operation suggest SLOs for [journey]` | Draft targets to agree with stakeholders |
| Monitoring | `/sdp-operation what should we monitor?` | Signals and alerts that fit your system |
| Incidents | `/sdp-operation help me investigate: [symptom, start time, recent changes]` | Read-only checks first, then likely causes |
| Incidents | `/sdp-operation write a post-incident review from @[notes]` | Timeline, causes and actions |
| Improvement | `/sdp-operation find our top errors in @[log file]` | Most frequent errors, ranked by importance |

**RTO** is how long you can be down. **RPO** is how much data you can afford to lose.

## Example: prepare to go live

1. `/sdp-operation suggest SLOs for membership renewal`, then agree them with stakeholders.
2. `/sdp-operation what should we monitor?`
3. `/sdp-operation add structured logging to the renewal API`
4. `/sdp-operation write a runbook for this service and save it in docs/runbook.md`
5. `/sdp-operation check our backup and recovery plan`
6. Restore a backup in a safe environment, and record the date and how long it took.

## What you do

- Approve every change to production, including restarts and rollbacks.
- Report suspected security incidents through your organisation's process straight away.
- Run the restore test and trigger the alerts for real.
- Remove personal data from logs before you share them.

## Finished when

The owner is named, SLOs are measured, alerts reach a person, and a restore has been tested.

**Templates:** [runbook](../skills/sdp-operation/assets/runbook.md), [SLOs](../skills/sdp-operation/assets/slo.md), [post-incident review](../skills/sdp-operation/assets/post-incident-review.md) · **Next:** [sdp-reflection](sdp-reflection.md) · [All commands](README.md#all-commands)
