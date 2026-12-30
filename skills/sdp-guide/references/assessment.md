# How to assess a project

Score each practice **Met**, **Partial**, **Gap**, **Not verified** or **Not applicable**. "Not verified" is honest and common, because much of the evidence lives outside the repository.

| Stage | Practice | Evidence in the repo | Evidence to ask for |
|---|---|---|---|
| Planning | Inception | Vision, goals or charter document | Sponsor sign-off |
| Planning | User testing | Personas, test notes | Date of the last session with real users |
| Planning | User stories | Issue templates with acceptance criteria | Three recent stories |
| Planning | Prioritisation | Backlog export | One ordered backlog, limits on work in progress |
| Design | Domain-driven design | Modules named after business capabilities | Event storming output, glossary |
| Design | Evolutionary architecture | Dependency rules or fitness tests in CI | |
| Design | Design artefacts | C4 diagrams as code | Date last updated |
| Design | Decision records | `docs/adr/` or similar | |
| Development | Automated tests | Test folders, coverage settings | Flaky test list |
| Development | Code quality | Linter, formatter and editor settings, hooks | Quality trend |
| Development | Security | Lock files, threat model, no secrets | Repository security settings |
| Development | Source control | Short branches, clear small commits | Branch protection, commit signing rule |
| Development | Code review | Merge request template, code owners | Merge request cycle time |
| Delivery | CI | Pipeline file with test, quality and security jobs | Pipeline success rate |
| Delivery | Performance tests | Load test scripts, thresholds | Results |
| Delivery | UAT | UAT deploy job | Story acceptance rate |
| Delivery | Defects | Bug template | Defects found in UAT |
| Delivery | Definition of done | Written DoD | Team agreement |
| Delivery | Continuous delivery | Same artefact promoted, feature flags, signing | Deployment frequency |
| Delivery | Environments | Infrastructure as code, local setup script | Environment differences |
| Operation | Team ownership | Runbook, on-call notes | Rota |
| Operation | Design for operations | External configuration, error IDs, backup setup | Last restore test |
| Operation | Automation | Patch and infrastructure automation | Patch status |
| Operation | Observability | Structured logging, tracing, SLO file | Dashboards |
| Operation | Monitoring | Alerts as code | Alert history |
| Operation | Improvement | Post-incident reviews | Open actions |
| Reflection | Retrospectives | Action log | Completion of past actions |

## Useful checks

```bash
git log --since="90 days ago" --format='%G? %an %s' | head -50   # signing status, author, message
git for-each-ref --sort=committerdate refs/remotes --format='%(committerdate:relative) %(refname:short)'
git ls-files | grep -Ei 'adr|c4|terraform|compose|gitlab-ci|workflows|lock|CODEOWNERS|template'
```

These are read-only. Local signing status can be misleading if keys are not installed, so confirm the server rule.

## Prioritise gaps by

1. Risk to users or data, such as secrets in code or no tested backup
2. Gaps that block everything else, such as no pipeline or no tests
3. Cheap fixes with lasting effect, such as branch protection or a merge request template
