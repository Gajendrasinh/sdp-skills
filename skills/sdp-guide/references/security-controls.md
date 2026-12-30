# Security and compliance checklist

A general checklist that works with the stage skills. It does not replace your organisation's own policy.

## Read this first

- **Your policy comes first.** Ask which standard applies to the system, for example ISO 27001, SOC 2, PCI DSS or an internal standard, and use its exact wording in compliance documents.
- **Never guess numbers** such as scan intervals, retention periods or days allowed to fix a finding. Take them from the policy or ask the security team.
- **Scale to risk.** A public system holding personal data needs more than an internal tool.
- Only an authorised person can declare a system compliant or accept a risk.

## Source and supply chain

| Control | In short | Stage |
|---|---|---|
| Central repository | All code under version control | Development |
| Signed commits | Repository rejects unsigned commits | Development |
| Peer review | Someone other than the author approves before merge | Development |
| Protected main branch | No direct or force pushes | Development |
| Secret push protection | Block secrets before they reach the repository | Development |
| Pinned dependencies | Direct and transitive versions fixed in a lock file | Development |
| Pinned installs | Deployment installs only the locked versions | Delivery |
| Build record | Each artefact can be traced to its commit, build and deployment | Delivery |
| Signed artefacts | Sign code and images at build, verify before deploy or run | Delivery |

## Pipeline

| Control | In short | Stage |
|---|---|---|
| Tests before merge | CI must pass | Delivery |
| Static analysis | Fix or risk-accept real findings before production | Delivery |
| Dependency scanning | On every change and on a schedule | Delivery |
| Secret detection | Revoke and replace anything found | Delivery |
| Dynamic analysis | Test the running application | Delivery |
| Pipeline secrets | Protected branches only, masked in logs | Delivery |
| Separate environments | Production apart from the rest: data, secrets, roles, networks | Delivery |

## Application (Development stage)

- Validate input on the server
- Use parameterised queries and commands
- Escape or sanitise output
- Rate-limit login, and prefer single sign-on or passwordless
- Store passwords only as salted, slow hashes
- Check access on every authenticated request
- Keep secrets in a secrets manager
- Set a Content Security Policy and HSTS
- Expire sessions
- Scan uploaded files for malware
- Hide internal details in errors
- Use reputable cryptographic libraries

[OWASP Top 10](https://owasp.org/www-project-top-ten/) and [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/) cover these in depth.

## Operation

- Back up important data, separately and protected from change
- Test restores regularly
- Keep a disaster recovery plan with RTO and RPO, and exercise it
- Store logs centrally, protected from change, for the required period
- Keep secrets and personal data out of logs
- Alert on security events, resource limits and service levels
- Triage vulnerabilities by severity, with a time limit for each level
- Give outsiders a way to report vulnerabilities
