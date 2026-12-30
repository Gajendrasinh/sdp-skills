# Continuous delivery

Small, frequent, automated releases carry less risk.

## What must be in place

| Need | Means |
|---|---|
| Everything in version control | Code, pipeline, infrastructure, configuration |
| A definition of done | CI, UAT and preview environments support it |
| Build once, promote | The artefact that passed is the one released. Never rebuild for production |
| Record of each build and deployment | What, from which commit, when, by whom |
| Pinned installs | For example `npm ci`, not `npm install` |
| Signing and verification | Sign at build, verify before deploying or running |
| Separate environments | Including data, secrets, roles and networks |
| Feature flags | Merge unfinished work safely, release separately from deployment |

## Early path to production

Send a trivial change all the way to the highest environment you can, in the first weeks. Approvals, firewall rules and access are what usually delay a launch.

## Feature flags

- Default to off. Name the owner and a removal date.
- Test both states.
- Allow switching at runtime.
- Remove after full rollout. Old flags are debt.
- A flag is not access control.

## Release steps

1. Confirm readiness with the check in this skill's SKILL.md.
2. Deploy gradually if the platform allows: canary, blue-green or a percentage.
3. Watch errors, latency and key business figures against the previous level.
4. Decide in advance what triggers a rollback and who decides.
5. Make database changes backward compatible: add, migrate, then remove in a later release.

Production release needs the approval the project requires. Prepare and explain it. Do not trigger it unasked.
