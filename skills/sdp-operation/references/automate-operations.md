# Automate operations

## Infrastructure through code

Make changes in code and apply them through the pipeline. You gain consistency, history, review, rollback, living documentation and faster recovery.

- Use one parameterised module set for all environments.
- Have authorised people approve deployments.
- Use self-hosted runners only when necessary. Then isolate and patch them, and limit their permissions, because they hold deployment access.

## Patching

Use the cloud provider's tool, such as AWS Systems Manager Patch Manager or Azure Update Manager.

1. Group systems by environment and importance.
2. Patch non-production first, then production in a set window.
3. Roll through instances to avoid downtime.
4. Check health after each group, and stop if it fails.
5. Know how to roll back before starting.
6. Report what is patched, pending or failed.

For containers, rebuild from an updated base image and redeploy. Do not patch running containers.

## What to automate next

| Task | Automate |
|---|---|
| Asset inventory | Generate from the cloud account and tags |
| Accounts and access | Joiner, mover and leaver steps, regular access reviews |
| Log review | Rules and alerts in place of reading |
| Certificates and secrets | Renewal and rotation, with expiry alerts |

Pick what is frequent, error-prone or often raised in audits. Give each script logging, a dry-run mode, least privilege and an owner. Make it safe to run twice.
