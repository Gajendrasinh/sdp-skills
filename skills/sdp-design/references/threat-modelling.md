# Threat modelling at design time

Do this during design, and again after major changes.

## Steps

1. Start from the container diagram. Mark trust boundaries: internet to app, app to database, us to a partner.
2. List what needs protecting, such as personal data, credentials and decisions.
3. Go through each boundary crossing and data store with STRIDE.
4. Rate each threat by likelihood and impact.
5. Give each one a mitigation, a security story, or a named person who accepts the risk.

| STRIDE | Ask | Typical answers |
|---|---|---|
| Spoofing | Could someone pretend to be another user or service? | Strong authentication, service identity |
| Tampering | Could data be changed on the way or at rest? | TLS, signatures, access limits |
| Repudiation | Could someone deny an action? | Protected audit logs |
| Information disclosure | Could data leak? | Encryption, least privilege, clean errors and logs |
| Denial of service | Could it be overwhelmed? | Rate limits, quotas, timeouts |
| Elevation of privilege | Could someone gain rights? | Check authorisation on every request |

Record results in [../assets/threat-model.md](../assets/threat-model.md).

## Security stories

Write them from an attacker's viewpoint and make them testable:

> **As** an external attacker, **I want to** try many passwords, **so that** I can take over an account.
> **Given** repeated failed logins for one account, **when** the agreed limit is reached, **then** further attempts are slowed or blocked **and** an alert is raised.

Only a human with the authority may accept a risk. Record the name and date.
