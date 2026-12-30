# Building security in

Make the secure way the easiest way.

## Writing code

The basics for any web application. For more depth, use [OWASP ASVS](https://owasp.org/www-project-application-security-verification-standard/).

| Area | Do |
|---|---|
| Input | Validate type, structure and format on the server |
| Queries and commands | Use parameterised interfaces, never string building |
| HTML output | Sanitise or escape |
| Login | Rate-limit. Prefer single sign-on or passwordless. Otherwise follow the password rules and use a salted, attack-resistant hash |
| Access | Check on every authenticated request, on the server |
| Secrets | Keep in a secrets manager |
| Browser | Tight Content Security Policy. HSTS for at least a year |
| Sessions | Re-authenticate or end after the set time |
| Uploads | Scan for malware before processing |
| Errors | Reveal no internal details. Return an error ID and log the rest |
| Cryptography | Reputable libraries only |

Use OWASP Top 10 for awareness and OWASP ASVS as a testable checklist.

## Repository settings

- [ ] Unsigned commits and unverified users are rejected
- [ ] Nobody can push or force-push to protected branches
- [ ] Merges need approval, and authors cannot approve their own
- [ ] Secrets are blocked at push

## Pipeline settings

- [ ] Static analysis, dependency scanning and secret detection run
- [ ] Artefacts are signed, and verified before deployment

These settings are shared. Show the proposed change and get agreement before applying it.

## Trusted sources

- Start from approved templates.
- Use minimal, maintained base images from verified publishers, pinned by digest where practical.
- Pin direct and transitive dependencies and commit the lock file. Update through Renovate or Dependabot, with tests.
- Before adding a dependency, check that it is needed, maintained and spelled correctly. Package names invented by AI tools or misspelled are an attack route.

## Threats and stories

Threat-model during design and after major changes (STRIDE). Put security in acceptance criteria and write tests for them, including what must be refused.

## If a secret is found in the code

1. Tell the user at once, without repeating the secret.
2. It must be revoked and replaced. Deleting the line is not enough, because history keeps it.
3. Follow your organisation's incident process. Do not rewrite shared history without agreement.
