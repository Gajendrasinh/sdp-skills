# Evolutionary architecture

Expect change, and use automated checks to keep the architecture sound while it happens.

Loose coupling and clear boundaries make change possible. **Fitness functions** make it safe: they are tests for architectural qualities and fail the build when a rule is broken.

## Choosing fitness functions

| Quality | Check | Kind of tool |
|---|---|---|
| Module boundaries | UI does not reach the data layer; modules use only public interfaces | Dependency rule tools for the language, such as ArchUnit or dependency-cruiser |
| Service independence | No shared database; services talk only through APIs | Schema and configuration checks, contract tests |
| Performance | Response time stays under the agreed limit | Load test with a threshold in CI |
| Resilience | Timeouts, retries and circuit breakers work under faults | Fault injection |
| Security | No outdated cryptography; every endpoint requires authentication; encryption at rest and in transit | Static analysis, route tests, infrastructure policy checks |

## Steps

1. Take the two or three qualities the project would suffer most from losing.
2. Write each as a rule with a number or a yes/no answer.
3. Put the fast ones on every merge request and slow ones on a schedule.
4. In an existing codebase, record current violations and block new ones, then reduce the list.
5. Link each rule to the ADR that explains it, so that nobody deletes it as noise.

If a rule keeps blocking sensible work, revisit the decision openly through an ADR. Do not add quiet exceptions.
