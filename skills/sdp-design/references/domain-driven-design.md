# Domain-driven design

Shape the software around the business domain and its language.

## Shared language

Keep a glossary that domain experts agree with, and use the same words in classes, APIs, tests and documents. When a term changes, rename the code too.

**Listen for boundaries.** One word with two meanings, or two words for one thing, often marks the edge between two bounded contexts. Example: "applicant" may mean a person to the front desk and a company to the finance team.

## Event storming

1. Bring together developers, product owner, domain experts and partner teams.
2. Write events in the past tense on a timeline: *Application submitted*, *Fee paid*.
3. Add what triggers each event: commands, people, external systems, and the thing that changes.
4. Mark disagreements and unknowns. These are often the most useful output.
5. Group events that belong together. Each group is a candidate bounded context.

The AI assistant can draft a storm from documents, but label it a draft and list questions for the experts.

| Event | Trigger | Actor or system | Data changed | Context | Question |
|---|---|---|---|---|---|

## From contexts to modules

- One module or service per context, holding its own model.
- High cohesion inside, few and explicit links outside.
- Where contexts are separate services, prefer domain events to direct calls.
- Align team ownership with contexts where possible.

## Growing the structure

| Stage | Structure | Move on when |
|---|---|---|
| 1. Flat | One folder | Files become hard to find |
| 2. Functional | Controllers, services, models | One change touches many folders |
| 3. Feature | One folder per context with everything it needs | Teams need separate builds or strict boundaries |
| 4. Components | Separately built and tested modules | A factor below justifies separate deployment |
| 5. Applications | Separately deployed services | |

Moving from 4 to 5 is easy to code and costly to run: calls become slower and can fail.

## Should it be a separate service?

Count the factors that are true today, not possible someday:

- It changes for different reasons from the rest
- It has its own release cycle for product reasons
- It has a different load or scaling pattern
- Its failures must not affect the rest
- It hides an external dependency that may change
- It is clearly better served by another technology
- Another team owns it

None or one weak factor: keep it a module. If you extract it, record the reasons in an ADR.
