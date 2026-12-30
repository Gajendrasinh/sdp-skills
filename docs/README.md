# How to use the skills

One guide per skill, plus every command on this page. To install first, see the [main README](../README.md#install).

| Stage | Guide |
|---|---|
| Start here | [sdp-guide](sdp-guide.md) |
| 1. Planning | [sdp-planning](sdp-planning.md) |
| 2. Design | [sdp-design](sdp-design.md) |
| 3. Development | [sdp-development](sdp-development.md) |
| 4. Delivery | [sdp-delivery](sdp-delivery.md) |
| 5. Operation | [sdp-operation](sdp-operation.md) |
| 6. Reflection | [sdp-reflection](sdp-reflection.md) |

## How a command works

```
/sdp-planning write user stories for online membership renewal
└── skill ──┘ └────────────── your request ──────────────┘
```

1. Open a terminal in your project folder and start the tool with `claude`.
2. Type `/`, then the skill name, then what you want in plain words.
3. Answer its questions. It asks when something only you can know is missing.
4. Check the result before you use it.

The words after the skill name are free text, not fixed options. The commands in these guides are examples, so change them to fit. Replace anything in `[brackets]`.

**Give it a file** by typing `@` and the path:

```
/sdp-planning write user stories from @docs/brief.md
```

**Save the result** by saying where:

```
/sdp-design write an ADR for using PostgreSQL and save it in docs/adr
```

**Look without changing anything** by saying so:

```
/sdp-development review my changes, do not edit any files
```

## All commands

### Guide

```
/sdp-guide which stage should I start with?
/sdp-guide assess this repo against these practices
/sdp-guide which security controls apply to our pipeline?
```

### Planning

```
/sdp-planning prepare an inception for [project]
/sdp-planning plan a user testing round for [feature]
/sdp-planning write user stories for [feature]
/sdp-planning split this story, it is too big: [story]
/sdp-planning prioritise the backlog in @[file]
```

### Design

```
/sdp-design run an event storm for [process]
/sdp-design should [module] be a separate service?
/sdp-design draw C4 context and container diagrams for this repo
/sdp-design write an ADR for [decision]
/sdp-design write a threat model for [feature]
/sdp-design suggest fitness functions for this codebase
```

### Development

```
/sdp-development implement [story ID] with TDD
/sdp-development fix this bug, start with a failing test: [bug]
/sdp-development add tests for [file or module]
/sdp-development find out why [test] is flaky
/sdp-development refactor [file] without changing behaviour
/sdp-development check [feature] for security problems
/sdp-development review my changes before I open a merge request
/sdp-development write the merge request description
```

### Delivery

```
/sdp-delivery set up a CI pipeline for this repo
/sdp-delivery find out why the pipeline is failing
/sdp-delivery plan a load test for [journey]
/sdp-delivery prepare UAT steps for [story ID]
/sdp-delivery triage these bugs: [list or file]
/sdp-delivery draft a definition of done for our team
/sdp-delivery are we ready to release?
/sdp-delivery write infrastructure code for [environment]
```

### Operation

```
/sdp-operation write a runbook for this service
/sdp-operation suggest SLOs for [journey]
/sdp-operation what should we monitor?
/sdp-operation add structured logging to [service]
/sdp-operation check our backup and recovery plan
/sdp-operation help me investigate: [symptom]
/sdp-operation write a post-incident review from @[notes]
```

### Reflection

```
/sdp-reflection prepare our sprint retrospective
/sdp-reflection group these notes into themes: @[file]
/sdp-reflection turn this into good actions: [topic]
/sdp-reflection follow up the actions from @[file]
```

## Which skill do I need?

| You are thinking | Use |
|---|---|
| "I don't know where to start" | `/sdp-guide` |
| "What exactly should we build?" | `/sdp-planning` |
| "How should we structure it?" | `/sdp-design` |
| "I need to write or fix code" | `/sdp-development` |
| "How do we get this live safely?" | `/sdp-delivery` |
| "It is live. Is it working?" | `/sdp-operation` |
| "How can the team work better?" | `/sdp-reflection` |
