# sdp-delivery: release safely

Helps you set up pipelines and environments, test performance, run UAT, handle bugs and judge release readiness.

**Use it when** setting up a new project's pipeline, preparing a release, or fixing a broken build.

**Before you start:** know your platform (GitLab, GitHub Actions or other), your environments and your system's risk level.

## Commands

| Practice | Type this | You get |
|---|---|---|
| CI | `/sdp-delivery set up a CI pipeline for this repo on GitLab` | A pipeline file with test, quality and security stages |
| CI | `/sdp-delivery find out why the pipeline is failing: [paste log]` | The cause and a fix |
| Security scans | `/sdp-delivery go through these scan results: @[report]` | Real problems separated from false alarms |
| Performance | `/sdp-delivery plan a load test for [journey]` | Targets to agree, a script, pass and fail limits |
| UAT | `/sdp-delivery prepare UAT steps for [story ID]` | Steps and a record for the product manager |
| Defects | `/sdp-delivery triage these bugs: @[file]` | Severity, suggested order, and which are really new stories |
| Definition of done | `/sdp-delivery draft a definition of done for our team` | A checklist to agree together |
| Definition of done | `/sdp-delivery is [story ID] done?` | A line-by-line check with evidence |
| Continuous delivery | `/sdp-delivery are we ready to release?` | Ready or not ready, with reasons |
| Continuous delivery | `/sdp-delivery put [feature] behind a feature flag` | A switch, tests for both states, a removal plan |
| Environments | `/sdp-delivery write infrastructure code for [environment]` | Code and a plan to review |
| Environments | `/sdp-delivery make local setup work with one command` | A script and readme steps |

## Example: check a release

1. Switch to the commit you want to release.
2. Type:
   ```
   /sdp-delivery are we ready to release version 1.4?
   ```
3. It checks what it can see and asks for the rest, such as the pipeline result and UAT acceptance.
4. You get a clear answer. Anything unconfirmed counts as not ready.
5. Close the gaps and ask again.

## What you do

- Agree coverage, security and performance limits as a team.
- Have the product manager accept each story.
- Approve anything that changes a shared environment or production.
- Get permission before running a load test.

## Finished when

The pipeline is green, stories are accepted in UAT, security findings are dealt with, and you have tried the rollback.

**Templates:** [definition of done](../skills/sdp-delivery/assets/definition-of-done.md), [UAT record](../skills/sdp-delivery/assets/uat-record.md) · **Next:** [sdp-operation](sdp-operation.md) · [All commands](README.md#all-commands)
