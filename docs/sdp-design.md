# sdp-design: decide how it fits together

Helps you model the business, set module boundaries, draw the architecture, record decisions and find threats.

**Use it when** starting a system, adding a large feature, splitting a service, or documenting what exists.

**Before you start:** have your main user journeys or stories ready. For an existing system, open the tool in its repository.

## Commands

| Practice | Type this | You get |
|---|---|---|
| Domain-driven design | `/sdp-design run an event storm for [process]` | Draft events, terms, boundaries and questions for experts |
| Domain-driven design | `/sdp-design build a glossary from @docs/brief.md` | Shared terms, with conflicts marked |
| Domain-driven design | `/sdp-design should [module] be a separate service?` | An answer against seven factors |
| Domain-driven design | `/sdp-design review our folder structure` | Suggested modules by business area |
| Evolutionary architecture | `/sdp-design suggest fitness functions for this codebase` | Two or three automated architecture checks |
| C4 diagrams | `/sdp-design draw C4 context and container diagrams for this repo` | Diagrams as code, with inferred parts listed |
| Decision records | `/sdp-design write an ADR for [decision]` | Context, options, decision, consequences |
| Threat modelling | `/sdp-design write a threat model for [feature]` | Threats, responses and security stories |

## Example: record a decision

1. Type:
   ```
   /sdp-design write an ADR for choosing PostgreSQL over DynamoDB and save it in docs/adr
   ```
2. It looks for earlier decision records and follows their format.
3. It asks what drove the choice: cost, skills, data shape or hosting.
4. You get a record with status **Proposed**.
5. Share it with reviewers. Change the status to **Accepted** when they agree.

## What you do

- Check the diagrams against reality, above all the parts marked as inferred.
- Involve people who know the business in the event storm.
- Accept decisions as a team. Only a person with authority can accept a security risk.

## Finished when

Boundaries are clear, context and container diagrams are current, costly decisions are recorded, and threats have a response.

**Templates:** [decision record](../skills/sdp-design/assets/adr.md), [threat model](../skills/sdp-design/assets/threat-model.md) · **Next:** [sdp-delivery](sdp-delivery.md) for the first pipeline, then [sdp-development](sdp-development.md) · [All commands](README.md#all-commands)
