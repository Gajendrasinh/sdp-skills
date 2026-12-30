# Design artefacts with C4

Four zoom levels, so each reader gets the right amount of detail. [C4 model](https://c4model.com/)

| Level | Shows | Reader | Needed? |
|---|---|---|---|
| 1. Context | The system, its users and external systems | Everyone | Always |
| 2. Container | Apps, services, databases, and how they communicate | Technical staff, security, operations | Always |
| 3. Component | Parts inside one container | Developers on that container | For complex containers |
| 4. Code | Classes and functions | Developers | Rarely. Generate it |

"Container" here means something that runs or stores data. It does not mean a Docker container.

## Rules

- Keep diagrams as code beside the source: Structurizr DSL, PlantUML or Mermaid.
- Every box has a name, type, technology and one-line responsibility.
- Every arrow has a direction, a purpose and a protocol.
- One level per diagram.
- Update the diagram in the merge request that changes the architecture.

## Container example in Mermaid

```mermaid
flowchart LR
  member([Member])
  subgraph system[Membership Renewal System]
    web["Web app<br/>React<br/>Renewal forms"]
    api["API<br/>Java<br/>Renewal rules"]
    db[("Database<br/>PostgreSQL<br/>Applications")]
  end
  idp["Identity provider<br/>External: login"]
  member -->|Uses, HTTPS| web
  web -->|Submits renewals, JSON over HTTPS| api
  api -->|Reads and writes, SQL over TLS| db
  web -->|Logs in, OIDC| idp
```

## Drawing from an existing codebase

Look at deployment files, compose files, infrastructure code, environment variables and outbound clients. List anything you inferred so that the team can correct it.
