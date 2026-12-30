---
name: sdp-design
description: Design stage of the software delivery practices (SDP). Use for domain-driven design, event storming, ubiquitous language, bounded contexts, modular monolith versus microservices decisions, project structure, evolutionary architecture, architectural fitness functions, C4 diagrams (context, container, component), architecture decision records (ADRs), and threat modelling at design time. Use whenever someone asks how to structure a system, split a service, document an architecture, or record a technical choice.
---

# SDP stage 2: Design

Goal: a structure that follows the business domain and stays cheap to change.

## Pick the practice

| The user needs to | Read |
|---|---|
| Model the domain, set boundaries, choose monolith or services | [references/domain-driven-design.md](references/domain-driven-design.md) |
| Keep the architecture healthy as it changes | [references/evolutionary-architecture.md](references/evolutionary-architecture.md) |
| Draw or update diagrams | [references/design-artefacts.md](references/design-artefacts.md) |
| Record or revisit a decision | [references/architecture-decision-records.md](references/architecture-decision-records.md) |
| Find security threats in a design | [references/threat-modelling.md](references/threat-modelling.md) |

## Workflow for a new system

1. **Read the planning output:** goals, risks, top stories. If there is none, ask for the main user journeys.
2. **Event storm** the journeys to find events, terms and boundaries.
3. **Start with a modular monolith** unless a listed factor justifies a separate service.
4. **Draw C4 context and container diagrams,** as code in the repository.
5. **Threat model** those diagrams. Turn threats into security stories.
6. **Write an ADR** for each decision that is costly to reverse, using [assets/adr.md](assets/adr.md).
7. **Choose two or three fitness functions** that guard what matters most, and hand them to the pipeline.

For an existing system, read the code first. Describe the structure that is there before proposing another.

## Exit gate

- [ ] Key terms are defined, and used in the code
- [ ] Each module maps to one bounded context, with allowed dependencies stated
- [ ] Context and container diagrams match the system
- [ ] Costly decisions have ADRs with status and consequences
- [ ] Threats are recorded, each with a mitigation, a story or a named risk owner
- [ ] At least one fitness function is planned or running in CI

Decisions need people. Draft ADRs as "Proposed", and let the team mark them "Accepted".

## Watch for

- Microservices by default. They add network failure, deployment and data costs from day one.
- Modules named after layers (controllers, services) once the domain is known.
- Diagrams that show intent and not reality. Label planned parts.
- Designing for needs nobody has. Leave room to change and stop there.

## Next

`sdp-delivery` for a walking skeleton, then `sdp-development` for the first story.
