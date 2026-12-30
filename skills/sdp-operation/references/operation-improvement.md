# Continuous operation improvement

## Post-incident review

Hold one after every significant outage or monitoring failure, within a few days. It is blameless: ask how the system allowed it, not who did it.

1. Build a timeline from logs and messages: started, noticed, reduced, resolved.
2. Describe the effect on users and data.
3. Ask "why" repeatedly until you reach something you can change. There is often more than one cause.
4. Note what went well.
5. Agree a few actions, each with an owner and date, in the main backlog.
6. Track them until finished. Repeat incidents usually mean unfinished actions.

Use [../assets/post-incident-review.md](../assets/post-incident-review.md). "Human error" is a starting point. Ask what made the mistake easy.

## Top errors

Regularly list the endpoints with most 5xx responses and the most frequent exceptions. Rank by frequency and importance of the function, assign, fix, then confirm the count falls.

## Performance

Find the slowest endpoints, decide whether code, infrastructure or a dependency is the cause, change one thing, and measure again.

## Capacity

- Know the normal range, and look for changes.
- Watch hard limits: disk space, tablespaces, connection limits, table size limits, cloud quotas, certificate expiry.
- Project growth from history and known events. On-premises capacity takes long to buy, so plan early.

## Cost

Reduce oversized resources, scale down seasonal systems, and remove unused ones. Check with the owner first, and never cut backups or logs required by policy.

## Keep monitoring current

Include monitoring changes in every significant application change, and review logs, alerts and cloud configuration on a schedule.
