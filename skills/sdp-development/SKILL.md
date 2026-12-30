---
name: sdp-development
description: Development stage of the software delivery practices (SDP). Use when implementing a user story or fix with TDD or BDD, writing or reviewing automated tests, fixing flaky tests, refactoring, improving code quality or coverage, setting up linters and hooks, writing secure code, pinning dependencies, committing and branching (trunk-based development, conventional commits, signed commits), or creating and reviewing merge requests. Use for coding work in any project that follows these delivery practices.
---

# SDP stage 3: Development

Goal: small, tested, secure changes that keep the main branch ready to release.

## Pick the practice

| The user needs to | Read |
|---|---|
| Decide what kinds of tests to write | [references/automated-testing.md](references/automated-testing.md) |
| Write better tests, fix flaky ones | [references/test-quality.md](references/test-quality.md) |
| Build test-first | [references/test-driven-development.md](references/test-driven-development.md) |
| Turn acceptance criteria into tests | [references/behaviour-driven-development.md](references/behaviour-driven-development.md) |
| Improve existing code | [references/refactoring.md](references/refactoring.md) |
| Set or enforce standards | [references/code-quality.md](references/code-quality.md) |
| Write secure code, harden the repository | [references/building-security-in.md](references/building-security-in.md) |
| Commit, branch, set up the repository | [references/source-code-management.md](references/source-code-management.md) |
| Review a change or prepare one for review | [references/code-review.md](references/code-review.md) |

## Workflow for a story

1. **Check it is ready.** Restate the acceptance criteria. If they are missing or unclear, ask, or draft them for confirmation.
2. **Look at the project first:** test command, linter, commit style, module structure, ADRs. Follow them.
3. **Branch** from an up-to-date main, named with the story ID.
4. **Write a failing acceptance test** for the first criterion where the project supports it.
5. **Work inwards with red, green, refactor.** Run the tests at each step and read the failure message.
6. **Commit** each time the tests pass and the change is complete in itself.
7. **Cover security and operations as you go:** input checks, access checks, useful logs, a metric if the feature matters to the business.
8. **Run everything locally:** tests, linter, build, and scanners if set up.
9. **Self-review the diff** against the code review checklist.
10. **Open a merge request** with [assets/merge-request.md](assets/merge-request.md).

For a bug, begin with a test that reproduces it.

## Exit gate

- [ ] Every acceptance criterion has a passing test
- [ ] Each new test was seen to fail for the right reason
- [ ] The linter and build pass, and coverage has not dropped below the team's threshold
- [ ] No secrets in the code, and dependencies are pinned
- [ ] Commits are small and explained
- [ ] Documentation and ADRs are updated where needed
- [ ] A person other than the author has approved

Report commands you ran and their results. If something could not be run, say so. The AI assistant can review code, but that does not replace the designated human reviewer.

## Security controls in this stage

Central repository, signed commits, peer review, pinned dependencies, secret push protection, protected default branch, and secure coding basics. Check your organisation's security policy for what applies.

## Metrics

Code coverage (branch over line), commit frequency, branch lifetime (short), merge request cycle time (low, but not so low that reviews are superficial).

## Next

`sdp-delivery` for the pipeline, UAT and release.
