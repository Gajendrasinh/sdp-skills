# Continuous integration

Check every change automatically, stop on failure, and fix a broken pipeline first.

## Stages

| Order | Job | Blocks on |
|---|---|---|
| 1 | Build, install from the lock file | Any failure |
| 2 | Lint, types, unit tests | Any failure |
| 3 | Integration tests | Any failure |
| 4 | Coverage and code quality | Below the agreed threshold, or new issues |
| 5 | Static analysis, dependency scan, secret detection, container scan | New findings above the agreed severity |
| 6 | Package, sign | Any failure |
| 7 | Deploy to a temporary environment, end-to-end tests, dynamic analysis | Failure of a critical journey |

Run independent jobs in parallel. Run the pipeline on merge requests as well as on main.

## Setting it up

1. Every step must run from a script without a person. Get each command working locally first.
2. Start from your platform's maintained templates or actions, or your organisation's own. Check current documentation for names and syntax, because they change.
3. Pin tool, image and action versions.
4. Cache dependencies using the lock file as the key.
5. Publish test, coverage and scan reports in standard formats.
6. Make the checks required for merging. A check that can be ignored will be.
7. Schedule dependency scans too. New vulnerabilities appear in unchanged code.

## Pipeline secrets

Limit them to protected branches and environments, mask them in logs, prefer short-lived identity (OIDC) to stored keys, and never print them.

## Handling findings

Confirm whether each is a true positive. Then fix it, or have an authorised person accept the risk with a reason and expiry date. The time allowed depends on severity and your policy. Suppress false positives individually with a comment. Do not switch off a rule to get to green.

## When it is red

1. Tell the team. Stop merging.
2. Find the first failing step and reproduce it locally.
3. Fix forward if quick. Otherwise revert.
4. If it was flaky, treat that as a bug.
5. If the same kind of failure repeats, move the check to a commit hook.

A pipeline that takes too long gets avoided. Measure the slowest jobs, then split or parallelise them.
