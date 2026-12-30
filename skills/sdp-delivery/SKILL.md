---
name: sdp-delivery
description: Delivery stage of the software delivery practices (SDP). Use for CI/CD pipelines, quality gates, SAST, dependency, container and secret scanning, performance and load testing, user acceptance testing (UAT), bug triage and defect management, definition of done, release readiness, continuous delivery, feature flags, artefact signing and promotion, infrastructure as code, environment parity, ephemeral environments and walking skeletons. Use when someone asks "are we ready to release" or wants a pipeline or environment set up.
---

# SDP stage 4: Delivery

Goal: always able to release, so that going live is a business decision and not a technical event.

## Pick the practice

| The user needs to | Read |
|---|---|
| Build or fix a pipeline, add checks | [references/continuous-integration.md](references/continuous-integration.md) |
| Test speed, load or resilience | [references/performance-testing.md](references/performance-testing.md) |
| Run acceptance testing | [references/user-acceptance-testing.md](references/user-acceptance-testing.md) |
| Triage bugs | [references/defect-management.md](references/defect-management.md) |
| Agree or apply a definition of done | [references/definition-of-done.md](references/definition-of-done.md) |
| Release safely and often | [references/continuous-delivery.md](references/continuous-delivery.md) |
| Create environments | [references/automate-environment-setup.md](references/automate-environment-setup.md) |

CI tests each change together with the rest of the system. CD takes what passed to UAT and production with as little manual work as possible.

## Workflow for a new project

1. **Find out the platform** (GitLab, GitHub Actions or other), hosting, environments and risk level.
2. **Deploy a walking skeleton** as far towards production as access allows.
3. **Build the pipeline in layers:** build and tests, then quality, then security scans, then deployment.
4. **Agree the definition of done** with [assets/definition-of-done.md](assets/definition-of-done.md).
5. **Deploy to UAT after each story,** so that acceptance is continuous.
6. **Promote the same artefact** to production.

## Release readiness check

Give a clear answer, ready or not ready, with evidence for each line:

- [ ] The pipeline is green on the exact commit to be released
- [ ] Every story in the release meets the definition of done and was accepted by the product owner
- [ ] True positive security findings are fixed, or risk-accepted by a named person
- [ ] Performance targets are met in a production-like environment
- [ ] The artefact is signed, verified, and the same one tested in UAT
- [ ] Database and configuration changes are rehearsed
- [ ] Rollback is defined and tried
- [ ] Monitoring and alerts cover the new features
- [ ] Unfinished features are off

Anything not verified means "not ready until confirmed". The AI assistant does not deploy to production, disable a check or change protected settings without explicit approval for that action.

## Security controls in this stage

Traceable builds, pinned installs, artefact signing and verification, tests before merge, static analysis, dependency scanning, secret detection, dynamic analysis, protected pipeline secrets, separate environments and vulnerability management. Scan intervals and fix times come from your organisation's policy, so look them up.

## Metrics

Pipeline success rate, code quality trend, open vulnerabilities, deployment frequency (UAT and production), story acceptance rate, defects found in UAT, work done over time.

## Next

`sdp-operation` once anything runs in production, and `sdp-reflection` each iteration.
